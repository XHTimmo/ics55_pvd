# ICS55 PVD · 八档电压监测器 · 0.1.0

面向 CH32V103 的八档可编程电压监测器。模拟宏集成 PMOS 输入比较器、局部正反馈、参考电阻梯、上升和下降抽头选择。数字控制器提供档位切换、状态同步、双边沿中断和异步唤醒请求。可供 SoC 集成评估。

**使用独立的 3.0–3.6 V 模拟电源、稳定的 1.2 V 参考和片外 30 kΩ / 10 kΩ 分压。** `vsense` 只能接分压后的电压。禁止把高压监测节点直接接到 OD33 输入。当前方案依赖分压电阻与常供电域，未验证 5.5 V 片内直连或自供电欠压检测。复位和参考源未建立期间仍需独立 POR 保护。

[SPICE](views/ics55_pvd.sp) · [Xschem 原理图](views/xschem/ics55_pvd.sch) · [符号](views/xschem/ics55_pvd.sym) · [综合黑盒](rtl/ics55_pvd.v) · [控制器](rtl/ics55_pvd_ctrl.sv) · [毫伏模型](rtl/ics55_pvd_mv.sv)

## 端口与时序

```spice
.include views/ics55_pvd.sp
Rhigh monitored divided 30k
Rlow divided 0 10k
* Example PLS=3. s3 is tied high, other selects low.
Xpvd avdd 0 buffered_ref divided enable good 0 0 0 avdd 0 0 0 0 ics55_pvd
Cload good 0 100f
```

