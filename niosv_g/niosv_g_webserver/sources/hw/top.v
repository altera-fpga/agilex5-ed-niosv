// Copyright (C) 2026  Altera Corporation. All rights reserved.
// Your use of Altera Corporation's design tools, logic functions 
// and other software and tools, and any partner logic 
// functions, and any output files from any of the foregoing 
// (including device programming or simulation files), and any 
// associated documentation or information are expressly subject 
// to the terms and conditions of the Altera Program License 
// Subscription Agreement, the Altera Quartus Prime License Agreement,
// the Altera IP License Agreement, or other applicable license
// agreement, including, without limitation, that your use is for
// the sole purpose of programming logic devices manufactured by
// Altera and sold by Altera or its authorized distributors.  Please
// refer to the Altera Software License Subscription Agreements 
// on the Quartus Prime software download page.
//
// Warning for Reset Release IP: 
// =============================
// Do not instantiate this IP multiple time. Move this IP to your 
// top level if you are integrating this reference design into your design. 

module top (
   //Clock and Reset
   input wire        CLK_125M,     // 100MHz refclk internal FIFO, packet generator, packet monitor & AV-ST interface
//   //MDIO
   output wire       MDC,              // Marvell PHY management data refclk 
	inout wire        MDIO,             // Marvell PHY management data
	
//	output [3:0]		user_led,
	
	input [3:0]			rgmii_in,
	output [3:0]		rgmii_out,
	
	output wire			rgmii_txclk,
	input wire 			rgmii_rxclk,
	output wire			rgmii_txctl,
	input wire 			rgmii_rxctl,
	output wire			phy_resetn,


	input  wire        ref_clk_0_clk,                   //           ref_clk_0.clk
	output wire        emif_mem_0_mem_ck_t,    // emif_mem_0.mem_ck_t
	output wire        emif_mem_0_mem_ck_c,    //                    .mem_ck_c
	output wire        emif_mem_0_mem_cke,     //                    .mem_cke
	output wire        emif_mem_0_mem_reset_n, //                    .mem_reset_n
	output wire        emif_mem_0_mem_cs,      //                    .mem_cs
	output wire [5:0]  emif_mem_0_mem_ca,      //                    .mem_ca
	inout  wire [31:0] emif_mem_0_mem_dq,      //                    .mem_dq
	inout  wire [3:0]  emif_mem_0_mem_dqs_t,   //                    .mem_dqs_t
	inout  wire [3:0]  emif_mem_0_mem_dqs_c,   //                    .mem_dqs_c
	inout  wire [3:0]  emif_mem_0_mem_dmi,     //                    .mem_dmi
	input  wire        emif_oct_0_oct_rzqin   // emif_oct_0.oct_rzqin
	
);

// -------------------------------------------------------------------------
// Wires declaration 
// -------------------------------------------------------------------------

wire        init_done_n;
wire        global_reset;
wire        global_reset_n;
wire			sys_pll_locked;
wire			clk_out;
wire			hdmi_pll_locked;
//wire        clk_out_cpu;

// MDIO
wire 			mdio_in;
wire 			mdio_oen;
wire 			mdio_out;


wire 			phy_reset;
wire 			reset_n;


wire        set_10;       
wire        set_1000;     
wire        eth_mode;     
wire        ena_10;  

wire hdmi_clk; 
wire hdmi_reset;    


// -------------------------------------------------------------------------
// Reset Release IP
// -------------------------------------------------------------------------
// Warning: Do not instantiate this IP multiple time. Move this IP to your 
// top level if you are integrating this reference design into your design. 
reset_release reset_release_0 (
    .ninit_done (init_done_n)  //  output,  width = 1, ninit_done.ninit_done
);


//// -------------------------------------------------------------------------
//// Reset assignments- comment 2
//// -------------------------------------------------------------------------
assign global_reset_n = ~init_done_n;
assign PHY_RESET_N    = global_reset_n;

buf b0 (mdio_in,MDIO);
bufif1 b1 (MDIO,mdio_out,~mdio_oen);


//adding iopll for reset

  sys_pll sys_pll_inst(
  	.rst      (init_done_n), 
  	.refclk   (CLK_125M),
  	.locked   (sys_pll_locked),
  	.outclk_0 (clk_out)
	//.outclk_1 (clk_out_cpu)
  	);
	
  hdmi_pll hdmi_pll_inst(
  	.rst      (init_done_n), 
  	.refclk   (CLK_125M),
  	.locked   (hdmi_pll_locked),
  	.outclk_0 (hdmi_clk)
  	);

assign global_reset = ~sys_pll_locked;
assign hdmi_reset = ~hdmi_pll_locked;

issp issp_rst (
.source ({phy_resetn,set_1000}),
.probe ({eth_mode, ena_10})
);
	

