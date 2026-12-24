load_package vds
# project_new top
# 
# Info: Current script was exported with Quartus Prime Pro Release 26.3.1 Build 78
# 
regexp {[\.0-9]+} $quartus(version) import_release
if {$import_release != "26.3.1"} {
	post_message -type error "Cannot import script exported from Quartus Prime Pro version \"26.3.1 Build 78\" into current release \"$import_release\".\n\tOpen, upgrade, and validate the original system in VDS to ensure design correctness."
	return
}
proc get_current_hier {} {
set current_hier [vds::get_current_hier]
if {$current_hier == "|"} {
	set current_hier ""
}
return $current_hier
}

project_open top

vds::create_system qsys_top -force
vds::create_cell -properties { parameters:MASTER_ADDRESS_WIDTH {33} parameters:SLAVE_ADDRESS_WIDTH {20}  } -vlnv altera.com:ip:altera_address_span_extender: address_span_extender_0
vds::create_cell -properties { parameters:BURSTCOUNT_WIDTH {6} parameters:DATA_WIDTH {256} parameters:SLAVE_ADDRESS_WIDTH {17}  } -vlnv altera.com:ip:altera_address_span_extender: address_span_extender_1
vds::create_cell -properties { parameters:lvl1OutputRegA {true} parameters:lvl2OutputRegA {true} parameters:memorySize {524288}  } -vlnv altera.com:ip:intel_onchip_memory: boot_mem
vds::create_cell -properties { parameters:EXPLICIT_CLOCK_RATE {160000000}  } -vlnv altera.com:ip:altera_clock_bridge: clock_bridge_0
vds::create_cell -properties { parameters:EXPLICIT_CLOCK_RATE {55296000}  } -vlnv altera.com:ip:altera_clock_bridge: clock_bridge_1
vds::create_cell -properties { parameters:CTRL_ECC_AUTOCORRECT_EN {false} parameters:CTRL_ECC_WRITEBACK_EN {false} parameters:EX_DESIGN_USER_PLL_OUTPUT_FREQ_MHZ {110.0} parameters:MEM_CA_VREF {13} parameters:MEM_CHANNEL_DATA_DQ_WIDTH {32} parameters:MEM_CL_CYC {14} parameters:MEM_CWL_CYC {12} parameters:MEM_DQ_VREF {20} parameters:MEM_MINNUMREFSREQ {8192.0} parameters:MEM_NUM_CHANNELS {1} parameters:MEM_ODT_CA_X_CA_COMM {3} parameters:MEM_ODT_CA_X_CA_ENABLE {true} parameters:MEM_ODT_CA_X_CK_ENABLE {true} parameters:MEM_ODT_CA_X_CS_ENABLE {true} parameters:MEM_ODT_DQ_X_IDLE {off} parameters:MEM_ODT_DQ_X_RON {6} parameters:MEM_ODT_DQ_X_TGT_WR {5} parameters:MEM_OPERATING_FREQ_MHZ {800} parameters:MEM_PER_BANK_REF_EN {1} parameters:MEM_TCCD_NS {10.0} parameters:MEM_TCKCKEH_NS {3.75} parameters:MEM_TCKCKEL_NS {6.25} parameters:MEM_TCKEHCMD_NS {7.5} parameters:MEM_TCKELCK_NS {6.25} parameters:MEM_TCKELCMD_NS {6.25} parameters:MEM_TCKE_NS {7.5} parameters:MEM_TCMDCKE_NS {3.75} parameters:MEM_TCSCKEH_NS {1.75} parameters:MEM_TCSCKE_NS {1.75} parameters:MEM_TDQSCK_MAX_NS {3.5} parameters:MEM_TDQSCK_MIN_NS {1.5} parameters:MEM_TESCKE_NS {3.75} parameters:MEM_TFAW_NS {40.0} parameters:MEM_TMRD_NS {14.0} parameters:MEM_TMRR_NS {10.0} parameters:MEM_TMRWCKEL_NS {14.0} parameters:MEM_TMRW_NS {12.5} parameters:MEM_TPPD_CYC {4.0} parameters:MEM_TRAS_NS {42.0} parameters:MEM_TRCD_NS {18.0} parameters:MEM_TRC_NS {63.0} parameters:MEM_TREFI_NS {3904.0} parameters:MEM_TREFW_NS {3.2E7} parameters:MEM_TRFCAB_NS {380.0} parameters:MEM_TRFCPB_NS {190.0} parameters:MEM_TRPAB_NS {21.0} parameters:MEM_TRPPB_NS {18.0} parameters:MEM_TRRD_NS {10.0} parameters:MEM_TRTP_NS {10.0} parameters:MEM_TSR_NS {15.0} parameters:MEM_TWR_NS {18.0} parameters:MEM_TWTR_NS {10.0} parameters:MEM_TXP_NS {7.5} parameters:MEM_TXSR_NS {387.5} parameters:MEM_TZQCAL_NS {1000.0} parameters:MEM_TZQCKE_NS {3.75} parameters:MEM_TZQLAT_NS {30.0} parameters:MEM_VREF_CA_X_CA_VALUE {27.2} parameters:MEM_VREF_DQ_X_VALUE {18.0} parameters:MEM_WLS {1.0} parameters:PHY_AC_TX_EQUALIZATION {OFF} parameters:PHY_CK_TX_EQUALIZATION {OFF} parameters:PHY_CS_TX_EQUALIZATION {OFF} parameters:PHY_DQ_TX_EQUALIZATION {OFF} parameters:PHY_MAINBAND_ACCESS_MODE {ASYNC} parameters:PHY_REFCLK_FREQ_MHZ {200.0} parameters:PHY_SIDEBAND_ACCESS_MODE {FABRIC} parameters:PHY_SWIZZLE_MAP {BYTE_SWIZZLE_CH0=3,2,X,X,X,X,1,0; PIN_SWIZZLE_CH0_DQS0=3,2,1,0,5,4,7,6; PIN_SWIZZLE_CH0_DQS1=15,13,14,12,9,8,10,11; PIN_SWIZZLE_CH0_DQS2=16,18,17,19,23,20,22,21; PIN_SWIZZLE_CH0_DQS3=31,30,28,29,25,24,26,27;} parameters:PHY_TERM_X_AC_OUTPUT_IO_STD_TYPE {LVSTL} parameters:PHY_TERM_X_AC_SLEW_RATE {FASTEST} parameters:PHY_TERM_X_CK_OUTPUT_IO_STD_TYPE {DF_LVSTL} parameters:PHY_TERM_X_CK_SLEW_RATE {FASTEST} parameters:PHY_TERM_X_CS_OUTPUT_IO_STD_TYPE {LVSTL} parameters:PHY_TERM_X_CS_SLEW_RATE {FASTEST} parameters:PHY_TERM_X_DQS_IO_STD_TYPE {DF_LVSTL} parameters:PHY_TERM_X_DQ_IO_STD_TYPE {LVSTL} parameters:PHY_TERM_X_DQ_SLEW_RATE {FASTEST} parameters:PHY_TERM_X_DQ_VREF {17.5} parameters:PHY_TERM_X_GPIO_IO_STD_TYPE {LVCMOS} parameters:PHY_TERM_X_REFCLK_IO_STD_TYPE {TRUE_DIFF} parameters:PHY_TERM_X_R_S_AC_OUTPUT_OHM {SERIES_40_OHM_CAL} parameters:PHY_TERM_X_R_S_CK_OUTPUT_OHM {SERIES_40_OHM_CAL} parameters:PHY_TERM_X_R_S_CS_OUTPUT_OHM {SERIES_40_OHM_CAL} parameters:PHY_TERM_X_R_S_DQ_OUTPUT_OHM {SERIES_40_OHM_CAL} parameters:PHY_TERM_X_R_T_DQ_INPUT_OHM {RT_50_OHM_CAL} parameters:PHY_TERM_X_R_T_GPIO_INPUT_OHM {RT_OFF} parameters:PHY_TERM_X_R_T_REFCLK_INPUT_OHM {RT_DIFF}  } -vlnv altera.com:ip:emif_io96b_lpddr4: emif_io96b_lpddr4_0
vds::set_properties {state:preserve_for_debug 1} [vds::get_interface_pins emif_io96b_lpddr4_0|s0_axi4]
vds::create_cell -properties { parameters:dataCacheSize {16384} parameters:enableBranchPrediction {false} parameters:instCacheSize {16384} parameters:peripheralRegionABase {598016} parameters:peripheralRegionASize {8192} parameters:resetSlave {boot_mem.s1}  } -vlnv altera.com:ip:intel_niosv_g: intel_niosv_g_0
vds::create_cell -vlnv altera.com:ip:altera_reset_bridge: reset_bridge_0
vds::create_cell -vlnv altera.com:ip:altera_reset_bridge: reset_bridge_1
vds::create_cell -properties { parameters:AXI_interface {2} parameters:blockType {M20K} parameters:dualPort {1} parameters:idWidth {4} parameters:lvl1OutputRegA {true} parameters:lvl1OutputRegB {true} parameters:lvl2OutputRegA {true} parameters:lvl2OutputRegB {true} parameters:memorySize {2097152}  } -vlnv altera.com:ip:intel_onchip_memory: sys_cpu_ram
vds::create_cell -properties { parameters:idWidth {4} parameters:memorySize {8192}  } -vlnv altera.com:ip:intel_onchip_memory: sys_desc_mem
vds::create_cell -vlnv altera.com:ip:altera_avalon_jtag_uart: sys_jtag_uart
vds::create_cell -properties { parameters:core_variation {MAC_ONLY} parameters:eg_addr {13} parameters:enable_gmii_loopback {true} parameters:enable_hd_logic {false} parameters:ifGMII {RGMII} parameters:ing_addr {13} parameters:max_channels {4} parameters:mdio_clk_div {50} parameters:rx_adaptation_mode {manual} parameters:useMDIO {true} parameters:ux_txeq_main_tap {52} parameters:ux_txeq_post_tap_1 {5}  } -vlnv altera.com:ip:intel_eth_tse: sys_tse
vds::create_cell -properties { parameters:BURST_ENABLE {1} parameters:BURST_WRAPPING_SUPPORT {1} parameters:DATA_FIFO_DEPTH {4096} parameters:ERROR_ENABLE {1} parameters:ERROR_WIDTH {6} parameters:MAX_BURST_COUNT {64} parameters:MAX_BYTE {262144} parameters:MODE {2} parameters:PACKET_ENABLE {1} parameters:PREFETCHER_ENABLE {1} parameters:TRANSFER_TYPE {Unaligned Accesses}  } -vlnv altera.com:ip:altera_msgdma: sys_tse_msgdma_rx
vds::create_cell -properties { parameters:BURST_ENABLE {1} parameters:BURST_WRAPPING_SUPPORT {1} parameters:DATA_FIFO_DEPTH {4096} parameters:ERROR_ENABLE {1} parameters:ERROR_WIDTH {1} parameters:MAX_BURST_COUNT {64} parameters:MAX_BYTE {262144} parameters:MODE {1} parameters:PACKET_ENABLE {1} parameters:PREFETCHER_ENABLE {1} parameters:TRANSFER_TYPE {Unaligned Accesses}  } -vlnv altera.com:ip:altera_msgdma: sys_tse_msgdma_tx
vds::create_cell -properties { parameters:CORE_PATTERN_1 {1} parameters:CORE_PATTERN_2 {2} parameters:CORE_PATTERN_3 {3} parameters:CORE_PATTERN_4 {4} parameters:FIXED_HEIGHT {720} parameters:FIXED_WIDTH {1280} parameters:NUM_CORES {5} parameters:PIPELINE_READY {1} parameters:RUNTIME_CONTROL {1}  } -vlnv altera.com:ip:intel_vvp_tpg: vvp_tpg_0
vds::create_cell -properties { parameters:MAX_HEIGHT {720} parameters:MAX_WIDTH {1280} parameters:NUMBER_OF_COLOR_PLANES {3} parameters:P_AV_MM_DATA_WIDTH {256}  } -vlnv altera.com:ip:intel_vvp_vfw: vvp_vfw_0
vds::set_properties {state:preserve_for_debug 1} [vds::get_interface_pins vvp_vfw_0|av_mm_mem_write_host]
vds::connect_interface_net -dest address_span_extender_0|windowed_slave -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/address_span_extender_0.windowed_slave 0x00400000
vds::connect_interface_net -dest emif_io96b_lpddr4_0|s0_axi4 -src address_span_extender_0|expanded_master
vds::assign_base_address -connection address_span_extender_0.expanded_master/emif_io96b_lpddr4_0.s0_axi4 0x0000
vds::connect_interface_net -dest address_span_extender_0|cntl -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/address_span_extender_0.cntl 0x000928e0
vds::connect_interface_net -dest address_span_extender_1|windowed_slave -src vvp_vfw_0|av_mm_mem_write_host
vds::assign_base_address -connection vvp_vfw_0.av_mm_mem_write_host/address_span_extender_1.windowed_slave 0x0000
vds::connect_interface_net -dest emif_io96b_lpddr4_0|s0_axi4 -src address_span_extender_1|expanded_master
vds::assign_base_address -connection address_span_extender_1.expanded_master/emif_io96b_lpddr4_0.s0_axi4 0x0000
vds::connect_interface_net -dest address_span_extender_1|cntl -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/address_span_extender_1.cntl 0x000928d8
vds::connect_interface_net -dest boot_mem|s1 -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/boot_mem.s1 0x0000
vds::connect_interface_net -dest boot_mem|s1 -src intel_niosv_g_0|instruction_manager
vds::assign_base_address -connection intel_niosv_g_0.instruction_manager/boot_mem.s1 0x0000
vds::connect_interface_net -dest emif_io96b_lpddr4_0|s0_axi4lite -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/emif_io96b_lpddr4_0.s0_axi4lite 0x08000000
vds::connect_interface_net -dest sys_tse_msgdma_rx|csr_irq -src intel_niosv_g_0|platform_irq_rx
vds::set_interrupt_irq -connection intel_niosv_g_0.platform_irq_rx/sys_tse_msgdma_rx.csr_irq 1
vds::connect_interface_net -dest sys_tse_msgdma_tx|csr_irq -src intel_niosv_g_0|platform_irq_rx
vds::set_interrupt_irq -connection intel_niosv_g_0.platform_irq_rx/sys_tse_msgdma_tx.csr_irq 2
vds::connect_interface_net -dest vvp_vfw_0|frame_writer_int -src intel_niosv_g_0|platform_irq_rx
vds::set_interrupt_irq -connection intel_niosv_g_0.platform_irq_rx/vvp_vfw_0.frame_writer_int 3
vds::connect_interface_net -dest sys_jtag_uart|irq -src intel_niosv_g_0|platform_irq_rx
vds::set_interrupt_irq -connection intel_niosv_g_0.platform_irq_rx/sys_jtag_uart.irq 0
vds::connect_interface_net -dest intel_niosv_g_0|dm_agent -src intel_niosv_g_0|instruction_manager
vds::assign_base_address -connection intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent 0x00080000
vds::connect_interface_net -dest vvp_tpg_0|av_mm_control_agent -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/vvp_tpg_0.av_mm_control_agent 0x00092600
vds::connect_interface_net -dest vvp_vfw_0|av_mm_control_agent -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/vvp_vfw_0.av_mm_control_agent 0x00092400
vds::connect_interface_net -dest sys_jtag_uart|avalon_jtag_slave -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/sys_jtag_uart.avalon_jtag_slave 0x000928e8
vds::connect_interface_net -dest sys_tse|control_port -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/sys_tse.control_port 0x00092000
vds::connect_interface_net -dest sys_tse_msgdma_rx|csr -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/sys_tse_msgdma_rx.csr 0x000928a0
vds::connect_interface_net -dest sys_tse_msgdma_tx|csr -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/sys_tse_msgdma_tx.csr 0x00092880
vds::connect_interface_net -dest intel_niosv_g_0|dm_agent -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent 0x00080000
vds::connect_interface_net -dest sys_tse_msgdma_rx|prefetcher_csr -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/sys_tse_msgdma_rx.prefetcher_csr 0x00092860
vds::connect_interface_net -dest sys_tse_msgdma_tx|prefetcher_csr -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/sys_tse_msgdma_tx.prefetcher_csr 0x00092840
vds::connect_interface_net -dest sys_desc_mem|s1 -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/sys_desc_mem.s1 0x00090000
vds::connect_interface_net -dest sys_cpu_ram|s2 -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/sys_cpu_ram.s2 0x00200000
vds::connect_interface_net -dest intel_niosv_g_0|timer_sw_agent -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent 0x00092800
vds::connect_interface_net -dest sys_cpu_ram|s1 -src sys_tse_msgdma_rx|mm_write
vds::assign_base_address -connection sys_tse_msgdma_rx.mm_write/sys_cpu_ram.s1 0x00200000
vds::connect_interface_net -dest sys_cpu_ram|s2 -src sys_tse_msgdma_tx|mm_read
vds::assign_base_address -connection sys_tse_msgdma_tx.mm_read/sys_cpu_ram.s2 0x00200000
vds::connect_interface_net -dest sys_desc_mem|s1 -src sys_tse_msgdma_rx|descriptor_read_master
vds::assign_base_address -connection sys_tse_msgdma_rx.descriptor_read_master/sys_desc_mem.s1 0x00090000
vds::connect_interface_net -dest sys_desc_mem|s1 -src sys_tse_msgdma_tx|descriptor_read_master
vds::assign_base_address -connection sys_tse_msgdma_tx.descriptor_read_master/sys_desc_mem.s1 0x00090000
vds::connect_interface_net -dest sys_desc_mem|s1 -src sys_tse_msgdma_rx|descriptor_write_master
vds::assign_base_address -connection sys_tse_msgdma_rx.descriptor_write_master/sys_desc_mem.s1 0x00090000
vds::connect_interface_net -dest sys_desc_mem|s1 -src sys_tse_msgdma_tx|descriptor_write_master
vds::assign_base_address -connection sys_tse_msgdma_tx.descriptor_write_master/sys_desc_mem.s1 0x00090000
vds::connect_interface_net -dest sys_tse_msgdma_rx|st_sink -src sys_tse|receive
vds::connect_interface_net -dest sys_tse|transmit -src sys_tse_msgdma_tx|st_source
vds::connect_interface_net -dest vvp_vfw_0|axi4s_vid_in -src vvp_tpg_0|axi4s_vid_out
vds::export_interface_pin emif_io96b_lpddr4_0|mem_0 emif_io96b_lpddr4_0_mem_0
vds::export_interface_pin emif_io96b_lpddr4_0|mem_ck_0 emif_io96b_lpddr4_0_mem_ck_0
vds::export_interface_pin sys_tse|mac_mdio_connection sys_tse_mac_mdio_connection
vds::export_interface_pin sys_tse|mac_rgmii_connection sys_tse_mac_rgmii_connection
vds::export_interface_pin sys_tse|mac_status_connection sys_tse_mac_status_connection
vds::export_interface_pin sys_tse|mac_misc_connection triple_speed_ethernet_0_mac_misc_connection
vds::export_pin clock_bridge_0|in_clk clk
vds::connect_net -src clock_bridge_0|out_clk -dest reset_bridge_0|clk
vds::connect_net -src clock_bridge_0|out_clk -dest sys_jtag_uart|clk
vds::connect_net -src clock_bridge_0|out_clk -dest intel_niosv_g_0|clk
vds::connect_net -src clock_bridge_0|out_clk -dest sys_tse|clk
vds::connect_net -src clock_bridge_0|out_clk -dest sys_cpu_ram|clk1
vds::connect_net -src clock_bridge_0|out_clk -dest sys_desc_mem|clk1
vds::connect_net -src clock_bridge_0|out_clk -dest boot_mem|clk1
vds::connect_net -src clock_bridge_0|out_clk -dest sys_tse_msgdma_rx|clock
vds::connect_net -src clock_bridge_0|out_clk -dest sys_tse_msgdma_tx|clock
vds::connect_net -src clock_bridge_0|out_clk -dest address_span_extender_0|clock
vds::connect_net -src clock_bridge_0|out_clk -dest address_span_extender_1|clock
vds::connect_net -src clock_bridge_0|out_clk -dest sys_tse|ff_rx_clk
vds::connect_net -src clock_bridge_0|out_clk -dest sys_tse|ff_tx_clk
vds::connect_net -src clock_bridge_0|out_clk -dest vvp_vfw_0|mem_clock
vds::connect_net -src clock_bridge_0|out_clk -dest emif_io96b_lpddr4_0|s0_axi4_clock_in
vds::connect_net -src clock_bridge_0|out_clk -dest emif_io96b_lpddr4_0|s0_axi4lite_clock
vds::connect_net -src clock_bridge_1|out_clk -dest reset_bridge_1|clk
vds::connect_net -src clock_bridge_1|out_clk -dest vvp_tpg_0|main_clock
vds::connect_net -src clock_bridge_1|out_clk -dest vvp_vfw_0|main_clock
vds::export_pin emif_io96b_lpddr4_0|mem_reset_n emif_io96b_lpddr4_0_mem_reset_n
vds::export_pin emif_io96b_lpddr4_0|oct_0 emif_io96b_lpddr4_0_oct_0
vds::export_pin emif_io96b_lpddr4_0|ref_clk emif_io96b_lpddr4_0_ref_clk
vds::export_pin clock_bridge_1|in_clk hdmi_clk
vds::export_pin reset_bridge_1|in_reset hdmi_reset
vds::export_pin reset_bridge_0|in_reset reset
vds::connect_net -src reset_bridge_0|out_reset -dest emif_io96b_lpddr4_0|core_init_n
vds::connect_net -src reset_bridge_0|out_reset -dest vvp_vfw_0|mem_reset
vds::connect_net -src reset_bridge_0|out_reset -dest intel_niosv_g_0|reset
vds::connect_net -src reset_bridge_0|out_reset -dest sys_jtag_uart|reset
vds::connect_net -src reset_bridge_0|out_reset -dest sys_tse|reset
vds::connect_net -src reset_bridge_0|out_reset -dest address_span_extender_0|reset
vds::connect_net -src reset_bridge_0|out_reset -dest address_span_extender_1|reset
vds::connect_net -src reset_bridge_0|out_reset -dest sys_cpu_ram|reset1
vds::connect_net -src reset_bridge_0|out_reset -dest sys_desc_mem|reset1
vds::connect_net -src reset_bridge_0|out_reset -dest boot_mem|reset1
vds::connect_net -src reset_bridge_0|out_reset -dest sys_tse_msgdma_rx|reset_n
vds::connect_net -src reset_bridge_0|out_reset -dest sys_tse_msgdma_tx|reset_n
vds::connect_net -src reset_bridge_0|out_reset -dest emif_io96b_lpddr4_0|s0_axi4lite_reset_n
vds::connect_net -src reset_bridge_1|out_reset -dest vvp_tpg_0|main_reset
vds::connect_net -src reset_bridge_1|out_reset -dest vvp_vfw_0|main_reset
vds::export_pin sys_tse|rx_clk sys_tse_pcs_mac_rx_clock_connection
vds::export_pin sys_tse|tx_clk sys_tse_pcs_mac_tx_clock_connection
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter AUTO qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } address_span_extender_0.expanded_master
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter FIFO qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize TRUE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType EMBEDDED_MEMORY_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } intel_niosv_g_0.data_manager
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter AUTO qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } sys_tse_msgdma_rx.mm_write
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter AUTO qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } vvp_vfw_0.av_mm_mem_write_host
vds::set_pipelines {mm_interconnect_0|cmd_demux.src0/cmd_mux.sink0 0 mm_interconnect_0|cmd_demux.src1/cmd_mux_001.sink0 0 mm_interconnect_0|cmd_demux.src10/cmd_mux_010.sink0 0 mm_interconnect_0|cmd_demux.src11/cmd_mux_011.sink0 0 mm_interconnect_0|cmd_demux.src2/cmd_mux_002.sink0 0 mm_interconnect_0|cmd_demux.src3/cmd_mux_003.sink0 0 mm_interconnect_0|cmd_demux.src4/cmd_mux_004.sink0 0 mm_interconnect_0|cmd_demux.src5/cmd_mux_005.sink0 0 mm_interconnect_0|cmd_demux.src6/cmd_mux_006.sink0 0 mm_interconnect_0|cmd_demux.src7/cmd_mux_007.sink0 0 mm_interconnect_0|cmd_demux.src8/cmd_mux_008.sink0 0 mm_interconnect_0|cmd_demux.src9/cmd_mux_009.sink0 0 mm_interconnect_0|cmd_demux_001.src0/cmd_mux.sink1 0 mm_interconnect_0|cmd_demux_001.src1/cmd_mux_001.sink1 0 mm_interconnect_0|cmd_demux_001.src10/cmd_mux_010.sink1 0 mm_interconnect_0|cmd_demux_001.src11/cmd_mux_011.sink1 0 mm_interconnect_0|cmd_demux_001.src2/cmd_mux_002.sink1 0 mm_interconnect_0|cmd_demux_001.src3/cmd_mux_003.sink1 0 mm_interconnect_0|cmd_demux_001.src4/cmd_mux_004.sink1 0 mm_interconnect_0|cmd_demux_001.src5/cmd_mux_005.sink1 0 mm_interconnect_0|cmd_demux_001.src6/cmd_mux_006.sink1 0 mm_interconnect_0|cmd_demux_001.src7/cmd_mux_007.sink1 0 mm_interconnect_0|cmd_demux_001.src8/cmd_mux_008.sink1 0 mm_interconnect_0|cmd_demux_001.src9/cmd_mux_009.sink1 0 mm_interconnect_0|cmd_demux_002.src0/cmd_mux_008.sink2 0 mm_interconnect_0|cmd_demux_002.src1/cmd_mux_009.sink2 0 mm_interconnect_0|cmd_demux_003.src0/cmd_mux_008.sink3 0 mm_interconnect_0|cmd_demux_003.src1/cmd_mux_009.sink3 0 mm_interconnect_0|cmd_demux_004.src0/cmd_mux_008.sink4 0 mm_interconnect_0|cmd_demux_004.src1/cmd_mux_009.sink4 0 mm_interconnect_0|cmd_demux_005.src0/cmd_mux_008.sink5 0 mm_interconnect_0|cmd_demux_005.src1/cmd_mux_009.sink5 0 mm_interconnect_0|cmd_demux_006.src0/cmd_mux_008.sink6 0 mm_interconnect_0|cmd_demux_006.src1/cmd_mux_009.sink6 0 mm_interconnect_0|cmd_demux_007.src0/cmd_mux_008.sink7 0 mm_interconnect_0|cmd_demux_007.src1/cmd_mux_009.sink7 0 mm_interconnect_0|cmd_demux_008.src0/cmd_mux_005.sink2 0 mm_interconnect_0|cmd_demux_008.src1/cmd_mux_008.sink8 0 mm_interconnect_0|cmd_demux_009.src0/cmd_mux_005.sink3 0 mm_interconnect_0|cmd_demux_009.src1/cmd_mux_008.sink9 0 mm_interconnect_0|cmd_mux 0 mm_interconnect_0|cmd_mux.src/sys_jtag_uart_avalon_jtag_slave_burst_adapter.sink0 0 mm_interconnect_0|cmd_mux_001 0 mm_interconnect_0|cmd_mux_001.src/sys_tse_control_port_burst_adapter.sink0 0 mm_interconnect_0|cmd_mux_002 0 mm_interconnect_0|cmd_mux_002.src/sys_sysid_control_slave_burst_adapter.sink0 0 mm_interconnect_0|cmd_mux_003 0 mm_interconnect_0|cmd_mux_003.src/sys_tse_msgdma_rx_csr_burst_adapter.sink0 0 mm_interconnect_0|cmd_mux_004 0 mm_interconnect_0|cmd_mux_004.src/sys_tse_msgdma_tx_csr_burst_adapter.sink0 0 mm_interconnect_0|cmd_mux_005 0 mm_interconnect_0|cmd_mux_005.src/intel_niosv_g_0_dm_agent_burst_adapter.sink0 0 mm_interconnect_0|cmd_mux_006 0 mm_interconnect_0|cmd_mux_006.src/sys_tse_msgdma_rx_prefetcher_csr_burst_adapter.sink0 0 mm_interconnect_0|cmd_mux_007 0 mm_interconnect_0|cmd_mux_007.src/sys_tse_msgdma_tx_prefetcher_csr_burst_adapter.sink0 0 mm_interconnect_0|cmd_mux_008 0 mm_interconnect_0|cmd_mux_008.src/sys_cpu_ram_s1_burst_adapter.sink0 0 mm_interconnect_0|cmd_mux_009 0 mm_interconnect_0|cmd_mux_009.src/sys_desc_mem_s1_burst_adapter.sink0 0 mm_interconnect_0|cmd_mux_010 0 mm_interconnect_0|cmd_mux_010.src/sys_led_pio_s1_burst_adapter.sink0 0 mm_interconnect_0|cmd_mux_011 0 mm_interconnect_0|cmd_mux_011.src/intel_niosv_g_0_timer_sw_agent_burst_adapter.sink0 0 mm_interconnect_0|intel_niosv_g_0_data_manager_agent.read_cp/router_001.sink 1 mm_interconnect_0|intel_niosv_g_0_data_manager_agent.write_cp/router.sink 1 mm_interconnect_0|intel_niosv_g_0_dm_agent_agent.rp/router_015.sink 0 mm_interconnect_0|intel_niosv_g_0_dm_agent_burst_adapter.source0/intel_niosv_g_0_dm_agent_agent.cp 0 mm_interconnect_0|intel_niosv_g_0_instruction_manager_agent.read_cp/router_009.sink 0 mm_interconnect_0|intel_niosv_g_0_instruction_manager_agent.write_cp/router_008.sink 0 mm_interconnect_0|intel_niosv_g_0_instruction_manager_rd_limiter.cmd_src/cmd_demux_009.sink 0 mm_interconnect_0|intel_niosv_g_0_instruction_manager_rd_limiter.rsp_src/intel_niosv_g_0_instruction_manager_agent.read_rp 1 mm_interconnect_0|intel_niosv_g_0_instruction_manager_wr_limiter.cmd_src/cmd_demux_008.sink 0 mm_interconnect_0|intel_niosv_g_0_instruction_manager_wr_limiter.rsp_src/intel_niosv_g_0_instruction_manager_agent.write_rp 1 mm_interconnect_0|intel_niosv_g_0_timer_sw_agent_agent.rp/router_021.sink 0 mm_interconnect_0|intel_niosv_g_0_timer_sw_agent_burst_adapter.source0/intel_niosv_g_0_timer_sw_agent_agent.cp 0 mm_interconnect_0|router.src/cmd_demux.sink 0 mm_interconnect_0|router_001.src/cmd_demux_001.sink 0 mm_interconnect_0|router_002.src/sys_tse_msgdma_rx_descriptor_read_master_limiter.cmd_sink 0 mm_interconnect_0|router_003.src/sys_tse_msgdma_tx_descriptor_read_master_limiter.cmd_sink 0 mm_interconnect_0|router_004.src/cmd_demux_004.sink 0 mm_interconnect_0|router_005.src/cmd_demux_005.sink 0 mm_interconnect_0|router_006.src/sys_tse_msgdma_tx_mm_read_limiter.cmd_sink 0 mm_interconnect_0|router_007.src/cmd_demux_007.sink 0 mm_interconnect_0|router_008.src/intel_niosv_g_0_instruction_manager_wr_limiter.cmd_sink 0 mm_interconnect_0|router_009.src/intel_niosv_g_0_instruction_manager_rd_limiter.cmd_sink 0 mm_interconnect_0|router_010.src/rsp_demux.sink 0 mm_interconnect_0|router_011.src/rsp_demux_001.sink 1 mm_interconnect_0|router_012.src/rsp_demux_002.sink 0 mm_interconnect_0|router_013.src/rsp_demux_003.sink 1 mm_interconnect_0|router_014.src/rsp_demux_004.sink 1 mm_interconnect_0|router_015.src/rsp_demux_005.sink 0 mm_interconnect_0|router_016.src/rsp_demux_006.sink 1 mm_interconnect_0|router_017.src/rsp_demux_007.sink 1 mm_interconnect_0|router_018.src/rsp_demux_008.sink 0 mm_interconnect_0|router_019.src/rsp_demux_009.sink 0 mm_interconnect_0|router_020.src/rsp_demux_010.sink 0 mm_interconnect_0|router_021.src/rsp_demux_011.sink 0 mm_interconnect_0|rsp_demux.src0/rsp_mux.sink0 0 mm_interconnect_0|rsp_demux.src1/rsp_mux_001.sink0 0 mm_interconnect_0|rsp_demux_001.src0/rsp_mux.sink1 0 mm_interconnect_0|rsp_demux_001.src1/rsp_mux_001.sink1 0 mm_interconnect_0|rsp_demux_002.src0/rsp_mux.sink2 0 mm_interconnect_0|rsp_demux_002.src1/rsp_mux_001.sink2 0 mm_interconnect_0|rsp_demux_003.src0/rsp_mux.sink3 0 mm_interconnect_0|rsp_demux_003.src1/rsp_mux_001.sink3 0 mm_interconnect_0|rsp_demux_004.src0/rsp_mux.sink4 0 mm_interconnect_0|rsp_demux_004.src1/rsp_mux_001.sink4 0 mm_interconnect_0|rsp_demux_005.src0/rsp_mux.sink5 0 mm_interconnect_0|rsp_demux_005.src1/rsp_mux_001.sink5 0 mm_interconnect_0|rsp_demux_005.src2/rsp_mux_008.sink0 0 mm_interconnect_0|rsp_demux_005.src3/rsp_mux_009.sink0 0 mm_interconnect_0|rsp_demux_006.src0/rsp_mux.sink6 0 mm_interconnect_0|rsp_demux_006.src1/rsp_mux_001.sink6 0 mm_interconnect_0|rsp_demux_007.src0/rsp_mux.sink7 0 mm_interconnect_0|rsp_demux_007.src1/rsp_mux_001.sink7 0 mm_interconnect_0|rsp_demux_008.src0/rsp_mux.sink8 0 mm_interconnect_0|rsp_demux_008.src1/rsp_mux_001.sink8 0 mm_interconnect_0|rsp_demux_008.src2/rsp_mux_002.sink0 0 mm_interconnect_0|rsp_demux_008.src3/rsp_mux_003.sink0 0 mm_interconnect_0|rsp_demux_008.src4/rsp_mux_004.sink0 0 mm_interconnect_0|rsp_demux_008.src5/rsp_mux_005.sink0 0 mm_interconnect_0|rsp_demux_008.src6/rsp_mux_006.sink0 0 mm_interconnect_0|rsp_demux_008.src7/rsp_mux_007.sink0 0 mm_interconnect_0|rsp_demux_008.src8/rsp_mux_008.sink1 0 mm_interconnect_0|rsp_demux_008.src9/rsp_mux_009.sink1 0 mm_interconnect_0|rsp_demux_009.src0/rsp_mux.sink9 0 mm_interconnect_0|rsp_demux_009.src1/rsp_mux_001.sink9 0 mm_interconnect_0|rsp_demux_009.src2/rsp_mux_002.sink1 0 mm_interconnect_0|rsp_demux_009.src3/rsp_mux_003.sink1 0 mm_interconnect_0|rsp_demux_009.src4/rsp_mux_004.sink1 0 mm_interconnect_0|rsp_demux_009.src5/rsp_mux_005.sink1 0 mm_interconnect_0|rsp_demux_009.src6/rsp_mux_006.sink1 0 mm_interconnect_0|rsp_demux_009.src7/rsp_mux_007.sink1 0 mm_interconnect_0|rsp_demux_010.src0/rsp_mux.sink10 0 mm_interconnect_0|rsp_demux_010.src1/rsp_mux_001.sink10 0 mm_interconnect_0|rsp_demux_011.src0/rsp_mux.sink11 0 mm_interconnect_0|rsp_demux_011.src1/rsp_mux_001.sink11 0 mm_interconnect_0|rsp_mux.src/intel_niosv_g_0_data_manager_agent.write_rp 1 mm_interconnect_0|rsp_mux_001.src/intel_niosv_g_0_data_manager_agent.read_rp 1 mm_interconnect_0|rsp_mux_002.src/sys_tse_msgdma_rx_descriptor_read_master_limiter.rsp_sink 1 mm_interconnect_0|rsp_mux_003.src/sys_tse_msgdma_tx_descriptor_read_master_limiter.rsp_sink 1 mm_interconnect_0|rsp_mux_004.src/sys_tse_msgdma_rx_descriptor_write_master_agent.rp 1 mm_interconnect_0|rsp_mux_005.src/sys_tse_msgdma_tx_descriptor_write_master_agent.rp 0 mm_interconnect_0|rsp_mux_006.src/sys_tse_msgdma_tx_mm_read_limiter.rsp_sink 0 mm_interconnect_0|rsp_mux_007.src/sys_tse_msgdma_rx_mm_write_agent.rp 0 mm_interconnect_0|rsp_mux_008.src/intel_niosv_g_0_instruction_manager_wr_limiter.rsp_sink 1 mm_interconnect_0|rsp_mux_009.src/intel_niosv_g_0_instruction_manager_rd_limiter.rsp_sink 1 mm_interconnect_0|sys_cpu_ram_s1_agent.rp/router_018.sink 0 mm_interconnect_0|sys_cpu_ram_s1_burst_adapter.source0/sys_cpu_ram_s1_agent.cp 0 mm_interconnect_0|sys_desc_mem_s1_agent.rp/router_019.sink 0 mm_interconnect_0|sys_desc_mem_s1_burst_adapter.source0/sys_desc_mem_s1_agent.cp 0 mm_interconnect_0|sys_jtag_uart_avalon_jtag_slave_agent.rp/router_010.sink 0 mm_interconnect_0|sys_jtag_uart_avalon_jtag_slave_burst_adapter.source0/sys_jtag_uart_avalon_jtag_slave_agent.cp 0 mm_interconnect_0|sys_led_pio_s1_agent.rp/router_020.sink 0 mm_interconnect_0|sys_led_pio_s1_burst_adapter.source0/sys_led_pio_s1_agent.cp 0 mm_interconnect_0|sys_sysid_control_slave_agent.rp/router_012.sink 0 mm_interconnect_0|sys_sysid_control_slave_burst_adapter.source0/sys_sysid_control_slave_agent.cp 0 mm_interconnect_0|sys_tse_control_port_agent.rp/router_011.sink 1 mm_interconnect_0|sys_tse_control_port_burst_adapter.source0/sys_tse_control_port_agent.cp 0 mm_interconnect_0|sys_tse_msgdma_rx_csr_agent.rp/router_013.sink 1 mm_interconnect_0|sys_tse_msgdma_rx_csr_burst_adapter.source0/sys_tse_msgdma_rx_csr_agent.cp 0 mm_interconnect_0|sys_tse_msgdma_rx_descriptor_read_master_agent.cp/router_002.sink 1 mm_interconnect_0|sys_tse_msgdma_rx_descriptor_read_master_limiter.cmd_src/cmd_demux_002.sink 0 mm_interconnect_0|sys_tse_msgdma_rx_descriptor_read_master_limiter.rsp_src/sys_tse_msgdma_rx_descriptor_read_master_agent.rp 1 mm_interconnect_0|sys_tse_msgdma_rx_descriptor_write_master_agent.cp/router_004.sink 1 mm_interconnect_0|sys_tse_msgdma_rx_mm_write_agent.cp/router_007.sink 0 mm_interconnect_0|sys_tse_msgdma_rx_prefetcher_csr_agent.rp/router_016.sink 1 mm_interconnect_0|sys_tse_msgdma_rx_prefetcher_csr_burst_adapter.source0/sys_tse_msgdma_rx_prefetcher_csr_agent.cp 0 mm_interconnect_0|sys_tse_msgdma_tx_csr_agent.rp/router_014.sink 1 mm_interconnect_0|sys_tse_msgdma_tx_csr_burst_adapter.source0/sys_tse_msgdma_tx_csr_agent.cp 0 mm_interconnect_0|sys_tse_msgdma_tx_descriptor_read_master_agent.cp/router_003.sink 1 mm_interconnect_0|sys_tse_msgdma_tx_descriptor_read_master_limiter.cmd_src/cmd_demux_003.sink 0 mm_interconnect_0|sys_tse_msgdma_tx_descriptor_read_master_limiter.rsp_src/sys_tse_msgdma_tx_descriptor_read_master_agent.rp 1 mm_interconnect_0|sys_tse_msgdma_tx_descriptor_write_master_agent.cp/router_005.sink 1 mm_interconnect_0|sys_tse_msgdma_tx_mm_read_agent.cp/router_006.sink 1 mm_interconnect_0|sys_tse_msgdma_tx_mm_read_limiter.cmd_src/cmd_demux_006.sink 0 mm_interconnect_0|sys_tse_msgdma_tx_mm_read_limiter.rsp_src/sys_tse_msgdma_tx_mm_read_agent.rp 0 mm_interconnect_0|sys_tse_msgdma_tx_prefetcher_csr_agent.rp/router_017.sink 1 mm_interconnect_0|sys_tse_msgdma_tx_prefetcher_csr_burst_adapter.source0/sys_tse_msgdma_tx_prefetcher_csr_agent.cp 0 }
vds::validate_system
vds::save_system qsys_top

post_message "Script completed successfully."
