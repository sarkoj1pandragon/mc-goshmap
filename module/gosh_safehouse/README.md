# gosh_safehouse —— 安全屋 + 敌人守卫

一个可「拼」进任意世界的模块：在你站的位置拼出一间安全屋（含枪柜、补给箱、工作台）和 3 名守卫，并挂上警报与检查点重置。

- 入口命令：`/function gosh:module/install`
- 依赖：TaCZ、TACZ: Npcs（见 `module.json` 的 `requires`）
- 占地：以放置点脚下那格地板为原点，局部 `x -6..6`、`y 0..6`、`z -6..6`

## 装进世界

三种方式，任选其一：

```powershell
# 1) 复制进某个世界
.\tools\install_module.ps1 -World "新的世界"

# 2) 复制进任意路径的世界
.\tools\install_module.ps1 -World "E:\我的场景\city"

# 3) junction（改仓库即时生效，适合你自己调试）
.\tools\install_module.ps1 -World "新的世界" -Link
```

手动方式：把整个 `module\gosh_safehouse` 文件夹复制到 `<世界>\datapacks\` 下，进游戏 `/reload`，必要时 `/datapack enable "file/gosh_safehouse"`。

## 游戏内命令

| 命令 | 作用 |
|---|---|
| `/function gosh:module/install` | 一条到位：拼房 + 发枪 + 打印验收步骤（敌人是独立模块，这里不刷） |
| `/function gosh:module/place` | 只拼房子（柜里有枪、箱里有弹药）并把你送到北门外 |
| `/function gosh:module/garrison` | 只在锚点周围刷 4 名守军（测试 / 演示用） |
| `/function gosh:module/remove` | 停用：清锚点、守卫、掉落物（方块保留） |
| `/function gosh:module/status` | 查锚点位置与守卫数量 |
| `/function gosh:handoff/next` | 房间清场后交接：stage +1 并传送到 `gosh.next` 标记；有敌人会被拒绝 |
| `/function gosh:system/set_checkpoint` | 把回档点设到当前位置 |

## 里面有什么

- **安全屋**：6×12 方块、北门、东墙 16 格窗、天花板灯照明。
- **枪柜**：东墙 3 个 `gun_display_case`，柜内已摆 5 把枪（M700+MK5HD / M9A4+消音 / MP5A5+消音 / M870 / AK47+ACOG），潜行+空手可解锁取枪。
- **挂板**：西墙 3 块 `gun_pegboard`（装饰，可自己挂枪）。
- **补给箱**：5 把枪 + 4 类弹药 + 4 个备用配件（13 个格子，其余留给玩家）。
- **功能件**：改装台（`gun_smith_table`）、弹药库 ×2、双人床、公告牌。
- **守卫**：放哨兵（手枪，9 血）/ 重装（霰弹+铁甲，20 血）/ 小头目（AK+头盔，26 血）。
- **警报**：屋内开枪（子弹数减少且不是消音器）→ 灯变红 + 3 名增援，20 秒自动复位。
- **检查点**：`gosh:system/reset_checkpoint` 把你和状态重置回安全屋；`gosh:system/set_checkpoint` 可把回档点改到当前位置。
- **工作台**：TaCZ 的 6 张工作台已修复（`chapter1/repair_workbenches`），右键能打开、能修枪。

## 验收（新世界 5 步）

1. `/reload`（若刚复制进来）。
2. 站在想拼房的位置，`/function gosh:module/install`。
3. 回头看一眼：房里有枪柜、柜里有 5 把枪；门外 3 名守卫。
4. 出门对墙开一枪 → 灯应变红、3 名增援从房子两侧出现。
5. 等 20 秒 → 灯复位；再 `/function gosh:module/status` 应显示锚点与守卫数。

## 设计约定（改这个模块前读）

- **锚点驱动**：所有坐标都是相对 `marker tag=gosh.anchor` 的 `~`/`~ ~-1` 偏移，禁止写死绝对坐标（`tools/phase1_audit.py` 的「硬编码绝对坐标」规则会拦）。重新拼装时先清旧锚点，不会叠两套。
- **家具坐标改了就重新生成 kit**：`python tools/snapshot_safehouse.py` 从存档里按「填充规则」扫出方块序列，写入 `data/gosh/functions/chapter1/safehouse_kit.mcfunction`；手改 kit 容易漏 SNBT 引号（见 `docs/bugs.md` B-020）。
- **npc 掉落**：守卫的装备/掉落由 `gosh:loadout/*` 战利品表 + `instance/config/tacznpc_loadouts.json` 控制，不写进 kit。
- **版本**：改结构后同步 `pack.mcmeta` 的 `pack_format`、`module.json` 的 `version`、`gosh/init.mcfunction` 的 storage `version`。

## 限制

- 朝向固定（门朝北）。要 90°/180° 变体需要在 kit 生成时做坐标旋转，目前没做。
- `gosh:debug/goto_0..50` 是整张地图的关卡跳点，坐标是场景专用的，不属于本模块。
