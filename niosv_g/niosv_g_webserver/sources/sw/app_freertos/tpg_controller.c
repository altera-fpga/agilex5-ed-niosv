#include <stdio.h>
#include "tpg_controller.h"
#include "io.h"


void tpg_init(void)
{
    IOWR_32DIRECT(TPG, TPG_IMG_WIDTH, 1280);
    IOWR_32DIRECT(TPG, TPG_IMG_HEIGHT, 720);
    IOWR_32DIRECT(TPG, TPG_BARS_SELECT, 0);
    
    IOWR_32DIRECT(TPG, TPG_IMG_INTERLACE, 0);
    IOWR_32DIRECT(TPG, TPG_C0, 0xFF);
    IOWR_32DIRECT(TPG, TPG_C1, 0xFF);
    IOWR_32DIRECT(TPG, TPG_C2, 0xFF);

}

void tpg_stop(void)
{
	IOWR_32DIRECT(TPG, TPG_CONTROL, 0);
    	IOWR_32DIRECT(TPG, TPG_COMMIT, 1);
}

void tpg_frame_change(TPG_T tpg_param)
{
    
    IOWR_32DIRECT(TPG, TPG_PATTERN_SELECT, tpg_param.pattern_Select); 
    IOWR_32DIRECT(TPG, TPG_BARS_SELECT, tpg_param.bars_select);
    IOWR_32DIRECT(TPG, TPG_C0, tpg_param.c0);
    IOWR_32DIRECT(TPG, TPG_C1, tpg_param.c1);
    IOWR_32DIRECT(TPG, TPG_C2, tpg_param.c2);
    IOWR_32DIRECT(TPG, TPG_CLOCK_B_BG, tpg_param.clock_b_bg);
    IOWR_32DIRECT(TPG, TPG_CLOCK_G_BG, tpg_param.clock_g_bg);
    IOWR_32DIRECT(TPG, TPG_CLOCK_R_BG, tpg_param.clock_r_bg);
    IOWR_32DIRECT(TPG, TPG_CLOCK_B_FONT, tpg_param.clock_b_font);
    IOWR_32DIRECT(TPG, TPG_CLOCK_G_FONT, tpg_param.clock_g_font);
    IOWR_32DIRECT(TPG, TPG_CLOCK_R_FONT, tpg_param.clock_r_font);
    IOWR_32DIRECT(TPG, TPG_CLK_LOC_X, tpg_param.clk_loc_x);
    IOWR_32DIRECT(TPG, TPG_CLK_LOC_Y, tpg_param.clk_loc_y);
    IOWR_32DIRECT(TPG, TPG_CLK_SCALE_FACTOR, tpg_param.clk_scale_factor);
    IOWR_32DIRECT(TPG, TPG_CLK_FPS, tpg_param.clk_fps);

    IOWR_32DIRECT(TPG, TPG_ZONE_X_ORIGIN, tpg_param.zone_x_origin);
    IOWR_32DIRECT(TPG, TPG_ZONE_Y_ORIGIN, tpg_param.zone_y_origin);
    IOWR_32DIRECT(TPG, TPG_ZONE_COARSE_FACTOR, tpg_param.zone_coarse_factor);
    IOWR_32DIRECT(TPG, TPG_ZONE_FINE_FACTOR, tpg_param.zone_fine_factor);

    IOWR_32DIRECT(TPG, TPG_CONTROL, 1);
    IOWR_32DIRECT(TPG, TPG_COMMIT, 1);
    vfw_done();

}

void vfw_init(void)
{
    IOWR_32DIRECT(VFW, VFW_NUM_BUFFERS, 1);
    IOWR_32DIRECT(VFW, VFW_BUFFER_BASE, FB_BASE);
    IOWR_32DIRECT(VFW, VFW_INTER_BUFFER_OFFSET, 0);
    IOWR_32DIRECT(VFW, VFW_INTER_LINE_OFFSET, STRIDE);
    IOWR_32DIRECT(VFW, VFW_OVERWRITE_BROKEN, 0);
    IOWR_32DIRECT(VFW, VFW_RUN, VFW_RUN_SINGLE_SHOT);
    IOWR_32DIRECT(VFW, VFW_COMMIT, 1);
}


static void vfw_done(void)
{
    IOWR_32DIRECT(VFW, VFW_COMMIT, 1);
}
void tpg_Address_memory_init(void)
{
    IOWR_32DIRECT(ADDRESS_SPAN_EXTENDER_0_CNTL_BASE,
        0, EMIF_FRAME_OFFSET);
    IOWR_32DIRECT(ADDRESS_SPAN_EXTENDER_1_BASE,
        0, EMIF_FRAME_OFFSET);
}

