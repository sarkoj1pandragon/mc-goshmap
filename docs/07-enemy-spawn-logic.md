# 敌人生成逻辑（关卡敌兵规则）

> 适用模块：`gosh_enemy_core`（引擎）+ `gosh_enemy_sentry / heavy / lt / boss`（四种敌兵）。
> 安全屋不再生成敌人；安全屋只作为**关卡交接点**。

## 1. 一句话规则

地图上预先埋「生成点」，玩家**潜行接近到「该队索敌距离 + 10 格」的环上**时，生成点刷出一队 **4 人**；这一队全灭之前不会重复刷。

```
玩家 ──距离 40m──► [生成环 半径..半径+4] ──再前进 10m──► 敌人索敌圈(26~42m)
                        ↑ 在这里刷 4 人                    ↑ 走到这里才会被发现
```

设计目的：刷怪瞬间玩家一定还在**所有敌人的索敌距离之外**，所以「远处看到人 → 绕路/架狙/潜行」这条路线是成立的，不会出现「转过墙角脸贴脸刷出来」。

## 2. 潜行生成环（每队一个半径）

半径 = 该队里**索敌最远的人**的 `follow_range` + 10。

| 队伍 | 编成（4 人） | 索敌 | 生成环 |
|---|---|---|---|
| `team_sentry` | 4× 放哨兵 | 26 | **36** |
| `team_heavy` | 4× 重装保安 | 28 | **38** |
| `team_lt` | 2× 小头目 + 2× 放哨兵 | 32 | **42** |
| `team_boss` | 1× 接头人 + 3× 放哨兵 | 24 | **34** |
| `team_mixed` | 2× 放哨兵 + 1× 重装 + 1× 小头目 | 32 | **42** |

> 环宽固定 4 格（`半径..半径+4`），每 1 秒检测一次。玩家从环外一步跨进来就触发；因为每 tick 只算一次距离，实际误差 ≤ 1 秒的移动距离。

## 3. 生成点怎么埋

生成点 = 隐形 `minecraft:marker`，**必须**带这些标签：

| 标签 | 含义 |
|---|---|
| `gosh.spawnpoint` | 声明这是生成点（引擎只扫这个） |
| `gosh.pt1` … `gosh.pt8` | 点位编号（同一世界最多 8 个） |
| `gosh.team_sentry` / `_heavy` / `_lt` / `_boss` / `_mixed` | 这队刷什么 |
| `gosh.ring34` / `36` / `38` / `42` | 该队的生成环（与上表对应，写错会不刷） |

示例（地图编辑器里在某处放一个「霰弹队」生成点）：

```mcfunction
/summon minecraft:marker 120 64 -300 {Tags:["gosh.spawnpoint","gosh.pt1","gosh.team_heavy","gosh.ring38"]}
```

布点建议：

- 生成点放在**掩体后 / 门内 / 高台**，别放在玩家必经的空地正中（刷出来就是活靶）。
- 同一关相邻生成点间距 ≥ 40 格，避免两个环叠在一起同时刷两队围殴。
- 生成点 y 取**地面高度**（NPC 脚底），不要埋进方块里。
- 生成点**不需要**朝向；队伍固定朝「生成点局部 -z」方向站（前排 z-3、后排 z+2），布点时把 -z 对着玩家来的方向即可。

## 4. 状态机

```
点位空闲 ──玩家进入生成环──► 刷 4 人（打 gosh.squad_ptN 标签）
   ▲                                │
   │                                ▼
   └──── 4 人全死（标签消失）◄── 战斗中（不重复刷）
```

- **全灭才复位**：只要 `gosh.squad_ptN` 还有人活着，这个点就不会再刷（防止原地无限刷兵）。
- **离开不消失**：玩家跑远，队伍不清（避免「贴脸—逃跑—再刷」的刷怪漏洞）；清场用 `reset` 或检查点重置。
- 队伍会**追玩家**（TACZ: Npcs 自带 AI），所以生成点只是「出生地」，不是「驻守点」。

## 5. 关卡节奏（第一关建议）

| 区段 | 生成点 | 队伍 |
|---|---|---|
| 入口外围 | pt1、pt2 | `team_sentry`（2 队 8 人，给玩家试潜行狙） |
| 货仓门口 | pt3 | `team_heavy`（正面火力，逼玩家用掩体） |
| 货仓内部 | pt4 | `team_mixed`（远近搭配） |
| 天台/后门 | pt5 | `team_sentry` |
| BOSS 区 | pt6 | `team_boss`（打完触发交接） |

