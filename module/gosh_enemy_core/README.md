# 敌人小队引擎（`gosh_enemy_core`）

把关卡敌兵从安全屋里拆出来，按「生成点 + 4 人小队」的规则刷怪。四种敌兵各自是独立模块：

| 模块 | 内容 |
|---|---|
| `gosh_enemy_sentry` | 放哨兵（手枪，26 格索敌，9 血） |
| `gosh_enemy_heavy` | 重装保安（霰弹 + 铁甲，28 格，20 血） |
| `gosh_enemy_lt` | 货仓小头目（AK + 铁盔，32 格，30 血） |
| `gosh_enemy_boss` | 西装接头人（左轮，24 格，30 血） |

## 命令

| 命令 | 作用 |
|---|---|
| `/function gosh_enemy_core:install` | 启动引擎（计分板 + 1 秒扫描循环） |
| `/function gosh_enemy_core:reset` | 清光所有小队，保留生成点 |
| `/function gosh_enemy_core:status` | 看生成点数量与存活敌人 |
| `/function gosh_enemy_core:debug/place_test_spawns` | 在玩家四周放 5 个测试生成点（立刻刷） |
| `/function gosh_enemy_core:debug/here_sentry` 等 | 就地刷一队：`here_sentry/heavy/lt/boss/mixed` |
| `/function gosh_enemy_core:debug/clear` | 清光小队 + 生成点 |

## 规则速查（详见 `docs/07-enemy-spawn-logic.md`）

- **生成点** = `minecraft:marker`，标签：`gosh.spawnpoint` + `gosh.pt1..pt8` + `gosh.team_<队伍>` + `gosh.ring<半径>`。
- **队伍**：`team_sentry` / `team_heavy` / `team_lt` / `team_boss` / `team_mixed`，每队 4 人。
- **潜行生成环**：玩家进入 `半径..半径+4` 才刷，半径 = 队内最远索敌 + 10（34/36/38/42）。刷出来时玩家还在索敌距离外，所以可以继续潜行接近。
- **同点位同一时间只有一队**：队内 4 人全死光（`gosh.squad_ptN` 标签消失）才会再次触发。
- 点位上限 8（`pt1..pt8`）；要加点位就在 `engine.mcfunction` 里加 4 行（每种环宽一行），另加一个 `spawn_ptN.mcfunction`。

## 依赖

- `instance\config\tacznpc_loadouts.json` 里的 4 个模板（`gosh_raider_sentry/heavy/lt/suit_boss`）
- 4 个敌兵模块（本模块的 `squad_*` 调它们）
- KubeJS `npc_balance.js`（NPC 打玩家 ×0.4）
