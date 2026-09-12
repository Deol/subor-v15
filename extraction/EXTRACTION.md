# 小霸王 V15.0 学习卡 — 静态榨取报告 (Route B)

对象：`roms/v15_original.nes`，MD5 `a4cc7650ffdd66250468b5de517340ad`，512KB PRG / CHR-RAM / battery。
工具：自研 6502 反汇编 (`tools/subor.py`) + MesenCE `--testRunner` 无头总线读 (`tools/livemap*.lua`, `bankmap.lua`)。

## 0. 这张卡是什么

一张卡 = 一个「仿 Windows 98 的学习系统」+ 内嵌多个自足程序（含《校园大富翁》）。开机动画约 4s 自动进**桌面**（已实拍确认，见 `screens/`）。**没有独立《校园大富翁》ROM**，游戏内置在卡里。

## 1. 架构（已确证）

| 组件 | 位置 | 证据 |
|---|---|---|
| PRG 窗口 | 2×16K：`$8000-$BFFF`(可切) + `$C000-$FFFF`(尾块) | 活体窗口快照反查 bank |
| bank 寄存器 | 写 `$8000` 切页；影子变量 `$0167` | blitter `$FC72` 内 `STA $8000` |
| 远调蹦床 | RAM `$0600/$064E/$065F/$0677/$067A` | 活体 dump RAM 反汇编 |
| NMI | RAM `$0600`：切到 kernel bank → `JSR $C12C` → 切回 | RAM dump |
| 分发器 | `$C0F6/$C129` 表驱动 `JMP ($00C8)` 蹦床（64 功能号，表在 `$8013/$8053`） | bank27 反汇编 |
| 字模 blitter | `$FC72`：`LDA ($CA),Y / STA $0370,X`，8B/行，源指针步长 15 | bank27 反汇编 |
| 对象池 | `$0400` 起 64 槽×3B（图标/窗口），`$82CE` 遍历 00/07/38/3F 判空 | bank27 反汇编 |
| 输入 | 手柄 `$4016`(1P)+`$4017`；Subor 鼠标=**绝对坐标协议**(每帧包)；Subor 键盘=扩展口矩阵 | SuborMouse.h/SuborKeyboard.h + 总线 trace |

**桌面=纯鼠标驱动**（键盘在桌面无响应）；开机动画是 attract loop，但会自终止进桌面。

## 2. 模块清单（每个自带 NMI/RST/IRQ + SEI/CLD/LDX#FF/TXS 复位序言）

| 模块 | RST | 备注 |
|---|---|---|
| kernel + 桌面 | bank26($8000)/bank27($C000) | 分发器、字模、启动器 |
| 模块A | bank2 `$B3A7` | 独立程序(疑似扫雷/纸牌类) |
| 模块B | bank3 `$FF71` | |
| 模块C | bank18/19 `$A000` | 高熵 bank，可能是图形密集游戏 |
| 模块D | bank22/23 `$8000` | |
| 模块E | bank28/29 `$8003` | |
| 图形 bank | bank4/6/30（熵≈7、零<5%） | 精灵/图案源 |

完整表：`module_inventory.txt`、`bank_inventory.txt`。

## 3. 已提取资产

- `screens/`：小霸王 logo、Windows 2002 逐字高亮开机动画(gif)、**完整桌面实拍**(desktop.png)、nametable 热力图
- `data/kernel_bank25/26/27.bin`：内核三 bank 原始体
- `disasm/`：bank26($8000 桌面绘制/blit)、bank27($C000 分发器/字模/trampoline)、bank0 音频例程 反汇编
- `bank_inventory.txt` / `module_inventory.txt`：32 bank 分类 + 模块入口

## 4. 音频（"4-bit 音频"）结论

**无 PCM/DMC 样本**（全 ROM 无 `LDA#v STA$4011` DMC 喂数模式）。音效/音乐是标准 NES APU 芯片音乐：
- 驱动入口 `$87CF` 起一串每声道例程 `$888D/$892A/$89DE/$8A92/$8B82/$8C72/$8D62`
- `$87BA/$87C5` 为 APU 忙等自旋
- 波形参数表在 bank0 `$85a5/$85a8` 等（已存 `disasm/bank0_audio.asm`）
即用户记忆里的"4-bit 音"实为**方波/三角/噪声芯片音**，不是采样音频。可移植性：重实现只需照抄 APU 寄存器时序。

## 5. 未能（在此环境）榨出的 & 为什么

