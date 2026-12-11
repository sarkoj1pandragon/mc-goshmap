# 模块化用法：把「安全屋 + 敌人」当拼图用

> 目标：**不管世界怎么创建、坐标在哪，都能随时把这个模块拼进你的场景**。

## 1. 模块是什么

| 组成 | 内容 | 存放位置 |
|---|---|---|
| 场景方块 | 安全屋 573 个方块：墙/顶/地板/门/窗/灯/家具/枪柜/挂板/弹药库/改装台/靶子/箱子 | `chapter1/safehouse_kit.mcfunction`（全部 `~` 相对坐标） |
| 内容物 | 枪柜里的 5 把枪、箱子的弹药与配件、工作台的 BlockId、告示牌文字 | 同上（`data merge block`） |
| 敌人 | 4 个兵种模板 + 生成函数 + 放哨/重装血量与索敌距离 | `chapter1/spawn_*.mcfunction` + `config/tacznpc_loadouts.json` |
| 警报 | 无消音开枪检测、天花板灯变红、3 名增援、20 秒复位 | `chapter1/alarm_*.mcfunction` |
| 检查点 | 团灭重置、重入锁、按 stage 重刷 | `system/reset_*.mcfunction` |
| 装备 | 5 把枪 + 配件 + 弹药一键发放 | `chapter1/give_kit.mcfunction` |

## 2. 关键设计：一个隐形锚点（marker）

- 放置时在**你脚下**召唤 `minecraft:marker`，打上标签 `gosh.anchor`；
- 所有建造命令都在 `execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1]` 里执行，坐标用 `~`
- 所以房子会出现在**任何世界、任何坐标**，警报灯/增援/重置落点也跟着锚点走；
- 重复放置会先清掉旧锚点，不会叠两套；`gosh:module/remove` 只停用（清锚点/守卫/掉落物），方块保留；
- **限制**：朝向固定（门朝北，局部 z=-6）。要转 90° 得手动重摆家具，或等后续做 4 个朝向变体。

## 3. 装进任意世界（三种方式）

### A. 复制目录（最稳，推荐给最终发布）

```powershell
# 世界在实例里
.\tools\install_module.ps1 -World "新的世界"
# 世界在任意路径
.\tools\install_module.ps1 -World "E:\我的场景\my_map"
```

### B. junction 链接（开发期，改仓库即时生效）

```powershell
.\tools\install_module.ps1 -World "新的世界" -Link
```

### C. 手动

把本仓库 `datapacks\gosh_chapter1` 整个文件夹拷到 `<世界目录>\datapacks\` 下即可。

## 4. 游戏内使用

```
/reload
/datapack enable "file/gosh_chapter1"     # 若未启用
/function gosh:module/install             # = place + garrison + give_kit + 验收提示
```

拆开用：

| 命令 | 作用 |
|---|---|
| `gosh:module/place` | 只拼房子（含枪柜/箱子/工作台内容），并把你放到北门外 |
| `gosh:module/garrison` | 只在锚点周围放 3 名守卫 |
| `gosh:module/remove` | 停用模块（清锚点/守卫/掉落物，方块保留） |
| `gosh:module/status` | 查锚点与守卫状态 |
| `gosh:chapter1/give_kit` | 领 5 把枪 + 配件 + 弹药 |
| `gosh:debug/spawn_test_range` | 在你面前摆 4 个兵种（测「发现→开火」） |
| `gosh:system/reset_checkpoint` | 团灭重置：回安全屋中心、敌人重刷 |
| `gosh:debug/repair_table` | 枪匠台被拆/消失时原位补回 |

## 5. 前提（模块本身管不到的东西）

- 需要模组：TACZ:Npcs / TaCZ / KubeJS / PlayerRevive 等 14 个（见 `mods.json`）；
- 需要实例级 config：`config/tacznpc_loadouts.json`、`config/tacznpc_factions.json`、`config/tacz-common.toml`、`config/playerrevive-server.toml`；
- 需要 KubeJS 脚本（NPC 子弹对玩家 ×0.4）：`kubejs/startup_scripts/npc_balance.js`，**改完要重启游戏**；
- 函数命令需要**开作弊**（单人存档开「允许作弊」，或对局域网开放时勾选作弊）；
- `gosh:debug/goto_10..50` 是整张地图的关卡跳点，坐标是场景专用的，跟本模块无关。

## 6. 换了新世界之后的自检

1. `/reload` 后看聊天栏有没有 `[gosh] 第一章数据包已加载`；
2. `/function gosh:module/install`；
3. 进屋看东墙 3 个枪柜是否 5 把枪、西墙挂板、2 弹药库、2 改装台、1 枪匠台、2 靶子；
4. 对墙打 50 发 → 不掉块；无消音打一枪 → 警报 + 灯红 + 3 名增援；20 秒后灯恢复；
5. `/function gosh:system/reset_checkpoint` → 回中心、敌人重刷、2 秒后提示「已回到检查点」。