// -------------------------------------------------------------------------	 
// Triple-speed Ethernet Platform Designer system
// ------------------------------------------------------------------------- 
qsys_top qsys_top_0 (
   .clk_clk                                        				  (clk_out),   
	//.clk_cpu_clk																   (clk_out_cpu),
	.reset_reset							                             (global_reset),  	  
	.triple_speed_ethernet_0_mac_misc_connection_ff_tx_crc_fwd	  (1'b0),
	.triple_speed_ethernet_0_mac_misc_connection_ff_tx_septy	     (), 
	.triple_speed_ethernet_0_mac_misc_connection_tx_ff_uflow	     (), 
	.triple_speed_ethernet_0_mac_misc_connection_ff_tx_a_full	  (),
	.triple_speed_ethernet_0_mac_misc_connection_ff_tx_a_empty    (),
	.triple_speed_ethernet_0_mac_misc_connection_rx_err_stat	     (), 
	.triple_speed_ethernet_0_mac_misc_connection_rx_frm_type	     (), 
	.triple_speed_ethernet_0_mac_misc_connection_ff_rx_dsav		  (),  
	.triple_speed_ethernet_0_mac_misc_connection_ff_rx_a_full	  (),
	.triple_speed_ethernet_0_mac_misc_connection_ff_rx_a_empty    (),
	.sys_tse_mac_mdio_connection_mdc                              (MDC),                              
   .sys_tse_mac_mdio_connection_mdio_in                          (mdio_in),                          
   .sys_tse_mac_mdio_connection_mdio_out                         (mdio_out),                         
   .sys_tse_mac_mdio_connection_mdio_oen                         (mdio_oen),                         
	.sys_tse_mac_rgmii_connection_rgmii_in								  (rgmii_in),
	.sys_tse_mac_rgmii_connection_rgmii_out							  (rgmii_out),
	.sys_tse_mac_rgmii_connection_rgmii_tx_clk						  (rgmii_txclk),
	.sys_tse_mac_rgmii_connection_rgmii_rx_clk						  (rgmii_rxclk),
	.sys_tse_mac_rgmii_connection_rx_control							  (rgmii_rxctl),
	.sys_tse_mac_rgmii_connection_tx_control							  (rgmii_txctl),
	.sys_tse_pcs_mac_tx_clock_connection_clk							  (rgmii_rxclk),
	.sys_tse_pcs_mac_rx_clock_connection_clk							  (rgmii_rxclk),
	.sys_tse_mac_status_connection_set_10                      	  (set_10),                     
   .sys_tse_mac_status_connection_set_1000                    	  (set_1000),                   
   .sys_tse_mac_status_connection_eth_mode                    	  (eth_mode),                   
   .sys_tse_mac_status_connection_ena_10                      	  (ena_10),
	.hdmi_clk_clk (hdmi_clk),
	.hdmi_reset_reset (hdmi_reset),

	   .emif_io96b_lpddr4_0_mem_0_mem_cs            (emif_mem_0_mem_cs),            //  output,   width = 1,       emif_io96b_lpddr4_0_mem_0.mem_cs
      .emif_io96b_lpddr4_0_mem_0_mem_ca            (emif_mem_0_mem_ca),            //  output,   width = 6,                                .mem_ca
      .emif_io96b_lpddr4_0_mem_0_mem_cke           (emif_mem_0_mem_cke),           //  output,   width = 1,                                .mem_cke
      .emif_io96b_lpddr4_0_mem_0_mem_dq            (emif_mem_0_mem_dq),            //   inout,  width = 16,                                .mem_dq
      .emif_io96b_lpddr4_0_mem_0_mem_dqs_t         (emif_mem_0_mem_dqs_t),         //   inout,   width = 2,                                .mem_dqs_t
      .emif_io96b_lpddr4_0_mem_0_mem_dqs_c         (emif_mem_0_mem_dqs_c),         //   inout,   width = 2,                                .mem_dqs_c
      .emif_io96b_lpddr4_0_mem_0_mem_dmi           (emif_mem_0_mem_dmi),           //   inout,   width = 2,                                .mem_dmi
      .emif_io96b_lpddr4_0_mem_ck_0_mem_ck_t       (emif_mem_0_mem_ck_t),       //  output,   width = 1,    emif_io96b_lpddr4_0_mem_ck_0.mem_ck_t
      .emif_io96b_lpddr4_0_mem_ck_0_mem_ck_c       (emif_mem_0_mem_ck_c),       //  output,   width = 1,                                .mem_ck_c
      .emif_io96b_lpddr4_0_mem_reset_n_mem_reset_n (emif_mem_0_mem_reset_n), //  output,   width = 1, emif_io96b_lpddr4_0_mem_reset_n.mem_reset_n
      .emif_io96b_lpddr4_0_oct_0_oct_rzqin         (emif_oct_0_oct_rzqin),         //   input,   width = 1,       emif_io96b_lpddr4_0_oct_0.oct_rzqin
      .emif_io96b_lpddr4_0_ref_clk_clk             (ref_clk_0_clk)            //   input,   width = 1,     emif_io96b_lpddr4_0_ref_clk.clk	
	
);

endmodule 
