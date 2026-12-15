# XC7Z035-2FFG676I Carrier Board - FMC-LPC (J8) Bank 12 / Bank 13 Pinout (VCCO = VADJ = 3.3V HR)
# Synced to actual PCB trace pairing (non-inverted P->P, N->N; 6/6 CC pairs on MRCC/SRCC)

set_property PACKAGE_PIN AC13 [get_ports {FMC_CLK0_M2C_P}] # H4 <-> J2_83 (PL_B12_L12_P Bank 12 MRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_CLK0_M2C_P}]
set_property PACKAGE_PIN AD13 [get_ports {FMC_CLK0_M2C_N}] # H5 <-> J2_85 (PL_B12_L12_N Bank 12 MRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_CLK0_M2C_N}]
set_property PACKAGE_PIN AC14 [get_ports {FMC_CLK1_M2C_P}] # G2 <-> J2_79 (PL_B12_L13_P Bank 12 MRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_CLK1_M2C_P}]
set_property PACKAGE_PIN AD14 [get_ports {FMC_CLK1_M2C_N}] # G3 <-> J2_81 (PL_B12_L13_N Bank 12 MRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_CLK1_M2C_N}]
set_property PACKAGE_PIN AD23 [get_ports {FMC_LA00_CC_P}] # G6 <-> J2_5 (PL_B13_L11_P Bank 13 SRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA00_CC_P}]
set_property PACKAGE_PIN AD24 [get_ports {FMC_LA00_CC_N}] # G7 <-> J2_7 (PL_B13_L11_N Bank 13 SRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA00_CC_N}]
set_property PACKAGE_PIN AC21 [get_ports {FMC_LA01_CC_P}] # D8 <-> J2_10 (PL_B13_L14_P Bank 13 SRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA01_CC_P}]
set_property PACKAGE_PIN AC22 [get_ports {FMC_LA01_CC_N}] # D9 <-> J2_12 (PL_B13_L14_N Bank 13 SRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA01_CC_N}]
set_property PACKAGE_PIN AF24 [get_ports {FMC_LA02_P}] # H7 <-> J2_9 (PL_B13_L05_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA02_P}]
set_property PACKAGE_PIN AF25 [get_ports {FMC_LA02_N}] # H8 <-> J2_11 (PL_B13_L05_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA02_N}]
set_property PACKAGE_PIN AA19 [get_ports {FMC_LA03_P}] # G9 <-> J2_14 (PL_B13_L22_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA03_P}]
set_property PACKAGE_PIN AB19 [get_ports {FMC_LA03_N}] # G10 <-> J2_16 (PL_B13_L22_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA03_N}]
set_property PACKAGE_PIN AA20 [get_ports {FMC_LA04_P}] # H10 <-> J2_6 (PL_B13_L20_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA04_P}]
set_property PACKAGE_PIN AB20 [get_ports {FMC_LA04_N}] # H11 <-> J2_8 (PL_B13_L20_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA04_N}]
set_property PACKAGE_PIN AE17 [get_ports {FMC_LA05_P}] # D11 <-> J2_39 (PL_B12_L18_P Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA05_P}]
set_property PACKAGE_PIN AF17 [get_ports {FMC_LA05_N}] # D12 <-> J2_41 (PL_B12_L18_N Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA05_N}]
set_property PACKAGE_PIN AE16 [get_ports {FMC_LA06_P}] # C10 <-> J2_43 (PL_B12_L17_P Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA06_P}]
set_property PACKAGE_PIN AE15 [get_ports {FMC_LA06_N}] # C11 <-> J2_45 (PL_B12_L17_N Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA06_N}]
set_property PACKAGE_PIN AB17 [get_ports {FMC_LA07_P}] # H13 <-> J2_24 (PL_B12_L20_P Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA07_P}]
set_property PACKAGE_PIN AB16 [get_ports {FMC_LA07_N}] # H14 <-> J2_26 (PL_B12_L20_N Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA07_N}]
set_property PACKAGE_PIN Y17 [get_ports {FMC_LA08_P}] # G12 <-> J2_20 (PL_B12_L19_P Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA08_P}]
set_property PACKAGE_PIN AA17 [get_ports {FMC_LA08_N}] # G13 <-> J2_22 (PL_B12_L19_N Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA08_N}]
set_property PACKAGE_PIN AF19 [get_ports {FMC_LA09_P}] # D14 <-> J2_29 (PL_B13_L15_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA09_P}]
set_property PACKAGE_PIN AF20 [get_ports {FMC_LA09_N}] # D15 <-> J2_31 (PL_B13_L15_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA09_N}]
set_property PACKAGE_PIN AE18 [get_ports {FMC_LA10_P}] # C14 <-> J2_33 (PL_B13_L18_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA10_P}]
set_property PACKAGE_PIN AF18 [get_ports {FMC_LA10_N}] # C15 <-> J2_35 (PL_B13_L18_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA10_N}]
set_property PACKAGE_PIN AE22 [get_ports {FMC_LA11_P}] # H16 <-> J2_19 (PL_B13_L07_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA11_P}]
set_property PACKAGE_PIN AF22 [get_ports {FMC_LA11_N}] # H17 <-> J2_21 (PL_B13_L07_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA11_N}]
set_property PACKAGE_PIN AB15 [get_ports {FMC_LA12_P}] # G15 <-> J2_30 (PL_B12_L14_P Bank 12 SRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA12_P}]
set_property PACKAGE_PIN AB14 [get_ports {FMC_LA12_N}] # G16 <-> J2_32 (PL_B12_L14_N Bank 12 SRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA12_N}]
set_property PACKAGE_PIN AE23 [get_ports {FMC_LA13_P}] # D17 <-> J2_13 (PL_B13_L08_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA13_P}]
set_property PACKAGE_PIN AF23 [get_ports {FMC_LA13_N}] # D18 <-> J2_15 (PL_B13_L08_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA13_N}]
set_property PACKAGE_PIN AE20 [get_ports {FMC_LA14_P}] # C18 <-> J2_23 (PL_B13_L16_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA14_P}]
set_property PACKAGE_PIN AE21 [get_ports {FMC_LA14_N}] # C19 <-> J2_25 (PL_B13_L16_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA14_N}]
set_property PACKAGE_PIN Y12 [get_ports {FMC_LA15_P}] # H19 <-> J2_34 (PL_B12_L01_P Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA15_P}]
set_property PACKAGE_PIN Y11 [get_ports {FMC_LA15_N}] # H20 <-> J2_36 (PL_B12_L01_N Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA15_N}]
set_property PACKAGE_PIN AB12 [get_ports {FMC_LA16_P}] # G18 <-> J2_40 (PL_B12_L02_P Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA16_P}]
set_property PACKAGE_PIN AC11 [get_ports {FMC_LA16_N}] # G19 <-> J2_42 (PL_B12_L02_N Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA16_N}]
set_property PACKAGE_PIN AD20 [get_ports {FMC_LA17_CC_P}] # D20 <-> J2_44 (PL_B13_L13_P Bank 13 MRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA17_CC_P}]
set_property PACKAGE_PIN AD21 [get_ports {FMC_LA17_CC_N}] # D21 <-> J2_46 (PL_B13_L13_N Bank 13 MRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA17_CC_N}]
set_property PACKAGE_PIN AC23 [get_ports {FMC_LA18_CC_P}] # C22 <-> J1_79 (PL_B13_L12_P Bank 13 MRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA18_CC_P}]
set_property PACKAGE_PIN AC24 [get_ports {FMC_LA18_CC_N}] # C23 <-> J1_81 (PL_B13_L12_N Bank 13 MRCC)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA18_CC_N}]
set_property PACKAGE_PIN W13 [get_ports {FMC_LA19_P}] # H22 <-> J1_93 (PL_B12_L05_P Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA19_P}]
set_property PACKAGE_PIN Y13 [get_ports {FMC_LA19_N}] # H23 <-> J1_95 (PL_B12_L05_N Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA19_N}]
set_property PACKAGE_PIN Y16 [get_ports {FMC_LA20_P}] # G21 <-> J1_94 (PL_B12_L23_P Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA20_P}]
set_property PACKAGE_PIN Y15 [get_ports {FMC_LA20_N}] # G22 <-> J1_96 (PL_B12_L23_N Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA20_N}]
set_property PACKAGE_PIN AA15 [get_ports {FMC_LA21_P}] # H25 <-> J1_85 (PL_B12_L22_P Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA21_P}]
set_property PACKAGE_PIN AA14 [get_ports {FMC_LA21_N}] # H26 <-> J1_87 (PL_B12_L22_N Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA21_N}]
set_property PACKAGE_PIN AA13 [get_ports {FMC_LA22_P}] # G24 <-> J1_89 (PL_B12_L06_P Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA22_P}]
set_property PACKAGE_PIN AA12 [get_ports {FMC_LA22_N}] # G25 <-> J1_91 (PL_B12_L06_N Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA22_N}]
set_property PACKAGE_PIN W16 [get_ports {FMC_LA23_P}] # D23 <-> J1_90 (PL_B12_L24_P Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA23_P}]
set_property PACKAGE_PIN W15 [get_ports {FMC_LA23_N}] # D24 <-> J1_92 (PL_B12_L24_N Bank 12 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA23_N}]
set_property PACKAGE_PIN AB21 [get_ports {FMC_LA24_P}] # H28 <-> J1_74 (PL_B13_L09_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA24_P}]
set_property PACKAGE_PIN AB22 [get_ports {FMC_LA24_N}] # H29 <-> J1_76 (PL_B13_L09_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA24_N}]
set_property PACKAGE_PIN AA24 [get_ports {FMC_LA25_P}] # G27 <-> J1_75 (PL_B13_L06_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA25_P}]
set_property PACKAGE_PIN AB24 [get_ports {FMC_LA25_N}] # G28 <-> J1_77 (PL_B13_L06_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA25_N}]
set_property PACKAGE_PIN W18 [get_ports {FMC_LA26_P}] # D26 <-> J1_80 (PL_B13_L23_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA26_P}]
set_property PACKAGE_PIN W19 [get_ports {FMC_LA26_N}] # D27 <-> J1_82 (PL_B13_L23_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA26_N}]
set_property PACKAGE_PIN Y18 [get_ports {FMC_LA27_P}] # C26 <-> J1_84 (PL_B13_L24_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA27_P}]
set_property PACKAGE_PIN AA18 [get_ports {FMC_LA27_N}] # C27 <-> J1_86 (PL_B13_L24_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA27_N}]
set_property PACKAGE_PIN AB26 [get_ports {FMC_LA28_P}] # H31 <-> J1_69 (PL_B13_L02_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA28_P}]
set_property PACKAGE_PIN AC26 [get_ports {FMC_LA28_N}] # H32 <-> J1_71 (PL_B13_L02_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA28_N}]
set_property PACKAGE_PIN AE25 [get_ports {FMC_LA29_P}] # G30 <-> J1_70 (PL_B13_L03_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA29_P}]
set_property PACKAGE_PIN AE26 [get_ports {FMC_LA29_N}] # G31 <-> J1_72 (PL_B13_L03_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA29_N}]
set_property PACKAGE_PIN AA25 [get_ports {FMC_LA30_P}] # H34 <-> J1_65 (PL_B13_L01_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA30_P}]
set_property PACKAGE_PIN AB25 [get_ports {FMC_LA30_N}] # H35 <-> J1_67 (PL_B13_L01_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA30_N}]
set_property PACKAGE_PIN AD25 [get_ports {FMC_LA31_P}] # G33 <-> J1_66 (PL_B13_L04_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA31_P}]
set_property PACKAGE_PIN AD26 [get_ports {FMC_LA31_N}] # G34 <-> J1_68 (PL_B13_L04_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA31_N}]
set_property PACKAGE_PIN W20 [get_ports {FMC_LA32_P}] # H37 <-> J1_55 (PL_B13_L19_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA32_P}]
set_property PACKAGE_PIN Y20 [get_ports {FMC_LA32_N}] # H38 <-> J1_57 (PL_B13_L19_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA32_N}]
set_property PACKAGE_PIN AA22 [get_ports {FMC_LA33_P}] # G36 <-> J1_59 (PL_B13_L10_P Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA33_P}]
set_property PACKAGE_PIN AA23 [get_ports {FMC_LA33_N}] # G37 <-> J1_61 (PL_B13_L10_N Bank 13 )
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_LA33_N}]
set_property PACKAGE_PIN AC18 [get_ports {FMC_SCL}] # C30 <-> J2_50 (PL_B13_L21_P Bank 13 GPIO)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_SCL}]
set_property PACKAGE_PIN AC19 [get_ports {FMC_SDA}] # C31 <-> J2_52 (PL_B13_L21_N Bank 13 GPIO)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_SDA}]
set_property PACKAGE_PIN AF15 [get_ports {FMC_PRSNT_M2C_L}] # H2 <-> J2_49 (PL_B12_L16_P Bank 12 GPIO)
set_property IOSTANDARD LVCMOS33 [get_ports {FMC_PRSNT_M2C_L}]
