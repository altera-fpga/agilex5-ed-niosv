#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <stdbool.h>
#include <ctype.h>

#include "FreeRTOS.h"
#include "task.h"
#include "FreeRTOS_IP.h"
#include "FreeRTOS_Sockets.h"
#include "FreeRTOS_TCP_IP.h"
#include "msgdma_driver.h"

/* =========================
 * Application includes
 * ========================= */
#include "http_Server.h"
#include "tpg_controller.h"



/* =========================
 * Configuration
 * ========================= */
#define HTTP_SERVER_PORT            80
#define HTTP_SERVER_STACK_SIZE      2048
#define HTTP_SERVER_TASK_PRIORITY   ( tskIDLE_PRIORITY + 3 )

#define HTTP_RECV_TIMEOUT_MS        30000
#define HTTP_SEND_TIMEOUT_MS        15000
#define HTTP_BACKLOG                4
#define HTTP_RX_BUFFER_SIZE         1024
#define HTTP_TX_BUFFER_SIZE         1024


TaskHandle_t xHttpServerTaskHandle = NULL;


static int connect = 0;

/* =========================
 * For Image Handling
 * ========================= */

#define FRAME_SIZE ( IMG_W * IMG_H * 3 )
#define SILENT_FRAME 2920U
#define CHUNK_SIZE (16U * 1460U)

static int Image_en = 0;

void clear_tpg_memory(void)
{

	const uint32_t *src = (const uint32_t *)(FB_BASE);
    for (uint32_t offset = 0; offset < FRAME_SIZE; offset += 4)
    {
        IOWR_32DIRECT(src, offset, 0x00000000);
    }

}

/* =========================
 * Debug print hook
 * Replace with UART/log system
 * ========================= */
static void HttpLog( const char * msg )
{
    /* Replace with board-specific logging if needed */
    printf( "[HTTP] %s\r\n", msg );
}

static void HttpLogFmt( const char * prefix, BaseType_t value )
{
    printf( "[HTTP] %s: %ld\r\n", prefix, ( long ) value );
}

/* =========================
 * Response helpers
 * ========================= */
static BaseType_t HttpSendAll( Socket_t xClientSocket,
                               const char * pcData,
                               size_t xDataLength )
{
    size_t totalSent = 0;

    while( totalSent < xDataLength )
    {
        BaseType_t sent = FreeRTOS_send( xClientSocket,
                                         pcData + totalSent,
                                         xDataLength - totalSent,
                                         0 );

        if( sent < 0 )
        {
            HttpLog( "FreeRTOS_send failed" );
            return pdFAIL;
        }

        if( sent == 0 )
        {
            HttpLog( "FreeRTOS_send returned 0" );
            return pdFAIL;
        }

        totalSent += ( size_t ) sent;
    }

    return pdPASS;
}

static void HttpSendSimpleResponse( Socket_t xClientSocket,
                                    const char * statusLine,
                                    const char * contentType,
                                    const char * body,
                                    const char * connectionType)
{
    char txBuf[ HTTP_TX_BUFFER_SIZE ];
    int len;

    if( body == NULL )
    {
        body = "";
    }

    len = snprintf( txBuf,
                    sizeof( txBuf ),
                    "%s\r\n"
                    "Content-Type: %s\r\n"
                    "Access-Control-Allow-Origin: *\r\n"
                    "Access-Control-Allow-Methods: GET, POST, OPTIONS\r\n"
                    "Access-Control-Allow-Headers: Content-Type\r\n"
                    "Content-Length: %u\r\n"
                    "Connection: %s\r\n"
                    "\r\n"
                    "%s",
                    statusLine,
                    contentType,
                    ( unsigned ) strlen( body ),
                    connectionType,
                    body );

    if( ( len < 0 ) || ( ( size_t ) len >= sizeof( txBuf ) ) )
    {
        const char * fallback =
            "HTTP/1.1 500 Internal Server Error\r\n"
            "Content-Type: text/plain\r\n"
            "Connection: close\r\n"
            "Content-Length: 21\r\n"
            "\r\n"
            "response build error";
        ( void ) HttpSendAll( xClientSocket, fallback, strlen( fallback ) );
        return;
    }

    ( void ) HttpSendAll( xClientSocket, txBuf, ( size_t ) len );
}




