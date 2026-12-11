// (C) 2001-2026 Altera Corporation. All rights reserved.
// Your use of Altera Corporation's design tools, logic functions and other 
// software and tools, and its AMPP partner logic functions, and any output 
// files from any of the foregoing (including device programming or simulation 
// files), and any associated documentation or information are expressly subject 
// to the terms and conditions of the Altera Program License Subscription 
// Agreement, Altera IP License Agreement, or other applicable 
// license agreement, including, without limitation, that your use is for the 
// sole purpose of programming logic devices manufactured by Altera and sold by 
// Altera or its authorized distributors.  Please refer to the applicable 
// agreement for further details.


`timescale 1ns / 100ps

//`define Enable_PLL_REFCLK
//`define Enable_I2C
//`define Enable_GPIO
//`define Enable_DDR4COMP0
//`define Enable_SPI
//`define Enable_INTERRUPT
//`define Enable_TSN
//`define Enable_TRISYNC
//`define Enable_SI569
//`define Enable_LMH12XX
//`define Enable_TOD
//`define Enable_DDR4COMP1
//`define Enable_DDR4COMP2
//`define Enable_HPS_GPIO
//`define Enable_MIPI
//`define Enable_FMC
//`define Enable_DISPLAYPORT
//`define Enable_HDMI
//`define Enable_PCIE
//`define Enable_UX_REFCLK
//`define Enable_SFP
//`define Enable_SGMII
//`define Enable_USB
//`define Enable_HVIO_EXPANSION

