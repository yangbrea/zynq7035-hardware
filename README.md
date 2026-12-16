# Zynq-7035 硬件平台（核心板 + 全功能底板）

本仓库包含基于 AMD Zynq-7000 **XC7Z035-2FFG676I** 的核心板（SoM）及配套全功能底板（Carrier）的 KiCad 10 硬件工程。

## 仓库目录

| 目录 | 工程 | 简介 | 状态 |
|---|---|---|---|
| [som/](som/) | [XC7Z035.kicad_pro](som/XC7Z035.kicad_pro) | 八层 Zynq-7035 核心板（PS/PL 双组 DDR3L、eMMC、QSPI Flash、440-pin Hirose FX8 BTB） | 已打板验证 |
| [carrier/](carrier/) | [XC7Z035_Carrier.kicad_pro](carrier/XC7Z035_Carrier.kicad_pro) | 四层全功能底板（FMC-LPC、PCIe x4、双 SFP+、HDMI、千兆网、USB 2.0 OTG、SD 3.0、板载 JTAG/UART） | 已打板，主要外设已验证 |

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

以下实板验证基于封装与引脚兼容的 `XC7Z045-2FFG676I` 核心板搭配本底板首版实板完成：

| 测试项 | 状态 | 实测结果 |
|---|---|---|
| 板载调试（`FT232HL` / `CP2102N`） | 通过 | USB-JTAG（OpenOCD / Vivado XSDB）与 USB-UART（115200 8N1）正常，可完成 PL 加载与 PetaLinux 控制台交互 |
| 基础 IO 与板载 I2C | 通过 | 4 颗 PL LED（`D1`–`D4`）与 4 颗 PL 按键（`KEY1`–`KEY4`）正常；PS I2C0 成功识别 `ADV7511`（`0x39`）、`EMC2301`（`0x2F`）、`TCA9543A`（`0x70`）、`AT24C64D`（`0x54`） |
| HDMI 输出（`ADV7511KSTZ`） | 通过 | EDID 读取与 I2C 配置正常；PetaLinux 下经 PL DMA 稳定输出 **1080p60**（无欠载、无总线错误），完成 1080p30 视频播放及 LVGL 交互界面演示 |
| USB 2.0 OTG（`USB3320C`） | 通过 | ULPI 识别正常（`0x0424:0x0007`）；Device 高速模式 CDC ACM 双向各 16 MiB 校验 0 错误（合计约 60.5 Mbps）；Host 高速模式正常枚举多级 Hub、读卡器及 USB 电容触控屏（`1a86:e5e3`） |
| MicroSD（`NXS0506GUX`） | 通过 | 4-bit SD 模式识别 14.5 GiB SDHC 卡，跨扇区读取校验通过，Linux 下可正常挂载读取镜像文件 |
| 千兆以太网（`RTL8211E-VL-CG`） | 部分通过 | PHY 识别（`0x001cc915`）及 `rgmii-id` 100M/1000M 内部回环 64/64 零误码；直连协商 **1000 Mbps 全双工**，Ping 0 丢包（平均 RTT 约 0.3–0.4 ms），`iperf3` 单向实测约 800 Mbps（板端收）/ 681 Mbps（板端发），高负载双向并发存在部分重传与 RX 错误待进一步优化 |
| GTX 参考时钟（`Y5` / `U15`） | 通过 | 以 200 MHz 基准计频：Bank 111 SFP/SMA 时钟 `Y5`（156.25 MHz）实测 **156.25128 MHz**（+8.19 ppm）；Bank 112 PCIe 时钟 `U15` `CLK0`（100 MHz）实测 **99.99856 MHz**（−14.40 ppm） |
| GTX SMA 外部回环（`J15`–`J18`） | 通过 | 两根 50 Ω 同轴线回环 Bank 111 通道 3，**3.125 Gb/s**（CPLL、PRBS15、关闭内部回环）稳定锁定，6383 万字窗口 0 错误、0 失锁 |
| 双路 SFP+ 互连（`J5` / `J6`） | 通过（DAC） | 经 `TCA9543A` 正常读取两端 0.5 m 无源 DAC（`SFP-10G-CU0.5M`）`A0h` EEPROM；双向对传在 **1.25 Gb/s**（PRBS15）和 **10.3125 Gb/s**（QPLL、PRBS31）均通过，10.3125 Gb/s 连续 3×10 s 双方向累计约 **6.20×10¹¹ bit** 0 错误字、0 失锁 |
| HR Bank / FMC-LPC 引脚复测 | 通过 | 对经 `J1`/`J2` 引出的 HR Bank 12/13 共 96 路 IO（覆盖 FMC-LPC `LA` 信号）完成 570 次逐脚驱动与 4560 对引脚邻线检查，复测 0 异常、0 耦合 |

- **已知硬件说明**：当前底板 `J5`、`J6` 的 18/19 脚（`TX_N`/`TX_P`）与标准 SFP+ 模块定义极性相反，FPGA 侧启用 GTX `TXPOLARITY`（或数据取反）即可补偿。
- **待测项**：PCIe x4 协议链路（当前仅测 FPGA 侧 100 MHz 参考时钟）、FMC-LPC 外接子卡与 `VADJ` 带载切换、SFP+ 有源光模块（光电转换与 `TX_DIS` 禁发）、以及 `EMC2301` 风扇 PWM 调速/测速（当前仅完成 I2C 识别）。

### 打开底板工程

- [底板说明](carrier/README.md) · [底板工程](carrier/XC7Z035_Carrier.kicad_pro) · [原理图](carrier/XC7Z035_Carrier.kicad_sch) · [PCB](carrier/XC7Z035_Carrier.kicad_pcb) · [设计规则](carrier/XC7Z035_Carrier.kicad_dru)
- 约束与文档：[HDMI Bank35 XDC](carrier/docs/adv7511_bank35_pins.xdc) · [FMC-LPC XDC](carrier/docs/fmc_lpc_pins.xdc) · [BTB 走线延迟表](carrier/docs/som_btb_io_delays.csv) · [专项采购清单](carrier/docs/底板采购清单_20261207.md)

---

## 许可

原创硬件设计、项目自建库和配套设计文档采用 [CERN-OHL-W-2.0](LICENSE)。第三方库许可、可选 3D 模型与厂商资料来源见 [THIRD_PARTY.md](THIRD_PARTY.md)。
