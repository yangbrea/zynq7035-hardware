# Zynq-7035 核心板

基于 AMD Zynq-7000 **XC7Z035-2FFG676I** 的八层核心板，PS 和 PL 各连接两颗 DDR3L，板上包含 eMMC、QSPI Flash 和四个 Hirose FX8 板对板连接器。

## 打开工程

用 **KiCad 10.0.8** 打开 [XC7Z035.kicad_pro](XC7Z035.kicad_pro)。标准符号和封装使用 KiCad 10 官方库，工程专用库通过相对路径自动加载。可在 3D 查看器中使用 KiCad 标准模型，厂商模型的下载入口见[第三方材料](THIRD_PARTY.md)。

- [层叠、DDR 调长和底板接口](docs/README.md)
- [当前原理图](XC7Z035.kicad_sch) · [当前 PCB](XC7Z035.kicad_pcb) · [设计规则](XC7Z035.kicad_dru)

## 设计状态

此版本为布线开发快照。DDR Net-Tie 分段规则、板叠和底板接口以库内设计文件为准。发布时核对了 497 个元件、857 个网络及 PCB 的铜线、过孔、焊盘和钢网。当前仍有原工程的 ERC 和 DRC 项，包括电源引脚未驱动、差分间距及原理图与 PCB 一致性提示。制造前需完成规则检查和实板验证。

## 许可

原创硬件设计、项目自建库和配套设计文档采用 [CERN-OHL-W-2.0](LICENSE)。西安电子科技大学校徽经确认获准随本工程发布，校徽权利归学校所有。第三方库许可、校徽使用范围和厂商资料来源见 [THIRD_PARTY.md](THIRD_PARTY.md)。