module  top (
`ifdef Enable_PLL_REFCLK
        // Reset & Clock  [Bank 6A, 3.3-V LVCMOS]
        input          fpga_resetn              , // Reset, active-low
        input          fpga_warm_reset          , // Warm reset input
        input          clk_hvio_6a_100m         , // 100 MHz system clock
                                      
`endif
`ifdef Enable_GPIO
        // GPIOs  [Bank 6A, 3.3-V LVCMOS]
        input       hvio_push_button         ,
        input          gpio_dip_switch0         ,
        input          gpio_dip_switch1         ,
        input          remote_pb_fpga           ,
        input          remote_dip_fpga          ,
        output         gpio_led                 ,

`endif
`ifdef Enable_I2C
         //I2C interfaces
         //i2c_fmc_sda/scl,   [Bank 5B, 3.3-V LVCMOS]
         inout       i2c_fmc_sda              ,
         inout       i2c_fmc_scl              ,
         //i2c_scl2/sda2_c2m                        [Bank 6B, 3.3-V LVCMOS]
        inout          i2c_scl2_c2m             ,
        inout          i2c_sda2_c2m             ,
         inout       bmc_uart_rxd_i2c_scl     ,
         inout       bmc_uart_txd_i2c_sda     ,
         //mipi_i2c_*, i2c_hdmi_dp_sdi_sfp_*       [Bank 5A, 1.8-V LVCMOS]
         inout       mipi_i2c_sda_spi_mosi    ,
         inout       mipi_i2c_scl_spi_sclk    ,
         inout       i2c_hdmi_dp_sdi_sfp_sda  ,
         inout       i2c_hdmi_dp_sdi_sfp_scl  ,
         //pcie_edge_smb*                           [Bank 5B, 3.3-V LVCMOS]
         inout       pcie_edge_smbdat         ,
         inout       pcie_edge_smbclk         ,

`endif
`ifdef Enable_SPI
        // SPI connected to MAX10  [Bank 5B, 3.3-V LVCMOS]
        input          bmc_spi_mosi             ,
        input          bmc_spi_sclk             ,
        output         bmc_spi_miso             ,
        input          bmc_spi_cs               ,

`endif
`ifdef Enable_INTERRUPT
        // Interrupt  [Bank 6B, 3.3-V LVCMOS]
        input          remote_en_c2m            ,

`endif
`ifdef Enable_TSN
        // TSN 1pps  
        input          tsn_hvio_1pps_in         ,
        output         tsn_hvio_1pps_out        ,
        input          clk_si5518_out1_1pps     ,

`endif
`ifdef Enable_TRISYNC
        // Tri-level sync  [Bank 5A, 1.8-V LVCMOS]
        output         trisync                  ,

`endif
`ifdef Enable_SI569
        // SI569 PWM VCXO  
        output         si569_pwm_vcxo_1         ,
        output         si569_pwm_vcxo_2         ,
        output         si569_pwm_vcxo_3         ,
        output         si569_pwm_vcxo_4         ,

`endif
`ifdef Enable_LMH12XX
        // LMH1218/1219  [Bank 5B, 3.3-V LVCMOS]
        input          lmh1218_lock             ,
        input          lmh1218_los_int_n        ,
        input          lmh1219_lock_n           ,
      
`endif
`ifdef Enable_TOD
        // TOD Clock  [Bank 2A, 1.2V TRUE DIFFERENTIAL SIGNALING]
        input          clk_tod_156m_dp          ,
        input          clk_tod_156m_dn          ,
      
`endif
`ifdef Enable_DDR4COMP0
        // Memory interface: DDR4 COMP Bank 2B  [EMIF — IO_STANDARD managed by EMIF IP]
        input          clk_2b_ddr4_150m_dp      ,
        output         m_0_ddr4_clk_dp          , 
        output         m_0_ddr4_clk_dn          , 
        output [16:0]  m_0_ddr4_a               , 
        output         m_0_ddr4_act_n           , 
        output [1:0]   m_0_ddr4_ba              , 
        output [1:0]   m_0_ddr4_bg              , 
        output         m_0_ddr4_cke             , 
        output [1:0]   m_0_ddr4_cs_n            , 
        output         m_0_ddr4_odt             , 
        output         m_0_ddr4_reset_n         , 
        output         m_0_ddr4_par             , 
        input          m_0_ddr4_alert_n         , 
        inout  [4:0]   m_0_ddr4_dqs_p           , 
        inout  [4:0]   m_0_ddr4_dqs_n           , 
        inout [4:0]    m_0_ddr4_dbi_n           ,
        inout  [39:0]  m_0_ddr4_dq              , 
        input          rzq_b_2b                 ,
      
`endif
`ifdef Enable_DDR4COMP1
        // Memory interface: DDR4 COMP Bank 3A  [EMIF — IO_STANDARD managed by EMIF IP]
        input          clk_3a_ddr4_150m_dp      ,
        output         m_1_ddr4_clk_dp          , 
        output         m_1_ddr4_clk_dn          , 
        output [16:0]  m_1_ddr4_a               , 
        output         m_1_ddr4_act_n           , 
        output [1:0]   m_1_ddr4_ba              , 
        output [1:0]   m_1_ddr4_bg              , 
        output         m_1_ddr4_cke             , 
        output         m_1_ddr4_cs_n            , 
        output         m_1_ddr4_odt             , 
        output         m_1_ddr4_reset_n         , 
        output         m_1_ddr4_par             , 
        input          m_1_ddr4_alert_n         , 
        inout  [4:0]   m_1_ddr4_dqs_p           , 
        inout  [4:0]   m_1_ddr4_dqs_n           , 
        inout  [4:0]   m_1_ddr4_dbi_n           , 
        inout  [39:0]  m_1_ddr4_dq              , 
        input          rzq_b_3a                 , 
      
`endif
`ifdef Enable_DDR4COMP2
        // Memory interface: DDR4 COMP Bank 3B  [EMIF — IO_STANDARD managed by EMIF IP]
        input          clk_3b_ddr4_150m_dp      ,
        output         m_2_ddr4_clk_dp          , 
        output         m_2_ddr4_clk_dn          , 
        output [16:0]  m_2_ddr4_a               , 
        output         m_2_ddr4_act_n           , 
        output [1:0]   m_2_ddr4_ba              , 
        output [1:0]   m_2_ddr4_bg              , 
        output         m_2_ddr4_cke             , 
        output         m_2_ddr4_cs_n            , 
        output         m_2_ddr4_odt             , 
        output         m_2_ddr4_reset_n         , 
        output         m_2_ddr4_par             , 
        input          m_2_ddr4_alert_n         , 
        inout  [4:0]   m_2_ddr4_dqs_p           , 
        inout  [4:0]   m_2_ddr4_dqs_n           , 
        inout  [4:0]   m_2_ddr4_dbi_n           , 
        inout  [39:0]  m_2_ddr4_dq              , 
        input          rzq_b_3b                 , 
      
`endif
`ifdef Enable_HPS_GPIO
        // HPS GPIO  [HPS dedicated pins — 1.8-V] — source: GHRD
      inout          clk_hps_100m             ,
      inout          eth_int_n                ,
      inout          uart_ft4232_txd          ,
      inout          uart_ft4232_rxd          ,
      inout          hps_1pps_out             ,
      inout          hps_1pps_in              ,
      inout          phy_mdio                 ,
      inout          phy_mdc                  ,
      inout          hps_i2c_sda              ,
      inout          hps_i2c_scl              ,
      inout          hps_rst_out_n            ,
      inout          hps_heart_beat_led       ,
      inout          clk_ulpi_60m             ,
      inout          usb1_ulpi_stp            ,
      inout          usb1_ulpi_dir            ,
      inout          usb1_ulpi_data0          ,
      inout          usb1_ulpi_data1          ,
      inout          usb1_ulpi_nxt            ,
      inout          usb1_ulpi_data2          ,
      inout          usb1_ulpi_data3          ,
      inout          usb1_ulpi_data4          ,
      inout          usb1_ulpi_data5          ,
      inout          usb1_ulpi_data6          ,
      inout          usb1_ulpi_data7          ,
      inout          m_sd_data0               ,
      inout          m_sd_data1               ,
      inout          m_sd_clk                 ,
      inout          intn_c2m                 ,
      inout          hps_push_button          ,
      inout          m_sd_data2               ,
      inout          m_sd_data3               ,
      inout          m_sd_cmd                 ,
      inout          jtag_hps_tck             ,
      inout          jtag_hps_tms             ,
      inout          jtag_hps_tdo             ,
      inout          jtag_hps_tdi             ,
      inout          rgmii_tx_clk             ,
      inout          rgmii_tx_ctrl            ,
      inout          rgmii_rx_clk             ,
      inout          rgmii_rx_ctrl            ,
      inout          rgmii_txd_0              ,
      inout          rgmii_txd_1              ,
      inout          rgmii_rxd_0              ,
      inout          rgmii_rxd_1              ,
      inout          rgmii_txd_2              ,
      inout          rgmii_txd_3              ,
      inout          rgmii_rxd_2              ,
      inout          rgmii_rxd_3              ,
      
   
`endif
`ifdef Enable_MIPI
        // MIPI interface
        input          clk_2a_150m_dp           ,
        input          clk_2a_150m_dn           ,
        inout          mipi0_clk_dp             ,
        inout          mipi0_clk_dn             ,
        inout          mipi1_clk_dp             ,
        inout          mipi1_clk_dn             ,
        inout [3:0]    mipi0_data_dp            ,
        inout [3:0]    mipi0_data_dn            ,
        inout [3:0]    mipi1_data_dp            ,
        inout [3:0]    mipi1_data_dn            ,
        input          mipi_rzq                 ,
        // MIPI sideband control  [Bank 5A, 1.8-V LVCMOS]
        output         mipi_xhs0               ,
        input          mipi_spi_miso           ,
        output         mipi_xvs0               ,
        output         mipi0_fstrobe           ,
        output         mipi_xtrig0             ,
        output         mipi_spi_cs             ,
        output         mipi1_fstrobe           ,

`endif
`ifdef Enable_FMC
        // FMC
        input          clk_fmc_gbtclk1_c_dp     ,
        input          clk_fmc_gbtclk1_c_dn     ,
        input          clk_mux_si5518_out5_si569_dp  ,
        input          clk_mux_si5518_out5_si569_dn  ,
        input          clk_mux_si549_fmc_gbtclk0_dp  ,
        input          clk_mux_si549_fmc_gbtclk0_dn  ,
        input          clk_mux_si5518_out6_out10_dp  ,
        input          clk_mux_si5518_out6_out10_dn  ,
`endif
`ifdef Enable_FMC
        // FMC transceivers  [Banks 1A/1B]
        input  [7:0]   fmc_rx_dp                ,
        input  [7:0]   fmc_rx_dn                ,
        output [7:0]   fmc_tx_dp                ,
        output [7:0]   fmc_tx_dn                ,
`endif
`ifdef Enable_FMC
        // FMC clocks  [Bank 2A, 1.2V]
        input          fmc_clk0_m2c_dn          ,
        input          fmc_clk0_m2c_dp          ,
        input          fmc_clk1_m2c_dn          ,
        input          fmc_clk1_m2c_dp          ,
`endif
`ifdef Enable_FMC
        // FMC LA[0]  [Bank 2A, 1.2 V]; LA[1..30] [Bank 2A, see board schematic]
        input          fmc_la_0_dn              ,
        input          fmc_la_0_dp              ,
        output         fmc_la_1_dn              , 
        output         fmc_la_1_dp              ,      
        input          fmc_la_2_dn              ,
        input          fmc_la_2_dp              ,
        output         fmc_la_3_dn              ,
        output         fmc_la_3_dp              ,
        input          fmc_la_4_dn              ,
        input          fmc_la_4_dp              ,
        input          fmc_la_5_dn              ,
        input          fmc_la_5_dp              ,
        output         fmc_la_6_dn              ,
        output         fmc_la_6_dp              ,
        input          fmc_la_7_dn              ,
        input          fmc_la_7_dp              ,
        output         fmc_la_8_dn              ,
        output         fmc_la_8_dp              ,
        input          fmc_la_9_dn              ,
        input          fmc_la_9_dp              ,
        output         fmc_la_10_dn             ,
        output         fmc_la_10_dp             ,
        input          fmc_la_11_dn             ,
        input          fmc_la_11_dp             ,
        output         fmc_la_12_dn             ,
        output         fmc_la_12_dp             ,
        input          fmc_la_13_dn             ,
        input          fmc_la_13_dp             ,
        output         fmc_la_14_dn             ,
        output         fmc_la_14_dp             ,
        input          fmc_la_15_dn             ,
        input          fmc_la_15_dp             ,
        output         fmc_la_16_dn             ,
        output         fmc_la_16_dp             ,
        input          fmc_la_17_dn             ,
        input          fmc_la_17_dp             ,
        output         fmc_la_18_dn             ,
        output         fmc_la_18_dp             ,
        input          fmc_la_19_dn             ,
        input          fmc_la_19_dp             ,
        output         fmc_la_20_dn             ,
        output         fmc_la_20_dp             ,
        input          fmc_la_21_dn             ,
        input          fmc_la_21_dp             ,
        output         fmc_la_22_dn             ,
        output         fmc_la_22_dp             ,
        input          fmc_la_23_dn             ,
        input          fmc_la_23_dp             ,
        input          fmc_la_24_dn             ,
        input          fmc_la_24_dp             ,
        output         fmc_la_25_dn             ,
        output         fmc_la_25_dp             ,
        input          fmc_la_26_dn             ,
        input          fmc_la_26_dp             ,
        output         fmc_la_27_dn             ,
        output         fmc_la_27_dp             ,
        input          fmc_la_28_dn             ,
        input          fmc_la_28_dp             ,
        output         fmc_la_29_dn             ,
        output         fmc_la_29_dp             ,
        input          fmc_la_30_dn             ,
        input          fmc_la_30_dp             ,
`endif
`ifdef Enable_FMC
        // FMC LA[31]  [Bank 6D, 1.8-V LVCMOS]
        output         fmc_la_31_dn             ,
        output         fmc_la_31_dp             ,
`endif
`ifdef Enable_FMC
        // FMC LA[32..33]  
        output         fmc_la_32_dn             ,
        output         fmc_la_32_dp             ,
        output         fmc_la_33_dn             ,
        output         fmc_la_33_dp             ,

`endif
`ifdef Enable_DISPLAYPORT
        // Display Port transceivers  [Bank 4A]
        input          clk_si549_disp_port_100m_dp ,
        input          clk_si549_disp_port_100m_dn ,
        input          clk_si5518_out17_100m_dp    ,
        input          clk_si5518_out17_100m_dn    ,
        input  [3:0]   disp_port_rx_dp             ,
        input  [3:0]   disp_port_rx_dn             ,
        output [3:0]   disp_port_tx_dp             ,
        output [3:0]   disp_port_tx_dn             ,
        // Display AUX sideband  [Bank 6D, 1.8-V LVCMOS]
        input          disp_port_rx_aux_drv_out    ,
        output         disp_port_rx_aux_drv_in     ,
        input          disp_port_rx_con_hpd        ,
        output         disp_port_rx_aux_dp_sense   ,
        input          disp_port_rx_aux_drv_oe     ,
        output         disp_port_rx_aux_dn_sense   ,
        input          disp_port_tx_aux_drv_oe     ,
        output         disp_port_tx_con_hpd_n      ,
        input          disp_port_tx_aux_drv_out    ,
        output         disp_port_tx_con_config1_n  ,
        output         disp_port_tx_aux_drv_in     ,

`endif
`ifdef Enable_HDMI
        // HDMI Port transceivers  [Bank 4B]
        input          clk_hdmi_rx_dp              ,
        input          clk_hdmi_rx_dn              ,
        input          clk_mux_si5518_si569_100m_dp ,
        input          clk_mux_si5518_si569_100m_dn ,
        input  [3:0]   hdmi_rx_dp                  ,
        input  [3:0]   hdmi_rx_dn                  ,
        output [2:0]   hdmi_tx_dp                  ,
        output [2:0]   hdmi_tx_dn                  ,
        output         hdmi_tx_clk_dp              ,
        output         hdmi_tx_clk_dn              ,
        // HDMI sideband  [Bank 5A, 1.8-V LVCMOS]
        input          hdmi_rx_hpd_n               ,
        input          hdmi_rx_5v_sense            ,
        inout          hdmi_rx_con_sda             ,
        inout          hdmi_rx_con_scl             ,
        inout          hdmi_tx_con_sda             ,
        inout          hdmi_tx_con_scl             ,
        input          hdmi_tx_hpd_n               ,
        input          clk_hdmi_1b_100m_dp         ,
        input          clk_hdmi_1b_100m_dn         ,
        input          clk_hdmi_4b_100m_dp         ,
        input          clk_hdmi_4b_100m_dn         ,

`endif
`ifdef Enable_PCIE
        // PCIe Port  [Bank 4C]
        // pcie_perstn: Bank 6B, 3.3-V LVCMOS
        input          clk_si5518_out15_100m_dp ,
        input          clk_si5518_out15_100m_dn ,
        input          clk_si53254_out0_100m_dp ,
        input          clk_si53254_out0_100m_dn ,
        input  [3:0]   pcie_rx_dp               ,
        input  [3:0]   pcie_rx_dn               ,
        output [3:0]   pcie_tx_dp               ,
        output [3:0]   pcie_tx_dn               ,
        input          pcie_perstn              ,
       
`endif
`ifdef Enable_UX_REFCLK
        // Reference clock on Bank 1C shared by SFP/SGMII/USB
        // [Bank 1C, CURRENT MODE LOGIC (CML)]
        input          clk_ux_1c_r_dp           ,
        input          clk_ux_1c_r_dn           ,
        input          clk_ux_1c_g_100m_dp      ,
        input          clk_ux_1c_g_100m_dn      ,
        output         ux_1c_clkout_ch2_dp      ,
        output         ux_1c_clkout_ch2_dn      ,
      
`endif
`ifdef Enable_SFP
        // SFP Port
        // sfp28_rx_dp/dn, sfp28_tx_dp/dn: [Bank 1C, HIGH SPEED DIFFERENTIAL I/O]
        input          sfp28_rx_dp              ,
        input          sfp28_rx_dn              ,
        output         sfp28_tx_dp              ,
        output         sfp28_tx_dn              ,
        // sfp28_int: [Bank 5A, 1.8-V LVCMOS]
        input          sfp28_int                ,
        // sfp28_tx_fault, sfp28_los, sfp28_mod_det, sfp28_tx_disable: [Bank 6B, 3.3-V LVCMOS]
        input          sfp28_tx_fault           ,
        input          sfp28_los                ,
        input          sfp28_mod_det            ,
        output         sfp28_tx_disable         ,

`endif
`ifdef Enable_SGMII
        // ETH SGMII
        // Transceivers: [Bank 1C, HIGH SPEED DIFFERENTIAL I/O]
        input          eth0_sgmii_rx_dp         ,
        input          eth0_sgmii_rx_dn         ,
        input          eth1_sgmii_rx_dp         ,
        input          eth1_sgmii_rx_dn         ,
        output         eth0_sgmii_tx_dp         ,
        output         eth0_sgmii_tx_dn         ,
        output         eth1_sgmii_tx_dp         ,
        output         eth1_sgmii_tx_dn         ,
        // eth0_int_n: [Bank 6C, 1.8-V LVCMOS]
        // eth1_int_n, eth_mdio, eth_mdc: 
        input          eth0_int_n               ,
        input          eth1_int_n               ,
        inout          eth_mdio                 ,
        output         eth_mdc                  ,
      
`endif
`ifdef Enable_USB
        // USB
        // Transceivers: [Bank 1C]
        input          usb3_ux_1c_rx_dp         ,
        input          usb3_ux_1c_rx_dn         ,
        output         usb3_ux_1c_tx_dp         ,
        output         usb3_ux_1c_tx_dn         ,
`endif
`ifdef Enable_USB
        // USB sideband: [Bank 6B, 3.3-V LVCMOS] — source: GHRD
        input          vbus_det                 ,
        output         usb_vbus_en              ,
        output         usb3_mux_en_n            ,
        input          usb3_fault_n             ,
        input          usb3_mux_int_n           ,
        input          usb_id                   ,
        
`endif
`ifdef Enable_HVIO_EXPANSION
        // HVIO expansion port (MAX10 interface)
      inout          a5e_hvio_6d_1            ,
      inout          a5e_hvio_6d_2            ,
      inout          a5e_hvio_6d_3            ,
      inout          a5e_hvio_6d_4            ,
      inout          a5e_hvio_6d_5            ,
      inout          a5e_hvio_6d_6            ,
      inout          a5e_hvio_6d_7            ,
      inout          a5e_hvio_6d_19           ,
      inout          a5e_hvio_6d_14           ,
        // a5e_hvio_6c_*: [Bank 6C, 1.8-V LVCMOS]
        inout          a5e_hvio_6c_1            ,
      inout          a5e_hvio_6c_2            ,
      inout          a5e_hvio_6c_3            ,
      inout          a5e_hvio_6c_4            ,
      inout          a5e_hvio_6c_7            ,
      inout          a5e_hvio_6c_10           ,
      inout          a5e_hvio_6c_12           ,
      inout          a5e_hvio_6c_13           ,
      inout          a5e_hvio_6c_15           ,
      inout          a5e_hvio_6c_16           ,
      inout          a5e_hvio_6c_17           ,
      inout          a5e_hvio_6c_20           ,
      // a5e_hvio_6b_*: [Bank 6B, 3.3-V LVCMOS]; 
      inout          a5e_hvio_6b_1            ,
      inout          a5e_hvio_6b_2            ,
      inout          a5e_hvio_6b_4            ,
      inout          a5e_hvio_6b_6            ,
      inout          a5e_hvio_6b_7            ,
      inout          a5e_hvio_6b_8            ,
      inout          a5e_hvio_6b_9            ,
      inout          a5e_hvio_6b_11           ,
      inout          a5e_hvio_6b_12           ,
      inout          a5e_hvio_6b_15           ,
      inout          a5e_hvio_6b_16           ,
      inout          a5e_hvio_6b_17           ,
      inout          a5e_hvio_6b_18           ,
      inout          a5e_hvio_6b_19           ,
      inout          a5e_hvio_6b_20           ,     
`endif
      );

endmodule
