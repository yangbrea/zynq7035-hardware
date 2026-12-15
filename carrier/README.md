# XC7Z035 全功能底板（XC7Z035_Carrier）

配套 [Zynq-7035 核心板](../som/) 的四层全功能底板，通过四颗 Hirose FX8 板对板连接器（`J1`/`J4` 100-pin，`J2`/`J3` 120-pin）对接核心板。

## 打开工程

用 **KiCad 10.0.8** 打开 [XC7Z035_Carrier.kicad_pro](XC7Z035_Carrier.kicad_pro)。所有工程专用符号与封装库均位于本目录 `libraries/` 下，通过 `${KIPRJMOD}` 相对路径自动加载。

- 顶层原理图：[XC7Z035_Carrier.kicad_sch](XC7Z035_Carrier.kicad_sch)
- 子页：[POWER](POWER.kicad_sch) · [FMC-LPC](FMC-LPC.kicad_sch) · [PCI-e](PCI-e.kicad_sch) · [SFP](SFP.kicad_sch) · [HDMI](HDMI.kicad_sch) · [ETH](ETH.kicad_sch) · [USB](USB.kicad_sch) · [SD](SD.kicad_sch) · [DEBUG](DEBUG.kicad_sch) · [FAN](FAN.kicad_sch)
- PCB 与规则：[XC7Z035_Carrier.kicad_pcb](XC7Z035_Carrier.kicad_pcb) · [XC7Z035_Carrier.kicad_dru](XC7Z035_Carrier.kicad_dru)

## 层叠与设计状态

- **层叠结构**：四层板（`L1_SIG1` / `L2_GND1` / `L3_GND2` / `L4_SIG2`）。
- **设计状态**：当前处于原理图与 PCB 设计阶段，**尚未投板验证**。
- **3D 模型**：为控制仓库体积并遵循第三方许可，仓库不包含厂商 STEP 模型；若需完整 3D 装配显示，请按 [第三方材料](../THIRD_PARTY.md) 下载对应模型放入 `libraries/Carrier_Imported/3dmodels/`。

## 配套文档与约束

- [HDMI Bank35 引脚规划](docs/adv7511_bank35_plan.csv) · [XDC 约束](docs/adv7511_bank35_pins.xdc)
- [FMC-LPC 引脚规划](docs/fmc_lpc_pin_plan.csv) · [XDC 约束](docs/fmc_lpc_pins.xdc)
- [核心板 BTB 走线延迟表 (CSV)](docs/som_btb_io_delays.csv) · [(JSON)](docs/som_btb_io_delays.json)
- [非通用阻容专项采购清单 (Markdown)](docs/底板采购清单_20261207.md) · [(CSV)](docs/底板采购清单_20261207.csv)