/* =========================
 * Image Response helpers
 * ========================= */



static BaseType_t HttpBinarySendAll( Socket_t xClientSocket,
                               const char * pcData,
                               size_t xDataLength )
{
    size_t totalSent = 0;

    while( totalSent < xDataLength )
    {
        BaseType_t sent = FreeRTOS_send( xClientSocket,
                                         pcData + totalSent,
                                         xDataLength - totalSent,
                                         0 );

        if( sent < 0 )
        {
            HttpLog( "FreeRTOS_send failed" );
            return pdFAIL;
        }

        if( sent == 0 )
        {
            HttpLog( "FreeRTOS_send returned 0" );
            return pdFAIL;
        }

        totalSent += ( size_t ) sent;
    }

if (Image_en == 1)
{
    const uint8_t *src = (const uint8_t *)FB_BASE;

    uint32_t remaining = FRAME_SIZE;

    while (remaining > 0U)
    {
        uint32_t bytes_to_send = (remaining > CHUNK_SIZE) ? CHUNK_SIZE : remaining;
        int32_t sent = FreeRTOS_send(xClientSocket, src, bytes_to_send, 0);
        if (sent <= 0)
        {

            break;
        }

		src += sent;
        remaining -= (uint32_t)sent;
    }

    if (remaining != 0U)
    {
        return pdFAIL;
    }

    Image_en = 0;
}

    return pdPASS;
}

static BaseType_t HttpSendBinarySimpleResponse( Socket_t xClientSocket,
                                    const char * statusLine,
                                    const char * contentType,
                                    size_t contentLength,
                                    const char * connectionType)
{
    char txBuf[ HTTP_TX_BUFFER_SIZE ];
    int len;

    len = snprintf( txBuf,
                    sizeof( txBuf ),
                    "%s\r\n"
                    "Content-Type: %s\r\n"
                    "Access-Control-Allow-Origin: *\r\n"
                    "Access-Control-Allow-Methods: GET, POST, OPTIONS\r\n"
                    "Access-Control-Allow-Headers: Content-Type\r\n"
                    "Content-Length: %u\r\n"
                    "Connection: %s\r\n"
                    "\r\n",
                    statusLine,
                    contentType,
                    ( unsigned ) contentLength,
                    connectionType );

    if( ( len < 0 ) || ( ( size_t ) len >= sizeof( txBuf ) ) )
    {
        const char * fallback =
            "HTTP/1.1 500 Internal Server Error\r\n"
            "Content-Type: text/plain\r\n"
            "Connection: close\r\n"
            "Content-Length: 21\r\n"
            "\r\n"
            "response build error";
        ( void ) HttpSendAll( xClientSocket, fallback, strlen( fallback ) );
        return pdFAIL;
    }
    return HttpBinarySendAll( xClientSocket, txBuf, ( size_t ) len );
}

/* =========================
 * Validation helpers
 * ========================= */
static bool StartsWith( const char * str, const char * prefix )
{
    if( ( str == NULL ) || ( prefix == NULL ) )
    {
        return false;
    }

    while( *prefix != '\0' )
    {
        if( *str++ != *prefix++ )
        {
            return false;
        }
    }

    return true;
}

static bool ExtractRequestLine( const char * request,
                                char * method,
                                size_t methodSize,
                                char * path,
                                size_t pathSize )
{
    const char * p1;
    const char * p2;
    size_t methodLen;
    size_t pathLen;

    if( ( request == NULL ) || ( method == NULL ) || ( path == NULL ) )
    {
        return false;
    }

    p1 = strchr( request, ' ' );
    if( p1 == NULL )
    {
        return false;
    }

    methodLen = ( size_t ) ( p1 - request );
    if( methodLen == 0 || methodLen >= methodSize )
    {
        return false;
    }

    memcpy( method, request, methodLen );
    method[ methodLen ] = '\0';

    p1++;
    p2 = strchr( p1, ' ' );
    if( p2 == NULL )
    {
        return false;
    }

    pathLen = ( size_t ) ( p2 - p1 );
    if( pathLen == 0 || pathLen >= pathSize )
    {
        return false;
    }

    memcpy( path, p1, pathLen );
    path[ pathLen ] = '\0';

    return true;
}