- `vdd g ref vsense en out s0 … s7` 为物理端序。`ref` 接 [VREF](https://github.com/XHTimmo/ics55_ecos_vref) 输出，`vsense` 接分压点。`en` 高有效，选择端为高有效独热码。所有信号在 3.3 V 域，需在宏外加隔离、电平转换和掉电保护。参考梯持续加载参考源，外部分压消耗约 `Vmon/40 kΩ`，未计入本宏电流。
- 使能后电压上升越过上门限时 `out=1`，下降到下门限时 `out=0`。禁用也输出低。控制器的 `undervoltage` 为有效期内同步后的低压指示。毫伏模型输入为**分压前**的电压，使用理想门限。
- 数字控制器默认 10 MHz。`enable`、`reference_ready`、`pls`、中断使能与清除使用同步配置。先禁用模拟核，等待 20 周期，清除旧选择，再等 20 周期，设定新选择，等 20 周期后使能，再等 150 周期才置 `valid`。重新选档时屏蔽初始状态变化。选档时短暂全零仅用于禁用期。
- `good_async` 来自模拟 `out`。`irq_rise_en` 对应电压恢复，`irq_fall_en` 对应欠压。`pending` 保持到 `clear_irq`，新事件优先。`wake_request` 提供无时钟的组合唤醒请求，欠压允许时保持低压请求，恢复允许时在同步历史更新前请求唤醒。停钟前应等 `valid` 并保持配置和常供电。短脉冲可能漏采，整片需接常开唤醒锁存与 CDC 验证。没有实现特定 MCU 的总线寄存器映射。

## 门限与数据

参考 [CH32V103DS0 V1.0 表 3-4](https://www.wch.cn/downloads/CH32V103DS0_PDF.html) 的常温典型值。表内单位 V，以分压前监测端计。单宏仿真使用理想 1.2 V 参考和 1 mV/µs 双向斜坡。±60 mV 为本项目跨角筛选预算，不代表原厂规格。

| PLS | 目标上升 / 下降 | TT、3.3 V、27 °C 前仿上升 / 下降 |
|---|---|---|
| 000 | 2.65 / 2.50 | 2.6542 / 2.4950 |
| 001 | 2.87 / 2.70 | 2.8742 / 2.6951 |
| 010 | 3.07 / 2.89 | 3.0743 / 2.8851 |
| 011 | 3.27 / 3.08 | 3.2744 / 3.0752 |
| 100 | 3.46 / 3.27 | 3.4644 / 3.2653 |
| 101 | 3.76 / 3.55 | 3.7644 / 3.5454 |
| 110 | 4.07 / 3.84 | 4.0744 / 3.8356 |
| 111 | 4.43 / 4.18 | 4.4344 / 4.1757 |

每组要求输出恰好一次上升和一次下降，禁用时恢复低，稳定高电平时宏电源电流 <25 µA。输出接 100 fF。每个档位在对应下门限以下 120 mV 至上门限以上 120 mV 之间扫描。未覆盖全部输入电压和斜率组合。

| 测试 | 结果 |
|---|---|
| [PVT](reports/pvt.csv) | 5 个 MOS 角 × 3 档供电 × −40/27/125 °C × 8 档，共 360 组。最大绝对误差 9.28 mV，最高约 13.16 µA |
| [局部失配](reports/mc.csv) | 64 个 TT 种子，各测 8 档，共 512 组，最大绝对误差 13.48 mV |
| [五角后仿](reports/post.csv) | TT、3.3 V、27 °C，40 组，最大绝对误差 7.33 mV |
| [BGR + VREF + PVD](reports/chain.csv) | 3 个工作点 × 原理图及 5 个同角提取视图 × 8 档，共 144 组。上升误差 −8.25 至 +25.94 mV，下降误差 −18.68 至 +15.23 mV |
| [物理摘要](reports/physical.json) | 273 × 194 µm，无 PAD，75 个器件、54 个网络，块级 DRC、天线零标记，LVS 匹配，23 条 ERC 提示 |

联合仿真使用 TT/3.3 V/27 °C、SS/3.0 V/−40 °C、FF/3.6 V/125 °C。30 kΩ 上臂分别偏移 0、+0.1%、−0.1%，下臂固定。上游采用对应的 BGR 固定修调码，三个宏各自提取，未包含宏间走线。`tests/replay.py` 按实测交点与扫描速度重构 144 对边沿，回放到数字控制器。回放检查状态、两种中断和清除；独立 RTL 测试还检查停钟唤醒。

## 设计迭代与限制

[早期后仿](reports/history/no_feedback.csv) 在 SS、3.0 V、−40 °C 出现 3 次重复翻转，集中在 CBEST 的 5、6 档和 RCWORST 的 5 档。现版本启用局部正反馈，将上升和下降抽头分别向内预调 12 mV，并重新提取和验证。未对输出边沿做软件消抖来规避重复翻转。

仅把 `vdd` 视为电源时，社区 ERC 标记 23 个仅存在到地路径的网络，涉及外部 `ref` 驱动的电阻梯及选择网络。`make erc-review` 在单独副本中把 `ref` 也视为驱动源，诊断结果为零标记。保留默认检查的 23 条提示，待工艺方与顶层供电检查确认。

在干净目录重新生成 CMP 与 PVD，复用固定版本 BGR 和 VREF 的五角网表，144 组联测再次通过。两次 GDS 摘要一致，KPEX 提取和降阶的寄生元件数量存在差异。上升门限最大差异为 3.12 mV 以内，下降门限差异小于 0.04 mV。公开数据取首轮修订后的报告。

仿真采用社区 ngspice 44.2 适配模型，存在参数忽略和限幅告警。失配仅含本宏局部 MOS 和电阻。完整提取与 1 ps 降阶网表核对拓扑后用降阶视图做瞬态。未完成工艺签核、芯片级可靠性、输入 PAD 耐压或实硅验证。

## 复现

从 [A-IP](https://github.com/XHTimmo/A-IP) 递归克隆。用 Python 3.10+、GNU Make、Icarus Verilog、Yosys 和同级 CMP、AnalogLib 运行 `make test`。配置 `local.mk` 后，`make -j3 JOBS=8 verify` 重建单宏原理图、前仿、版图、提取、后仿和受限交付包。上游 BGR、VREF 分别执行 `make pex` 后，本目录执行 `make -j3 JOBS=8 chain` 重跑联合测试。`make test` 回放公开报告，`make chain` 的新结果保留在 `build/reports/`。工作区路径不要包含空格。

公开原创内容采用 [Apache-2.0](LICENSE)，详见 [NOTICE.md](NOTICE.md)。
