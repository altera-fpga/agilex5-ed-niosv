#ifndef TPG_CONTROLLER_H
#define TPG_CONTROLLER_H

#include <stdint.h>
#include "FreeRTOS.h"
#include "system.h"




#define TPG VVP_TPG_0_BASE
/* TPG registers */
#define TPG_VID_PID         0x0000
#define TPG_VERSION         0x0004
#define TPG_LITE_MODE       0x0008
#define TPG_NUM_PATTERNS    0x0010
#define TPG_BITS_PER_SYMBOL 0x0018
#define TPG_IMG_WIDTH       0x0120
#define TPG_IMG_HEIGHT      0x0124
#define TPG_IMG_INTERLACE   0x0128
#define TPG_STATUS          0x0140
#define TPG_FIELD_COUNT     0x0144
#define TPG_CONTROL         0x0148
#define TPG_COMMIT          0x014C
#define TPG_PATTERN_SELECT  0x0150
#define TPG_C0              0x015C
#define TPG_C1              0x0160
#define TPG_C2              0x0164
#define TPG_BARS_SELECT     0x0168
#define TPG_ZONE_X_ORIGIN   0x016C
#define TPG_ZONE_Y_ORIGIN   0x0170
#define TPG_ZONE_COARSE_FACTOR 0x0174
#define TPG_ZONE_FINE_FACTOR   0x0178
#define TPG_CLOCK_B_BG         0x017c
#define TPG_CLOCK_G_BG         0x0180
#define TPG_CLOCK_R_BG         0x0184

#define TPG_CLOCK_B_FONT       0x0188
#define TPG_CLOCK_G_FONT       0x018C
#define TPG_CLOCK_R_FONT       0x0190

#define TPG_CLK_LOC_X              0x0194
#define TPG_CLK_LOC_Y              0x0198
#define TPG_CLK_SCALE_FACTOR       0x019C
#define TPG_CLK_FPS                0x01A0


#define VFW VVP_VFW_0_BASE
#define VFW_PRINT_DEBUG 0


/* Frame Writer registers */
#define VFW_VID_PID             0x0000
#define VFW_STATUS              0x0140
#define VFW_BUFFER_AVAILABLE    0x0144
#define VFW_BUFFER_WRITE_COUNT  0x0148
#define VFW_BUFFER_START_ADDR   0x014C
#define VFW_BUFFER_FIELD_WIDTH  0x0154
#define VFW_BUFFER_FIELD_HEIGHT 0x0158
#define VFW_COMMIT              0x0164
#define VFW_BUFFER_ACK          0x0168
#define VFW_RUN                 0x016C
#define VFW_NUM_BUFFERS         0x0170
#define VFW_BUFFER_BASE         0x0174
#define VFW_INTER_BUFFER_OFFSET 0x0178
#define VFW_INTER_LINE_OFFSET   0x017C
#define VFW_OVERWRITE_BROKEN    0x0198

#define VFW_RUN_STOP        0
#define VFW_RUN_SINGLE_SHOT 3


#define STATUS_RUNNING 0x1
#define STATUS_PENDING 0x2

#define VFW_FB_BASE   0x00000000u
#define CPU_FB_BASE   ADDRESS_SPAN_EXTENDER_0_WINDOWED_SLAVE_BASE
#define EMIF_FRAME_OFFSET 0x05000000u

#define FB_BASE (0x400000)
#define IMG_W   1280u
#define IMG_H   720u
#define BPP     3u
#define STRIDE  (IMG_W * BPP)
#define FRAME_BYTES (STRIDE * IMG_H)

#define WAIT_LIMIT 200000000u

typedef struct tpg_parameter
{
    uint32_t pattern_Select;
    uint32_t bars_select;
    uint32_t c0;
    uint32_t c1;
    uint32_t c2;
    uint32_t clock_b_bg;
    uint32_t clock_g_bg;
    uint32_t clock_r_bg;
    uint32_t clock_b_font;
    uint32_t clock_g_font;
    uint32_t clock_r_font;
    uint32_t clk_loc_x;
    uint32_t clk_loc_y;
    uint32_t clk_scale_factor;
    uint32_t clk_fps;
    uint32_t zone_x_origin;
    uint32_t zone_y_origin;
    uint32_t zone_coarse_factor;
    uint32_t zone_fine_factor;
}TPG_T;



void tpg_init(void);
void tpg_frame_change(TPG_T tpg_param);
void vfw_init(void);
static void vfw_done(void);
void tpg_Address_memory_init(void);
void tpg_stop(void);

#endif