- **《校园大富翁》的棋盘/价格/事件数值表 + 游戏专属图块**：需**进游戏实机**读取（鼠标双击图标）。当前 OpenChamber 无窗口服务器 → GUI 渲染器 `Avalonia.Native -6661` 崩溃、headless 又注入不了鼠标移动 → **进不了桌面图标**。
  - 破法：Route A（你在真显示器前点一次 `open` 起的 Mesen，用真鼠标进游戏），或继续对候选游戏 bank 做**离线全反汇编**还原表（慢，但确定不需要环境）。
- **干净的中文字库位图**：字模运行时才 blit 进 CHR-RAM，headless Lua 读不到（`nesVideoRam` 恒 0），静态暴力扫是噪声。可行破法：反推 `$FC72` blitter 的源格式，从图形 bank 反汇编重建位图 + GB2312 索引。

## 6. 复现

```
tools/preset_mesen_config.sh
python3 tools/make_nes2_header.py
python3 tools/livemap2.lua 相关 runner（见 tools/*.lua）
```

## 7. 修正/追加（同 session 后期）

- **两个窗口都在动态换页**：同一 ROM 在不同帧/上下文里 `$C000` 依次观测到 bank25（分发器/blitter 语境）与 bank27（另一 OS 语境）。所以「尾块固定」假设错误——OS 双窗口都受 bank 寄存器族控制，具体寄存器组在 bank25 `$FC4E` 蹦床家族（`STA $8000` 系）+ 疑似 `$A000/$C000/$E000` 各有镜像。**完整 OS 换页模型 = 下一步待解**（素材已存 `data/kernel_bank25/26/27.bin` + `disasm/`）。
- bank27 区 `$C12C/$FC9E/$FCF2` 按“尾块”假设线性反汇编出现数据噪声 → 佐证上述动态换页。
- 字模 blitter 源步长 15 字节/8 像素行的矛盾留待换页模型解明后重解。

## 8. 权威换页模型（Mesen mapper 源码 + 总线实证的交叉验证）

- **mapper 177 = Henggedianzi177**（恒格电子）：`PRG 32KB 页 ×16`，`写 $8000-$FFFF 任意处 = 页号(0-15)`，bit5=镜像。不是标准 Subor96 系！
  → Mesen `InitMapper` 上电选页0；`W12(桌面kernel)→写 0x0C 选页`，页号=dump 里 `page=file_off/0x8000`，**dump 顺序即物理页序，无乱序**（0x60000/0x64000 全文精确命中实锤）。
- `$8000` 写页只影响 `$8000-$BFFF`？不——Henggedianzi177 是 32KB 单窗（$8000-$FFFF 同页），`$C000-$FFFF` 的高 16K 也属该页。此前 "$C000=bank25/27 交替" = 在页12/13 间来回切（launcher 选页），完全自洽。
- V14=mapper 178 Waixing（4 寄存器 $4800-$4FFF 方案，16K×2 窗），与 V15 不同板——两卡只是软件同族。

## 9. 16 页分类（extraction/page_map.txt）

| 页 | 特征 | 判定 |
|---|---|---|
| 0 | 尾 VECT + 54 处 $40xx 写 | 音频/内核页(上电页) |
| 1 | 尾 VECT + 34%零 | 程序A |
| 2/3 | 高熵无VECT | 数据/字库候选 |
| 8 | 含 SEI..TXS 序言 | 程序B(32K 自足) |
| 9/11 | 尾 VECT + audio-ish | 程序C/D(自带声音) |
| 12/13 | 11+5 次选页写 | **桌面 kernel**(launcher 所在, 实测) |
| 14 | VECT+stub+选页写 | 程序E |
| 其余 | 高熵 | 图形/数据 |

- 启动器显式写页常量仅 {13,15} —— 其余程序页号存于**查找表**（动态 LDA;STA $C1），程序注册表本身待从页12 数据区解析。
- 字模 blitter `$FC72` 实证：源 8 字节/步长 15、写入 `$0370`（OAM 镜像暂存）——即**文字是精灵拼的**，这解释了 NESVideoRam API 读不到字模（pattern table 不存字符图）。字库源区在页2/3 类高熵页中，格式=交错 8/7。
- **静态边界到此**：游戏级数据表必须在程序运行态定位（进游戏→watch 骰子值）。

## 10. Route A 就绪清单（你哪天有显示器 10 分钟）

1. `open vendor/Mesen.app --args $PWD/roms/v15_nes2.nes`（首次点 CONFIRM 存配置）
2. 桌面试**真鼠标**移动光标双击图标（本卡鼠标=Subor 绝对协议，真鼠标天然工作）
3. 进《校园大富翁》后告诉我，我立即切 headless 读 RAM 路线：用 ROM 反汇编先在页12 找启动器表确定游戏所在页，再写 `addMemoryCallback` watch 骰子/资产字节