static void HandleGetRequest( Socket_t xClientSocket, const char * path )
{
    TPG_T cl_in;
	
    if (strcmp( path, "/connect" ) == 0)
    {
	    if(connect == 1)
	    {
		    HttpSendSimpleResponse( xClientSocket, "HTTP/1.1 404 Not Found", "text/plain", "Already client is Connected" ,"close");
		    return;
	    }
        HttpSendSimpleResponse( xClientSocket, "HTTP/1.1 200 OK", "text/plain", "Connection successful","keep-alive" );
        connect = 1;
        printf("[ INFO ] : Client connected to the server\n");
        return;
    }
    if (strcmp( path, "/disconnect" ) == 0)
    {
        HttpSendSimpleResponse( xClientSocket, "HTTP/1.1 200 OK", "text/plain", "Disconnect","close" );
        connect = 0;
        printf("[ INFO ] : Client disconnected from the server\n");
        return;
    }
    if (strcmp(path,"/status") == 0)
    {
        HttpSendSimpleResponse( xClientSocket, "HTTP/1.1 200 OK", "text/plain", "OK","keep-alive" );
        return;
    }

    if(strcmp( path, "/bar1/rgb" ) == 0) 
    {
        cl_in.pattern_Select = 0;
        cl_in.bars_select = 0;
        cl_in.c0=0xFF;
        cl_in.c1=0xFF;
        cl_in.c2=0xFF;
        tpg_frame_change(cl_in);
        vTaskDelay(pdMS_TO_TICKS(20));
        printf("[ INFO ] : Bars RGB frame sent\n");
        Image_en=1;
        if( HttpSendBinarySimpleResponse( xClientSocket, "HTTP/1.1 200 OK", " application/octet-stream ",FRAME_SIZE, "keep-alive" ) != pdPASS )
        {
            connect = 0;
        }
        tpg_stop();
        clear_tpg_memory();
        return;
    }
    if(strcmp( path, "/bar1/bw" ) == 0 )
    {
        cl_in.pattern_Select = 0;
        cl_in.bars_select = 2;
        cl_in.c0=0xFF;
        cl_in.c1=0xFF;
        cl_in.c2=0xFF;
        tpg_frame_change(cl_in);
        vTaskDelay(pdMS_TO_TICKS(20));
        printf("[ INFO ] : Bars BW frame sent\n");
        Image_en=1;
        if( HttpSendBinarySimpleResponse( xClientSocket, "HTTP/1.1 200 OK", " application/octet-stream ",FRAME_SIZE, "keep-alive" ) != pdPASS )
        {
            connect = 0;
        }
        tpg_stop();
        clear_tpg_memory();
        return;
    }
    if(strcmp( path, "/bar2/rgb" ) == 0) 
    {
        cl_in.pattern_Select = 2;
        cl_in.bars_select = 0;
        cl_in.c0=0xFF;
        cl_in.c1=0xFF;
        cl_in.c2=0xFF;
        tpg_frame_change(cl_in);
        vTaskDelay(pdMS_TO_TICKS(20));
        printf("[ INFO ] : SDI Pathological frame sent\n");
        Image_en=1;
        if( HttpSendBinarySimpleResponse( xClientSocket, "HTTP/1.1 200 OK", " application/octet-stream ",FRAME_SIZE, "keep-alive" ) != pdPASS )
        {
            connect = 0;
        }
		tpg_stop();
        clear_tpg_memory();
        return;
    }
    if(strcmp( path, "/bar3/red" ) == 0 )
    {
        cl_in.pattern_Select = 1;
        cl_in.bars_select = 0;
        cl_in.c0=0xFF;
        cl_in.c1=0x00;
        cl_in.c2=0x00;
        tpg_frame_change(cl_in);
        vTaskDelay(pdMS_TO_TICKS(20));
        printf("[ INFO ] : RED frame sent\n");
        Image_en=1;
        if( HttpSendBinarySimpleResponse( xClientSocket, "HTTP/1.1 200 OK", " application/octet-stream ",FRAME_SIZE, "keep-alive" ) != pdPASS )
        {
            connect = 0;
        }
        tpg_stop();
        clear_tpg_memory();
        return;
    }
    if(strcmp( path, "/bar3/green" ) == 0 )
    {
        cl_in.pattern_Select = 1;
        cl_in.bars_select = 0;
        cl_in.c0=0x00;
        cl_in.c1=0xFF;
        cl_in.c2=0x00;
        tpg_frame_change(cl_in);
        vTaskDelay(pdMS_TO_TICKS(20));
        printf("[ INFO ] : Green frame sent\n");
        Image_en=1;
        if( HttpSendBinarySimpleResponse( xClientSocket, "HTTP/1.1 200 OK", " application/octet-stream ",FRAME_SIZE, "keep-alive" ) != pdPASS )
        {
            connect = 0;
        }
        tpg_stop();
        clear_tpg_memory();
        return;
    }
    if(strcmp( path, "/bar3/blue" ) == 0 )
    {
        cl_in.pattern_Select = 1;
        cl_in.bars_select = 0;
        cl_in.c0=0x00;
        cl_in.c1=0x00;
        cl_in.c2=0xFF;
        tpg_frame_change(cl_in);
        vTaskDelay(pdMS_TO_TICKS(20));
        printf("[ INFO ] : Blue frame sent\n");
        Image_en=1;
        if( HttpSendBinarySimpleResponse( xClientSocket, "HTTP/1.1 200 OK", " application/octet-stream ", FRAME_SIZE, "keep-alive" ) != pdPASS )
        {
            connect = 0;
        }
        tpg_stop();
        clear_tpg_memory();
        return;
    }
    if(strcmp( path, "/bar4/focus" ) == 0 )
    {
        cl_in.pattern_Select = 3;
        cl_in.zone_x_origin = 0x280; // x= 640 (1280/2)
        cl_in.zone_y_origin = 0x168; // y = 360 (720/2)
        cl_in.zone_coarse_factor =0x06;  //c = 10;
        cl_in.zone_fine_factor = 0x01;  //k = 1;
        tpg_frame_change(cl_in);
        vTaskDelay(pdMS_TO_TICKS(10));
        printf("[ INFO ] : Zone plate frame sent\n");
        Image_en=1;
        if( HttpSendBinarySimpleResponse( xClientSocket, "HTTP/1.1 200 OK", " application/octet-stream ",FRAME_SIZE, "keep-alive" ) != pdPASS )
        {
            connect = 0;
        }
        tpg_stop();
        clear_tpg_memory();
        return;
    }
    if( (strcmp( path, "/clock/start" ) == 0) )
    {
        cl_in.pattern_Select = 0x4;
        cl_in.clock_b_bg=0x00;
        cl_in.clock_g_bg=0x00;
        cl_in.clock_r_bg=0x00;
        cl_in.clock_b_font=0xFF;
        cl_in.clock_g_font=0xFF;
        cl_in.clock_r_font=0xFF;
        cl_in.clk_loc_x=0x64;
        cl_in.clk_loc_y=0x64;
        cl_in.clk_scale_factor=0x0A;
        cl_in.clk_fps=0x3B;

        tpg_frame_change(cl_in);
        vTaskDelay(pdMS_TO_TICKS(30));
        Image_en=1;
        HttpSendSimpleResponse( xClientSocket, "HTTP/1.1 200 OK", "text/plain", " capture started " ,"keep-alive");
        return;
    }
    if( (strcmp( path, "/clock/ready" ) == 0)  )
    {
        HttpSendSimpleResponse( xClientSocket, "HTTP/1.1 200 OK", " text/plain ", "true" ,"keep-alive");
        return;
    }
    if( (strcmp( path, "/clock/frame" ) == 0)  )
    {
        if( HttpSendBinarySimpleResponse( xClientSocket, "HTTP/1.1 200 OK", " application/octet-stream ", FRAME_SIZE, "keep-alive" ) != pdPASS )
        {
            connect = 0;
        }
	tpg_stop();
        return;
    }
    if (strcmp(path,"/status") == 0)
    {
        HttpSendSimpleResponse( xClientSocket, "HTTP/1.1 200 OK", "text/plain", "OK","keep-alive" );
        return;
    }

    HttpSendSimpleResponse( xClientSocket, "HTTP/1.1 404 Not Found", "text/plain", "Unknown Request" ,"close");
}

