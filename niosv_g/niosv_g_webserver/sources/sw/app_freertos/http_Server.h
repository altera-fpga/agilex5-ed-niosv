#ifndef HTTP_SERVER_H
#define HTTP_SERVER_H

#include "FreeRTOS.h"


void User_ErrorHandling (void *msg);
BaseType_t HttpServer_Start( void );
void xNotifyHttpServerTask( void );


#endif /* HTTP_SERVER_H */
