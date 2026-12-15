# UMAX 91613‑110141D

在测试底板原理图中搜索 `UMAX_PCIe:91613-110141D`，符号已指定同名封装。符号标出了 PCIe CEM ×4 插座的引脚功能。对于底板主机，`PET` 接底板发送端，`PER` 接底板接收端。

封装的 64 个信号和电源焊盘分布在 PCB 两面。`A1`～`A32` 在正面，`B1`～`B32` 在背面。另有两个 Ø1.016 mm 非金属化孔。

封装原点在推荐安装板边上。默认朝向下，PCB 内侧为局部正 Y，插卡侧为局部负 Y。`Dwgs.User` 标出了板边和防呆缺口，按该轮廓绘制正式的 `Edge.Cuts`。缺口宽约 1.905 mm，深约 6.096 mm，两个内角的铣刀圆角需与插座防呆结构配合。装配前还需要按原厂机械图或样件确认底板厚度和公差。

焊盘、定位孔和板边参考线来源于 **嘉立创EDA/EasyEDA官方库** 的 C1509727，相关权利归嘉立创EDA/EasyEDA 所有。 [嘉立创EDA](https://lceda.cn/) · [EasyEDA](https://easyeda.com/) · [器件资料](https://www.lcsc.com/zh-CN/product-detail/C1509727.html)

信号名称和方向依据 PCI Express Card Electromechanical Specification Rev 4.0 v0.9 的 Table 37。 [PCIe CEM 引脚表](https://whycan.com/files/members/1761/PCIe_CEM_SPEC_R4_V9_12072018_NCB.pdf#page=86)
