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
 
 

`timescale 1 ps / 1 ps
//`default_nettype none
//`define Enable_PLL_REFCLK
//`define Enable_I2C
//`define Enable_RS232
//`define Enable_GPIO
//`define Enable_SFP_CONTROL_STATUS
//`define Enable_QSFP_CONTROL_STATUS
//`define Enable_DDR4COMP0
//`define Enable_HPS_GPIO
//`define Enable_DDR4COMP1
//`define Enable_LPDDR4
//`define Enable_MIPI
//`define Enable_SMA
//`define Enable_SFP
//`define Enable_QSFP
//`define Enable_FMC
//`define Enable_RGMII
//`define Enable_SGMII
//`define Enable_USB
 
 
module  top (
`ifdef Enable_PLL_REFCLK
    // Board PLL reference clock
		input          fpga_core_resetn        , // Reset, low active
		input          hvio6c_pllrefclk1       , // Clock
		input          hvio6d_pllrefclk1       , // Clock      
		input          syspll_hvio_1a          , // Clock      
		input          syspll_hvio_1c          , // Clock 
		input          ptp_sample_clk_250m_p   ,
		input          tod_master_clk_125m_p   ,      
`endif
 
`ifdef Enable_I2C
        //I2C interfaces
        inout          sys_clock_i2c_scl       , 
        inout          sys_clock_i2c_sda       , 
        inout          fpga_3v3_scl            , 
        inout          fpga_3v3_sda            , 
        inout          mipi_3v3_cam_scl        , 
        inout          mipi_3v3_cam_sda        , 
        inout          sfp_3v3_scl             , 
        inout          sfp_3v3_sda             , 
        inout          fmc_scl                 , 
        inout          fmc_sda                 , 
`endif
 
`ifdef Enable_RS232
        //RS232
        input          rs232b_ad0              , 
        output         rs232b_ad1              , 
`endif
 
 
`ifdef Enable_GPIO
        //GPIOs
        input   [3:0]  remote_fpga_user_pb     , 
        input   [3:0]  remote_fpga_user_sw     , 
        input   [7:0]  max_fpga_spare          , 
        input   [7:0]  fpga_user_io            , 
        output  [3:0]  fpga_user_led           , 
        input   [3:0]  hsio_io                 , 
`endif
 
 
`ifdef Enable_SFP_CONTROL_STATUS
      //SFP control and status signals
        input          sfp1_3v3_prsntn         ,
        input          sfp1_3v3_tx_fault       ,
        input          sfp1_3v3_rx_los         ,
        output         sfp1_3v3_rs0            ,
        output         sfp1_3v3_rs1            ,
        output         sfp1_3v3_tx_dis         ,
        input          sfp2_3v3_prsntn         ,
        input          sfp2_3v3_tx_fault       ,
        input          sfp2_3v3_rx_los         ,
        output         sfp2_3v3_rs0            ,
        output         sfp2_3v3_rs1            ,
        output         sfp2_3v3_tx_dis         ,    
        output         sfp1_link_act_ledn      ,
        output         sfp2_link_act_ledn      ,
`endif
 
`ifdef Enable_QSFP_CONTROL_STATUS
        //QSFP control and status signals    
        input          qsfp_3v3_int_l          ,
        input          qsfp1_3v3_modprs_l      ,
        output         qsfp1_3v3_seln          ,
        output         qsfp1_3v3_reset_l       ,
        output         qsfp1_3v3_lpmode        ,
        input          qsfp2_3v3_modprs_l      ,
        output         qsfp2_3v3_seln          ,
        output         qsfp2_3v3_reset_l       ,
        output         qsfp2_3v3_lpmode        ,
        output         qsfp1_3v3_link_act_ledn ,
        output         qsfp2_3v3_link_act_ledn ,
`endif
 
 
`ifdef Enable_DDR4COMP0
        //Memory interface: DDR4 COMP
        input          ddr4_comp_refclk_p      , 
        output         ddr4_comp_ck_p          , 
        output         ddr4_comp_ck_n          , 
        output [16:0]  ddr4_comp_a             , 
        output         ddr4_comp_act_n         , 
        output [1:0]   ddr4_comp_ba            , 
        output [1:0]   ddr4_comp_bg            , 
        output         ddr4_comp_cke           , 
        output         ddr4_comp_cs_n          , 
        output         ddr4_comp_odt           , 
        output         ddr4_comp_reset_n       , 
        output         ddr4_comp_par           , 
        input          ddr4_comp_alert_n       , 
        inout  [4:0]   ddr4_comp_dqs_p         , 
        inout  [4:0]   ddr4_comp_dqs_n         , 
        inout  [4:0]   ddr4_comp_dbi_n         , 
        inout  [39:0]  ddr4_comp_dq            , 
        input          ddr4_comp_rzq           , 
`endif
 
`ifdef Enable_HPS_GPIO
        //HPS GPIO
        inout  [47:0]  hps_gpio                ,
`endif
 
 
`ifdef Enable_DDR4COMP1
        //Memory interface: DDR4 COMP1
        input          ddr4_comp1_refclk_p     ,
        output         ddr4_comp1_ck_p         ,
        output         ddr4_comp1_ck_n         ,
        output [16:0]  ddr4_comp1_a            ,
        output         ddr4_comp1_act_n        ,
        output [1:0]   ddr4_comp1_ba           ,
        output [1:0]   ddr4_comp1_bg           ,
        output         ddr4_comp1_cke          ,
        output         ddr4_comp1_cs_n         ,
        output         ddr4_comp1_odt          ,
        output         ddr4_comp1_reset_n      ,
        output         ddr4_comp1_par          ,
        input          ddr4_comp1_alert_n      ,
        inout  [4:0]   ddr4_comp1_dqs_p        ,
        inout  [4:0]   ddr4_comp1_dqs_n        ,
        inout  [4:0]   ddr4_comp1_dbi_n        ,
        inout  [39:0]  ddr4_comp1_dq           ,
        input          ddr4_comp1_rzq          ,              
`endif
 
 
`ifdef Enable_LPDDR4
        //Memory interface: LPDDR4
        input          lpddr4_refclk_p         ,
        output         lpddr4_ck_p             ,
        output         lpddr4_ck_n             ,
        output         lpddr4_cke              ,
        output         lpddr4_cs_n             ,
        output         lpddr4_reset_n          ,
        output [5:0]   lpddr4_ca               ,
        inout  [3:0]   lpddr4_dqs_p            ,
        inout  [3:0]   lpddr4_dqs_n            ,
        inout  [3:0]   lpddr4_dm               ,
        input          lpddr4_rzq              ,
        inout  [31:0]  lpddr4_dq               ,
`endif
 
`ifdef Enable_MIPI
        //MIPI interface
        input          mipi_fmc_clk2_m2c_p     ,
        output [3:0]   mipi_1v2_cam_d_p        , 
        output [3:0]   mipi_1v2_cam_d_n        , 
        output         mipi_1v2_cam_ck_p       ,      
        output         mipi_1v2_cam_ck_n       , 
        input          mipi_rzq                ,
        output         fmc_mipi_clk_sel        , 
        output         mipi_3v3_cam_pwren      , 
        output         mipi_3v3_cam_led        ,   
`endif
 
`ifdef Enable_SMA
        //SMA
        input          sma_refclk_p            , 
        input          sma_rx1_p               , 
        input          sma_rx1_n               , 
        output         sma_tx1_p               , 
        output         sma_tx1_n               ,
        input          sma_rx2_p               , 
        input          sma_rx2_n               , 
        output         sma_tx2_p               , 
        output         sma_tx2_n               ,
`endif
 
`ifdef Enable_SFP
        //SFP
        input          sfp_refclk_p            , 
        input          sfp1_rx_p               , 
        input          sfp1_rx_n               , 
        output         sfp1_tx_p               , 
        output         sfp1_tx_n               ,
        input          sfp2_rx_p               , 
        input          sfp2_rx_n               , 
        output         sfp2_tx_p               , 
        output         sfp2_tx_n               ,
`endif
 
 
`ifdef Enable_QSFP
        //QSFP
        input          qsfp1_refclk_p          , 
        input          qsfp2_refclk_p          , 
        input  [3:0]   qsfp1_rx_p              , 
        input  [3:0]   qsfp1_rx_n              , 
        output [3:0]   qsfp1_tx_p              , 
        output [3:0]   qsfp1_tx_n              ,
        input  [3:0]   qsfp2_rx_p              , 
        input  [3:0]   qsfp2_rx_n              , 
        output [3:0]   qsfp2_tx_p              , 
        output [3:0]   qsfp2_tx_n              ,
`endif
 
 
`ifdef Enable_FMC
        //FMC
        input          fmc_gbtclk0_m2c_p       , 
        input          fmc_gbtclk1_m2c_p       , 
        input  [7:0]   fmc_rx_p                , 
        input  [7:0]   fmc_rx_n                , 
        output [7:0]   fmc_tx_p                , 
        output [7:0]   fmc_tx_n                ,
        input          falan0                  , 
        input          falap0                  , 
        output         falan1                  , 
        output         falap1                  ,      
        input          falan2                  ,
        input          falap2                  ,
        output         falan3                  ,
        output         falap3                  ,
        input          falan4                  ,
        input          falap4                  ,
        input          falan5                  ,
        input          falap5                  ,
        output         falan6                  ,
        output         falap6                  ,
        input          falan7                  ,
        input          falap7                  ,
        output         falan8                  ,
        output         falap8                  ,
        input          falan9                  ,
        input          falap9                  ,
        output         falan10                 ,
        output         falap10                 ,
        input          falan11                 ,
        input          falap11                 ,
        output         falan12                 ,
        output         falap12                 ,
        input          falan13                 ,
        input          falap13                 ,
        output         falan14                 ,
        output         falap14                 ,
        input          falan15                 ,
        input          falap15                 ,
        output         falan16                 ,
        output         falap16                 ,
        input          falan17                 ,
        input          falap17                 ,
        output         falan18                 ,
        output         falap18                 ,
        input          falan19                 ,
        input          falap19                 ,
        output         falan20                 ,
        output         falap20                 ,
        input          falan21                 ,
        input          falap21                 ,
        output         falan22                 ,
        output         falap22                 ,
        input          falan23                 ,
        input          falap23                 ,
        input          falan24                 ,
        input          falap24                 ,
        output         falan25                 ,
        output         falap25                 ,
        input          falan26                 ,
        input          falap26                 ,
        output         falan27                 ,
        output         falap27                 ,
        input          falan28                 ,
        input          falap28                 ,
        output         falan29                 ,
        output         falap29                 ,
        input          falan30                 ,
        input          falap30                 ,
        output         falan31                 ,
        output         falap31                 ,
        output         falan32                 ,
        output         falap32                 ,
        output         falan33                 ,
        output         falap33                 , 
`endif
 
 
`ifdef Enable_RGMII
        //ETH RGMII
        input          rgmii_rxclk             , 
        input          rgmii_rxctl             , 
        input [3:0]    rgmii_rxd               , 
        output         rgmii_txclk             ,
        output         rgmii_txctl             ,  
        output [3:0]   rgmii_txd               , 
        output         rgmii_mdc               ,
        inout          rgmii_mdio              ,
        input          rgmii_led2_intn         ,
        output         rgmii_resetn            ,
`endif
 
 
 
`ifdef Enable_SGMII
        //ETH SGMII
        input          enet2_intn              , 
        output         enet2_resetn            , 
        inout          enet2_mdio              ,
        output         enet2_mdc               ,  
        input          sgmii_enet2_rxp         , 
        input          sgmii_enet2_rxn         , 
        output         sgmii_enet2_txp         , 
        output         sgmii_enet2_txn         ,
 
        input          enet1_refclk_p          ,
        input          enet1_intn              , 
        output         enet1_resetn            , 
        inout          enet1_mdio              ,
        output         enet1_mdc               ,  
        input          sgmii_enet1_rxp         ,
        input          sgmii_enet1_rxn         , 
        output         sgmii_enet1_txp         , 
        output         sgmii_enet1_txn         ,
`endif
 
`ifdef Enable_USB        
		//USB
        input          usb3_refclk_p           , 
        input          usb3_ssrx_0_p           , 
        input          usb3_ssrx_0_n           , 
        output         usb3_sstx_0_p           , 
        output         usb3_sstx_0_n           , 
        input          usb_3v3_flt_bar         , 
        input          usb_3v3_vbus_det        ,      
        input          usb_3v3_usb31_id        , 
        output         usb_3v3_vbus_ctrl       , 
`endif
);

endmodule

