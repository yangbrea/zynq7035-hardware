# Zynq-7035 核心板

基于 AMD Zynq-7000 **XC7Z035-2FFG676I** 的八层核心板，PS 和 PL 各连接两颗 DDR3L，板上包含 eMMC、QSPI Flash 和四个 Hirose FX8 板对板连接器。
一共扇出了两个HR bank和一个1.8V的HP bank(未引出对应bank下的非lvds单端io),完整的PS MIO,以及两个bank的gtx收发器(8 lane),复位和jtag调试引脚.
核心电源采用TPS548A28RWWR,提供最高15A的持续输出,使用差分远端采样,从核心供电区域通过开尔文连接接回反馈节点,保证核心供电上的压降低于文档要求最低值,gtx的1.8V供电采用TPS7A90产生,其余电源轨均使用tps62826产生,提供每个轨道最高3A的输出能力,DDR的VREF和VTT通过tps52100提供
板卡通过电源芯片的PGOOD和EN来满足官方手册的上电时序,并通过一颗TPS3106,在DDR的VTT到达后拉高PS_POR_B,下电使用一个通过PMEG6010ELRX肖特基二极管和22uF电容从5V单独供电的TLV3011开漏比较器,在5V电源关断,电压降低到4.2V时拉低PS_POR_B,并维持到主要电源轨道压降达到一定值,严格满足掉电时序
## 打开工程

用 **KiCad 10.0.8** 打开 [XC7Z035.kicad_pro](XC7Z035.kicad_pro)。标准符号和封装使用 KiCad 10 官方库，工程专用库通过相对路径自动加载。可在 3D 查看器中使用 KiCad 标准模型和板内嵌入的模型。部分器件引用本地厂商模型，下载入口见[第三方材料](THIRD_PARTY.md)。

- [层叠、DDR 调长和底板接口](docs/README.md)
- [当前原理图](XC7Z035.kicad_sch) · [当前 PCB](XC7Z035.kicad_pcb) · [设计规则](XC7Z035.kicad_dru)
<img width="4266" height="2399" alt="截图 2026-12-10 12-18-37" src="https://github.com/user-attachments/assets/6685af69-6ed9-4bef-a337-9825643045ea" />
<img width="4266" height="2399" alt="截图 2026-11-20 22-39-59" src="https://github.com/user-attachments/assets/ba650461-65f9-43f1-8219-fcb660d0b635" />
<img width="4266" height="2399" alt="截图 2026-11-20 22-19-51" src="https://github.com/user-attachments/assets/dad4e2da-71d9-4585-9bcb-1acb2d6b3702" />


## 制板相关
首次打样使用华秋1080层叠,表面工艺为沉金,过孔采用了盘中孔工艺,使用了+-10%的阻抗管控服务,孔径最小为0.2mm,需要支付小孔费,并且为了加大电源层的供电能力和缩小阻抗线线宽,内层铜厚选择了1oz,新用户在华秋有600元的八层板优惠券,合计打样消费928元

## 测试

工程已在华秋打板验证,测试PLDDR在1866mt/s下,PSDDR在1333mt/s下无误码,eMMC和QSPI均成功识别,能正常固化代码,最新 Gerber 和 Excellon 钻孔文件可从 [Releases](https://github.com/yangbrea/zynq7035-som/releases) 下载。
<img width="2048" height="1536" alt="qq_pic_merged_1796876485452" src="https://github.com/user-attachments/assets/cb3fa54d-9831-424c-a77a-6df7c43c22ef" />


## 许可

原创硬件设计、项目自建库和配套设计文档采用 [CERN-OHL-W-2.0](LICENSE)。第三方库许可厂商资料来源见 [THIRD_PARTY.md](THIRD_PARTY.md)。