## 6. 命令速查

```mcfunction
/function gosh_enemy_core:install                 # 启动引擎（装完模块后跑一次）
/function gosh_enemy_core:debug/place_test_spawns # 在玩家四周放 5 个测试点（立刻刷）
/function gosh_enemy_core:status                  # 看生成点 / 存活敌人
/function gosh_enemy_core:reset                   # 清光小队，保留生成点
/function gosh_enemy_core:debug/clear             # 清光小队 + 生成点
/function gosh_enemy_core:debug/here_heavy        # 就地刷一队（sentry/heavy/lt/boss/mixed 同理）
```

## 7. 与其它系统的关系

- **警报**（`gosh_safehouse`）：无消音开枪仍会拉警报并刷 3 名增援（`_alarm_start` 直接调 `gosh_enemy_sentry/heavy:spawn`）。警报增援**不受生成点/环限制**。
- **潜行击杀**：消音爆头不触发警报；敌兵 9 血（放哨兵）保证 M700/M9A4 爆头一枪死。
- **检查点重置**（`gosh:system/reset_checkpoint`）：清 `gosh.hostile` + 回到锚点 + 按 stage 重刷。因为敌兵都带 `gosh.hostile` 标签，重置会一并清掉。

## 8. 后续可加（未实现）

- 巡逻路径（现在刷出来就朝玩家推，没有 idle 巡逻）。
- 视线遮挡（现在只有距离判定，隔墙也会「知道」玩家在环内）。
- 脱战回血、掩体寻路（依赖 mod 能力）。
- 点位 > 8：在 `engine.mcfunction` 里按现有格式加 4 行（每种环宽一行），并新增 `spawn_ptN.mcfunction`。

## 9. 在指定坐标生成敌人（做场景就靠这个）

环带只适合「大地图自然刷」。做具体场景（关卡布点、剧情演出、必经路口）直接**按坐标点名生成**，不依赖 marker、不依赖引擎：

```mcfunction
# 一整队 4 人（命令执行位置 = 队中心，按 ±2~3 格摆开）
/execute positioned 100 64 200 run function gosh_enemy_core:squad_sentry
/execute positioned 100 64 200 run function gosh_enemy_core:squad_heavy
/execute positioned 100 64 200 run function gosh_enemy_core:squad_lt
/execute positioned 100 64 200 run function gosh_enemy_core:squad_boss
/execute positioned 100 64 200 run function gosh_enemy_core:squad_mixed

# 单个（精确到人）
/execute positioned 100 64 200 run function gosh_enemy_sentry:spawn
/execute positioned 100 64 200 run function gosh_enemy_heavy:spawn
/execute positioned 100 64 200 run function gosh_enemy_lt:spawn
/execute positioned 100 64 200 run function gosh_enemy_boss:spawn
```

- 命令方块里直接写 `execute positioned <x> <y> <z> run function ...`，放在哪都能刷；`y` 取地面**上一格**。
- 4 人小队需要落点附近 5×5 空地，否则有人卡墙里。
- 刷出来的兵会**主动追玩家**（mod 自带 AI），所以坐标只是出生点；要「驻守」可以刷完 `tp` 到固定点或用栅栏。
- 想让它们原地不动只能靠封锁，mod 没提供「驻守」指令（见 `bugs.md` B-012 同类限制）。

### 以后做地图场景的三种做法

| 做法 | 适用 | 怎么写 |
|---|---|---|
| **命令方块布点**（推荐） | 单场景、演出、必经路口 | 每个点一个命令方块：`execute positioned X Y Z run function gosh_enemy_<兵种>:spawn`，红石/压力板/区域触发 |
| **场景函数** | 连续剧情（开门→刷人→推进） | 新建 `gosh:scene/xxx.mcfunction`，里面按顺序写多条 `execute positioned ... run function ...`，由触发点 `function` 调用 |
| **生成点环**（引擎） | 大地图自由推进 | `place_test_spawns` 或手放 `gosh.spawn_point` marker，玩家进环自动刷 |

**结论：做场景不用碰引擎，按坐标写 `execute positioned ... run function ...` 即可；** 引擎只是「懒得布点」时的兜底。
