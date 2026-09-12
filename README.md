# subor-v15

小霸王中英文电脑学习卡 V15.0 的研究工程：无头启动 + 录制管线 + 静态逆向。
知识库文档见 vault `domains/games/10 Areas/游戏研究/`。

## 已达成（零权限、零点击）

- **无头启动这张 Subor 卡**并录到真实开机动画（小霸王 logo → Windows 2002 splash）：`recordings/boot/`
- 录制管线：屏幕缓冲→PNG/GIF/webm、RAM 时间线 CSV、`$4016/$4017` 总线追踪
- 复现三步：
  ```
  tools/preset_mesen_config.sh          # 预置 settings.json 跳过首次向导 + 开 Lua 文件IO
  python3 tools/make_nes2_header.py     # iNES1.0(乱头) → NES2.0(Subor 板 + KB/Mouse 输入类型)
  tools/boot_record.sh [outdir] [frames]# --testRunner 无头跑 recorder.lua 并解码
  ```
- 静态逆向：32-bank 地图、5 处向量表、boot 蹦床分发器/对象池/NMI、known-good V14 对拍证实 dump 规整

## 关键工具链事实

| 路线 | 结果 |
|---|---|
| EmulatorJS web（fceumm/nestopia） | ❌ 无 Subor 板型，灰/绿屏；浏览器抓帧亦不可靠 |
| 原生 FCEUX (brew) | ❌ macOS 构建不弹窗、Lua 不执行 |
| 惊风 VirtuaNES | ⚠️ 32 位 x86，Apple Silicon 无 Rosetta32 → 需 Wine/CrossOver（Plan B） |
| **Mesen CE（ARM 原生）** | ✅ **`--testRunner` 无头启动成功 + Lua 全流程** |

- `--testRunner`（大写 R）+ 预置 settings.json 才无头；否则弹首次向导
- Lua 签名：`emu.setInput(inputTable, port)`，端口 0=pad1/1=mouse/4=Subor键盘
- 启用 `Debug.ScriptWindow.AllowIoOsAccess=true` 后 Lua 才能写文件

## 残障（下一步）

卡在 Windows 2002 splash 未进桌面。键盘在 p4 可让 `$4017` 由 `5E`→`5C`（键有响应），但喂 Enter/Space/方向未推进。下一步二选一：
1. GUI 里配好 Subor 键盘映射 + 开 HTTP Integration API（需你点一次 CONFIRM / 授权）
2. 反编 bank25 `$C306` 键盘扫描例程，反推它接受的矩阵字节再喂

## 目录

- `tools/` 无头脚本（recorder.lua / make_nes2_header.py / boot_record.sh / decode_rec.py / bankdiff.py / wlist）
- `roms/` original + v15_nes2.nes(正确头) + v14_good.nes(known-good)
- `recordings/boot/` 开机动画证据
- `vendor/` Mesen.app(ARM64) + virtuanes_jf/(惊风 32 位)