static void HandleUnsupportedMethod( Socket_t xClientSocket )
{
    HttpSendSimpleResponse( xClientSocket,
                            "HTTP/1.1 405 Method Not Allowed",
                            "text/plain",
                            "method not allowed", "close" );
}

static void HandleBadRequest( Socket_t xClientSocket )
{
    HttpSendSimpleResponse( xClientSocket,
                            "HTTP/1.1 400 Bad Request",
                            "text/plain",
                            "bad request", "close" );
}

static void ProcessHttpRequest( Socket_t xClientSocket, const char * request )
{
    char method[ 16 ];
    char path[ 128 ];

    if( !ExtractRequestLine( request, method, sizeof( method ), path, sizeof( path ) ) )
    {
        HttpLog( "Request parse failed" );
        HandleBadRequest( xClientSocket );
        return;
    }

    if( strcmp( method, "GET" ) == 0 )
    {
        HandleGetRequest( xClientSocket, path );
        return;
    }

    HandleUnsupportedMethod( xClientSocket );
}

/* =========================
 * Per-client processing
 * ========================= */
static void HttpHandleClient( Socket_t xClientSocket, char firstChar, int charCount)
{
    char rxBuf[ HTTP_RX_BUFFER_SIZE ];
    BaseType_t recvLen;
    memset( rxBuf, 0, sizeof( rxBuf ) );
    rxBuf[0] = firstChar;
    do
    {
    recvLen = FreeRTOS_recv( xClientSocket, rxBuf+charCount, sizeof( rxBuf ) - 1, 0 );

    if( recvLen < 0 )
    {

	if( recvLen == -pdFREERTOS_ERRNO_ENOTCONN )
        {
            break;
        }

        HttpLogFmt( "FreeRTOS_recv failed", recvLen );
        HttpSendSimpleResponse( xClientSocket,
                                "HTTP/1.1 500 Internal Server Error",
                                "text/plain",
                                "recv error",
                                "close");
        return;
    }
    else if( recvLen == 0 )
    {
	    printf("[ INFO ]: No Data Received\n");
	    continue;
    }

    rxBuf[ charCount + recvLen ] = '\0';

    ProcessHttpRequest( xClientSocket, rxBuf );
    charCount =0;
    }while(connect == 1);
}

