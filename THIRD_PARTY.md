# 第三方材料

本仓库原创硬件设计采用 [CERN-OHL-W-2.0](LICENSE)。以下列出核心板（`som/`）和全功能底板（`carrier/`）中使用的第三方库、派生封装及可选厂商 3D 模型来源。

## 一、核心板（`som/`）

### KiCad 派生封装

Hirose FX8、Micron DDR3L、Samsung eMMC 以及 Zynq 工程封装沿用或改编自 KiCad 官方封装数据，归功于 KiCad Library Team 和社区贡献者。项目封装保留当前器件焊盘与布线所需几何，采用 **CC-BY-SA-4.0，附 KiCad 设计例外**。[KiCad 官方封装库](https://gitlab.com/kicad/libraries/kicad-footprints) · [库许可与设计例外](licenses/KiCad-library.md)

### Zynq-7035 符号

`Zynq7035:xc7z035fbg676` 源自 Dave Vandenbout（devbisme）的 `xilinx7.lib`，采用 **Unlicense**。历史符号 ID 保留，工程库默认封装指向 `ZynqDDR:Xilinx_FFG676_DDR`。当前符号的 676 个球号与引脚名按 AMD FFG676 表核对。[上游符号库](https://github.com/devbisme/KiCad-Schematic-Symbol-Libraries) · [Unlicense](som/libraries/Zynq7035/UNLICENSE) · [AMD 封装引脚表](https://www.amd.com/en/developer/resources/adaptive-socs-and-fpgas/package-pinout-files/zynq-7000-package-device-pinout-files.html)

### 西安电子科技大学校徽（核心板）

核心板 PCB 中的 30 mm 校徽和对应的 KiCad 封装（`som/libraries/Logo.pretty/xidian_university_30mm.kicad_mod`）依照已确认的授权随核心板工程发布。校徽权利归西安电子科技大学所有，适用范围以校方授权为准。[西安电子科技大学视觉识别系统通知](https://news.xidian.edu.cn/info/1016/4376.htm)

### 核心板器件资料与可选 3D 模型

TPS62826 和 SN74AHCT1G14 工程库使用数据手册引脚表、封装尺寸和本板焊接尺寸重建。TPS3106 工程库使用数据手册引脚表及现有 DBV6 焊盘尺寸。工程保留原有引脚、焊盘编号和板上铜与钢网几何。[TPS62826](https://www.ti.com/lit/ds/symlink/tps62826.pdf) · [SN74AHCT1G14](https://www.ti.com/lit/ds/symlink/sn74ahct1g14.pdf) · [TPS3106](https://www.ti.com/lit/ds/symlink/tps3106.pdf)

TLV3011 和 TPS548A28 的 KiCad 库源于 TI 器件页面提供的 Ultra Librarian CAD 数据。[TLV3011](https://www.ti.com/product/TLV3011) · [TPS548A28](https://www.ti.com/product/TPS548A28)

3D 装配需要厂商模型时，可从相应产品页面下载并在本地挂接。参考设计和数据手册可从下列来源获取：

- Hirose FX8 堆叠连接器：[FX8-100P-SV(71)](https://www.hirose.com/en/product/p/CL0578-0005-7-71) · [FX8-120P-SV(71)](https://www.hirose.com/en/product/p/CL0578-0006-0-71)
- AMD Zynq-7000 参考设计和 PCB 资料：[UG933](https://docs.amd.com/v/u/en-US/ug933-Zynq-7000-PCB) · [ZC706](https://www.amd.com/en/products/adaptive-socs-and-fpgas/evaluation-boards/ek-z7-zc706-g.html)
- Micron MT41K256M16TW DDR3L：[4Gb DDR3L 数据手册](https://mm.digikey.com/Volume0/opasdata/d220001/medias/docus/6128/MT41K1G4_MT41K512M8_MT41K256M16_RevR_Sep2018.pdf)
- Winbond W25Q128JV QSPI Flash：[产品资料](https://www.winbond.com/hq/product/code-storage-flash-memory/serial-nor-flash/?__locale=en&partNo=W25Q128JV)

---

## 二、全功能底板（`carrier/`）

### 工程专用符号与封装库

- `carrier/libraries/XC7Z035_SOM` 与 `carrier/libraries/UMAX_PCIe`：根据 Hirose FX8 / UMAX PCIe 连接器规格书及核心板机械尺寸制作。
- `carrier/libraries/TPS3106`：沿用核心板同款 DBV6 封装几何。
- `carrier/libraries/KEY`、`rtl8156e`、`SN74LVC1G04DBVR`、`tps2553` 与 `Carrier_Imported` 中部分器件库：源自对应芯片/连接器厂商页面提供的 Ultra Librarian 或立创 EDA / SnapMagic CAD 数据，并按本板设计需要整理为 KiCad 工程库。
- `carrier/libraries/SD_PUSH`：源自立创商城首韩 TF-PUSH 卡座器件资料（`C393941`），封装指向 `Carrier_Imported:TF-SMD_TF-PUSH`。

### 可选厂商 3D 模型

为避免仓库体积膨胀及第三方 CAD 模型再分发许可问题，仓库未提交 `carrier/libraries/Carrier_Imported/3dmodels/` 中的厂商 STEP/STP 文件。如需完整 3D 视图，可从对应厂商或立创商城下载模型并放入上述目录，主要器件来源包括：

- Hirose FX8 母座：`FX8-100S-SV` / `FX8-120S-SV`（[Hirose](https://www.hirose.com/)）
- Samtec FMC-LPC 母座：`ASP-134603-04`（[Samtec](https://www.samtec.com/products/asp-134603-04)）
- UMAX PCIe x4 连接器：`91613-110141D`
- TI 电源与接口芯片：`TPS56837H`、`TPS62826`、`TPS259474`、`TPD2E001`、`TPS2553`、`SN74LVC1G04`（[TI](https://www.ti.com/)）
- Analog Devices：`ADV7511KSTZ`（[ADI](https://www.analog.com/en/products/adv7511.html)）
- Microchip / FTDI / Realtek / NXP / TE / HanRun / G-Switch / ShouHan 等外设器件对应产品页。
