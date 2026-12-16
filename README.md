# Zynq-7035 硬件平台（核心板 + 全功能底板）

本仓库包含基于 AMD Zynq-7000 **XC7Z035-2FFG676I** 的核心板（SoM）及配套全功能底板（Carrier）的 KiCad 10 硬件工程。

## 仓库目录

| 目录 | 工程 | 简介 | 状态 |
|---|---|---|---|
| [som/](som/) | [XC7Z035.kicad_pro](som/XC7Z035.kicad_pro) | 八层 Zynq-7035 核心板（PS/PL 双组 DDR3L、eMMC、QSPI Flash、440-pin Hirose FX8 BTB） | 已打板验证 |
| [carrier/](carrier/) | [XC7Z035_Carrier.kicad_pro](carrier/XC7Z035_Carrier.kicad_pro) | 四层全功能底板（FMC-LPC、PCIe x4、双 SFP+、HDMI、千兆网、USB 2.0 OTG、SD 3.0、板载 JTAG/UART） | 设计阶段，尚未投板 |

两个工程均使用 **KiCad 10.0.8** 创建与维护。标准符号和封装使用 KiCad 10 官方库，工程专用库均通过 `${KIPRJMOD}` 相对路径自动加载。最新 Gerber 和钻孔归档见 [Releases](https://github.com/yangbrea/zynq7035-hardware/releases)。

---

## 一、核心板（`som/`）

基于 AMD Zynq-7000 **XC7Z035-2FFG676I** 的八层核心板，PS 和 PL 各连接两颗 DDR3L，板上包含 eMMC、QSPI Flash 和四个 Hirose FX8 板对板连接器。

- 一共扇出了两个 HR Bank 和一个 1.8 V 的 HP Bank（未引出对应 Bank 下的非 LVDS 单端 IO）、完整的 PS MIO，以及两个 Bank 的 GTX 收发器（8 lane）、复位和 JTAG 调试引脚。
- 核心电源采用 `TPS548A28RWWR`，提供最高 15 A 持续输出，使用差分远端采样，从核心供电区域通过开尔文连接接回反馈节点；GTX 1.8 V 供电采用 `TPS7A90`，其余电源轨使用 `TPS62826`（单轨最高 3 A），DDR 的 VREF 和 VTT 由 `TPS51200` 提供。
- 板卡通过电源芯片的 `PGOOD` 与 `EN` 级联满足官方上电时序，并由 `TPS3106` 在 DDR VTT 到达后拉高 `PS_POR_B`；掉电由经肖特基二极管和 22 µF 电容从 5 V 独立供电的 `TLV3011` 开漏比较器在 5 V 跌落至 4.2 V 时拉低 `PS_POR_B` 并维持至主要电源轨压降完成，满足掉电时序。

### 打开核心板工程

- [核心板工程](som/XC7Z035.kicad_pro) · [原理图](som/XC7Z035.kicad_sch) · [PCB](som/XC7Z035.kicad_pcb) · [设计规则](som/XC7Z035.kicad_dru)
- [层叠、DDR 调长和底板接口文档](som/docs/README.md)

<img width="4266" height="2399" alt="截图 2026-12-10 12-18-37" src="https://github.com/user-attachments/assets/6685af69-6ed9-4bef-a337-9825643045ea" />
<img width="4266" height="2399" alt="截图 2026-11-20 22-39-59" src="https://github.com/user-attachments/assets/ba650461-65f9-43f1-8219-fcb660d0b635" />
<img width="4266" height="2399" alt="截图 2026-11-20 22-19-51" src="https://github.com/user-attachments/assets/dad4e2da-71d9-4585-9bcb-1acb2d6b3702" />

### 核心板制板与测试

- **制板相关**：首次打样使用华秋 1080 八层层叠（沉金、盘中孔、±10% 阻抗管控、最小孔径 0.2 mm、内外层 1 oz 铜厚），叠加华秋新用户 600 元八层板优惠券后合计打样消费 928 元。
- **实测结果**：工程已在华秋打板验证，测试 PL DDR 在 1866 MT/s、PS DDR 在 1333 MT/s 下无误码，eMMC 和 QSPI Flash 均成功识别，可正常固化代码。

<img width="2048" height="1536" alt="qq_pic_merged_1796876485452" src="https://github.com/user-attachments/assets/cb3fa54d-9831-424c-a77a-6df7c43c22ef" />

---

## 二、全功能底板（`carrier/`）

配套 `XC7Z035` 核心板的四层全功能底板（工程名 `XC7Z035_Carrier`），通过 4 颗 Hirose FX8 母座（2×100P + 2×120P）与核心板对接，引出高速收发器与常用外设接口：

- **供电**：12 V 输入经 `TPS259474` eFuse 保护与 `TPS56837` 8 A 主 Buck 转 5 V，配合多路 `TPS62826` / `TPS7A2018` 生成 3.3 V、1.8 V 与 FMC `VADJ`。
- **高速与扩展**：FMC-LPC（Samtec `ASP-134603-04`）、PCIe x4 槽（配 `PI6C557-03B` 100 MHz HCSL 时钟发生器）、双路 SFP+ 光口（配 `TCA9543A` I2C 开关）、HDMI 输出（`ADV7511KSTZ`，Bank 35 1.8 V）。
- **PS 外设与调试**：千兆以太网（`RTL8211E-VL-CG` + `HR911130A`）、USB 2.0 OTG Type-C（`USB3320C` + `TUSB320` + `TPS2553`）、MicroSD 3.0（`NXS0506GUX` 电平转换）、板载 USB-JTAG（`FT232HL` + `93LC56BT`）、USB-UART（`CP2102N`）、I2C PWM 风扇控制（`EMC2301`）及板载 EEPROM（`AT24C64D`）。
<img width="1440" height="1080" alt="IMG_20261216_211455" src="https://github.com/user-attachments/assets/ec4511ff-e3af-40bc-8e98-d949b0c05ebf" />

### 已完成的测试


### 打开底板工程

- [底板说明](carrier/README.md) · [底板工程](carrier/XC7Z035_Carrier.kicad_pro) · [原理图](carrier/XC7Z035_Carrier.kicad_sch) · [PCB](carrier/XC7Z035_Carrier.kicad_pcb) · [设计规则](carrier/XC7Z035_Carrier.kicad_dru)
- 约束与文档：[HDMI Bank35 XDC](carrier/docs/adv7511_bank35_pins.xdc) · [FMC-LPC XDC](carrier/docs/fmc_lpc_pins.xdc) · [BTB 走线延迟表](carrier/docs/som_btb_io_delays.csv) · [专项采购清单](carrier/docs/底板采购清单_20261207.md)

---

## 许可

原创硬件设计、项目自建库和配套设计文档采用 [CERN-OHL-W-2.0](LICENSE)。第三方库许可、可选 3D 模型与厂商资料来源见 [THIRD_PARTY.md](THIRD_PARTY.md)。