/* =========================
 * Server task
 * ========================= */
static void HttpServerTask( void * pvParameters )
{
    Socket_t xServerSocket = FREERTOS_INVALID_SOCKET; 
    struct freertos_sockaddr xBindAddress;
    TickType_t xRecvTimeout = pdMS_TO_TICKS( HTTP_RECV_TIMEOUT_MS );
    TickType_t xSendTimeout = pdMS_TO_TICKS( HTTP_SEND_TIMEOUT_MS );
    Socket_t xClientSocket = FREERTOS_INVALID_SOCKET;
    struct freertos_sockaddr xClientAddress;
    socklen_t xClientAddressLength = sizeof( xClientAddress );
    char character[1];

    ( void ) pvParameters;


    xHttpServerTaskHandle = xTaskGetCurrentTaskHandle();
    ulTaskNotifyTake(pdTRUE,portMAX_DELAY);

    HttpLog( "HTTP server task starting" );

    xServerSocket = FreeRTOS_socket( FREERTOS_AF_INET,
                                     FREERTOS_SOCK_STREAM,
                                     FREERTOS_IPPROTO_TCP );

    if( xServerSocket == FREERTOS_INVALID_SOCKET )
    {
        HttpLog( "Socket create failed" );
        vTaskDelete( NULL );
        return;
    }

    xBindAddress.sin_port = FreeRTOS_htons( HTTP_SERVER_PORT );

    if( FreeRTOS_bind( xServerSocket, &xBindAddress, sizeof( xBindAddress ) ) != 0 )
    {
        HttpLog( "Bind failed" );
        FreeRTOS_closesocket( xServerSocket );
        vTaskDelete( NULL );
        return;
    }

    {
        WinProperties_t xWinProps;

        xWinProps.lTxBufSize = ( int32_t ) ipconfigTCP_TX_BUFFER_LENGTH;
        xWinProps.lTxWinSize = 44;
        xWinProps.lRxBufSize = 16 * 1460;
        xWinProps.lRxWinSize = 8;

        if( FreeRTOS_setsockopt( xServerSocket, 0, FREERTOS_SO_RCVTIMEO, &xRecvTimeout, sizeof( xRecvTimeout ) ) != 0 )
        {
            HttpLog( "Warning: failed to set receive timeout" );
        }

        if( FreeRTOS_setsockopt( xServerSocket, 0, FREERTOS_SO_SNDTIMEO, &xSendTimeout, sizeof( xSendTimeout ) ) != 0 )
        {
            HttpLog( "Warning: failed to set send timeout" );
        }

        if( FreeRTOS_setsockopt( xServerSocket, 0, FREERTOS_SO_WIN_PROPERTIES, &xWinProps, sizeof( xWinProps ) ) != 0 )
        {
            HttpLog( "Warning: failed to set TCP window" );
        }
    }

    if( FreeRTOS_listen( xServerSocket, HTTP_BACKLOG ) != 0 )
    {
        HttpLog( "Listen failed" );
        FreeRTOS_closesocket( xServerSocket );
        vTaskDelete( NULL );
        return;
    }

    HttpLog( "HTTP server listening on port 80" );

    for( ;; )
    {
        xClientSocket = FreeRTOS_accept( xServerSocket, &xClientAddress, &xClientAddressLength );
        if( xClientSocket == FREERTOS_INVALID_SOCKET )
        {
            /* Internal/transient issue: keep serving */
            HttpLog( "Accept failed or timed out" );
            vTaskDelay( pdMS_TO_TICKS( 50 ) );
            continue;
        }
        else if(FreeRTOS_recv(xClientSocket, character, 1, 0) <= 0)
        {
            printf("No client Connection\n");
            xClientSocket = FREERTOS_INVALID_SOCKET;
            continue;
        }
        HttpHandleClient( xClientSocket,character[0],1);

        FreeRTOS_shutdown( xClientSocket, FREERTOS_SHUT_RDWR );

        /* Wait for queued data and TCP shutdown to complete. */
        while( FreeRTOS_recv( xClientSocket,
                              character,
                              sizeof( character ),
                              0 ) > 0 )
        {
            /* Discard any remaining client data. */
        }

        FreeRTOS_closesocket( xClientSocket );
    }

}

/* =========================
 * Public init API
 * ========================= */
BaseType_t HttpServer_Start( void )
{

    printf("HttpServer_Start\n");
    BaseType_t xResult;
    xResult = xTaskCreate( HttpServerTask,
                           "HttpServer",
                           HTTP_SERVER_STACK_SIZE,
                           NULL,
                           HTTP_SERVER_TASK_PRIORITY,
                           &xHttpServerTaskHandle );

    if( xResult != pdPASS )
    {
        HttpLog( "Failed to create HTTP server task" );
        return pdFAIL;
    }
    tpg_Address_memory_init();
    tpg_init();
    vfw_init();

    return pdPASS;
}


void xNotifyHttpServerTask( void )
{
    xTaskNotifyGive(xHttpServerTaskHandle);
}

void User_ErrorHandling (void *msg)
{
    if((msg) != NULL)
    {
        printf("[ Error ] : %s\n", (char *)msg);
        for(;;);
    }
    else
    {
        printf("[ ERROR ] : Unknown Error\n");
    }
}
