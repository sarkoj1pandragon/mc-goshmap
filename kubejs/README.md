# GOSH 启动、服务端与客户端脚本

无线电 HUD、自动配乐、急救包、脱战回血、巡逻、增援追击、跳关、挂画保护和修玻璃都要用到这里的脚本。**脚本放在游戏目录里，同一个目录下的所有存档都会用到。**

## 安装

先关游戏。打开启动器里当前版本的游戏目录，找到和 `mods` 同级的 `kubejs` 文件夹，按下表放好文件，再重新启动游戏。

| 文件 | 放进哪个文件夹 | 做什么用 |
|---|---|---|
| [gosh_medkit.js](startup_scripts/gosh_medkit.js) | `startup_scripts/` | 加入[战地急救包](../packs/gosh_checkpoint/README.md#玩法)，用法和吃金苹果一样 |
| [gosh_chapter.js](server_scripts/gosh_chapter.js) | `server_scripts/` | 提供 [`/goshchapter` 跳关和重试命令](../packs/gosh_chapter/README.md#真实跳关与调试面板) |
| [gosh_recovery.js](server_scripts/gosh_recovery.js) | `server_scripts/` | [脱战回血](../packs/gosh_checkpoint/README.md#脱战回血)。核对 Chapter 和 Checkpoint 均已启用，经 `gosh_chapter:api/query_task` 确认当前局可玩。旧实例补装此文件后执行 `/reload` |
| [gosh_restore.js](server_scripts/gosh_restore.js) | `server_scripts/` | 保护挂画免受子弹直击，并在重试时恢复被子弹打碎的玻璃 |
| [gosh_patrol.js](server_scripts/gosh_patrol.js) | `server_scripts/` | 控制场景一原有巡逻路线、两场景的[站岗与高点](#站岗与高点)，取消死亡敌人未结算的肘击 |
| [gosh_rs06.js](server_scripts/gosh_rs06.js) | `server_scripts/` | 让广告牌上的哨兵巡逻，开打后留在平台上 |
| [gosh_spyglass.js](server_scripts/gosh_spyglass.js) | `server_scripts/` | 在两处俯瞰点借出望远镜，给准星对准的敌人加上发光轮廓 |
| [gosh_reinforce.js](server_scripts/gosh_reinforce.js) | `server_scripts/` | 让两个场景的[增援追踪玩家](../packs/gosh_enemy/README.md#增援追击)，玩家移动后重新寻路 |
| [gosh_bleach.js](server_scripts/gosh_bleach.js) | `server_scripts/` | 驱动清洁工入场、静默开关伪装门，爆破后从侧后方追击 |
| [服务端 gosh_radio.js](server_scripts/gosh_radio.js) | `server_scripts/` | 在安装并启用[无线电包](../packs/gosh_radio/README.md)的世界采样，发送字幕和目标曲目 |
| [客户端 gosh_radio.js](client_scripts/gosh_radio.js) | `client_scripts/` | 绘制无线电和电视字幕，按台词时长播放[开场和片尾](../packs/gosh_radio/README.md#开场新闻与片尾通讯)，管理非定位配乐。此文件与上一行同名，必须分别复制 |
| [gosh_sky.js](client_scripts/gosh_sky.js) | `client_scripts/` | 可选。让存档自带的[红沙落日](../docs/02-style-guide.md#天空盒红沙落日)按世界时间移动 |

急救包由启动脚本注册，[贴图](../resourcepacks/gosh_assets/assets/gosh/textures/item/medkit_field.png)随存档的 [resources.zip](../saves/Gosh_main/resources.zip) 自动加载。巡逻需要 [Enemy](../packs/gosh_enemy/README.md#哨兵视野)、[Spawn](../packs/gosh_spawn/README.md#配置点位)、NPC 模板和[枪械补丁](../compat/tacznpcs-rs01/README.md)。

首次安装无线电时，两端脚本都要加载，建议在启动游戏前放好。客户端日志见 `logs/kubejs/client.log`，切歌和字幕排查见[无线电包](../packs/gosh_radio/README.md#接口与排查)。

只更新无线电客户端脚本时，在进行中的章节里执行 `/kubejs reload client_scripts`，关掉聊天栏并保持 HUD 可见。收到下一次同步后，左上角会显示「通讯恢复，四个频道已接通。」或当下的剧情通讯。正常进档和结案时不额外提示，重载也不会重播旧消息。

改了已有的服务端脚本，可以执行 `/reload`。加了新命令，退到主菜单再进存档。换了模组或急救包启动脚本，要彻底退出并重启游戏。服务端脚本有没有加载成功，看 `logs/kubejs/server.log`。

## 俯瞰点侦察

第一章在**加油站广告牌顶**和**货仓西南沙坡顶**可以侦察。登上平台后会自动拿到一支侦察望远镜。背包满了就腾出一格。已有普通望远镜可以直接用，离开时只收回借出的那支。

**手持望远镜按住右键，连续瞄准同一名敌人 1 秒（20 个游戏刻）。** 快捷栏上方的进度条走满，出现「已标记敌人」后就能移向下一个目标。两名敌人重叠时只标记前面那名。

隔着普通玻璃、染色玻璃和玻璃板也能标记。跟瞄行走的敌人时，准星稍微落后也能继续读条。松开右键、明显瞄偏、换目标或离开俯瞰点会清空进度。实墙或窗框挡住视线时，进度也会清零。

收镜、离开高点或敌人走到墙后，发光轮廓都会保留，直到这名敌人死亡或本轮退场。重试检查点或重开后，新刷出的敌人需要重新标记。

[侦察脚本](server_scripts/gosh_spyglass.js)通过 [Spawn](../packs/gosh_spawn/README.md) 的 `api/observe_zone` 核对当前片区，仅在 1A 和 2A 各自的俯瞰点生效。最远标记 160 格。玻璃判定仅用于望远镜，不改变[敌人视野](../packs/gosh_enemy/README.md#哨兵视野)。

## 挂画保护

[场景保护脚本](server_scripts/gosh_restore.js)在 TaCZ 子弹直接命中 `minecraft:painting` 时取消这次伤害。玩家和 NPC 开枪都适用，资源包替换过图案的画也受保护。所有使用这套脚本的存档都会生效。

玩家仍可手动拆画。物品展示框、发光物品展示框和其他实体照常受击。爆炸或支撑方块被拆仍可能使画掉落，安装前已经丢失的画不会自动补回。

## 玻璃记录与恢复

**重试后窗户还有洞？** 先走回那扇窗附近。重生时远处的地图可能还没加载，脚本会等这片地方加载好再补。只有玩家或敌人用 TaCZ 子弹打碎的玻璃和玻璃板会恢复。手动拆掉的窗户、重试后新打出的弹孔，这次都不会补。

[章节包](../packs/gosh_chapter/README.md#单人任务失败界面)会在跳关、重试和重开时请求恢复。只想查还剩几块没修，可以用下面第一条命令。**最后一条会删掉所有修复记录，无法用它修窗。**

以下命令需要权限等级 2。恢复和清空针对当前存档的所有维度。

| 命令 | 用法 |
|---|---|
| `/goshrestore status` | 查看待恢复点数 |
| `/goshrestore restore` | 只在原位仍为空气或预期水源时补回玻璃。已被其他方块占用的记录会跳过并移除。尚未加载的坐标自动重试。若方块放置失败，保留记录并写入日志，待下次恢复再试 |
| `/goshrestore clear` | 删除全部待恢复记录和自动重试队列，保持地图原状。用于决定永久保留缺口时 |

改建前建议先恢复旧记录，再用创世神拆窗。如果直接把已击碎的位置改成空门洞，脚本无法区分门洞和弹孔。需要保留这些缺口时，先确认其他破损也可以放弃，再清空记录。

### 记录存在哪里

脚本通过 `TimelessGunEvents.ammoHitBlock` 读取命中前的材质和属性。仅处理 `forge:glass` 和 `forge:glass_panes`，在服务器 tick 确认原位变为空气或含水玻璃留下的水源后才记账。玩家和 NPC 的 TaCZ 子弹均可触发。普通挖掘、创世神编辑和未击碎的命中不会单独创建记录。

记录随当前存档的 `server.persistentData` 保存，键名为 `gosh_glass_v1`，同一存档按维度和坐标区分。重生时区块可能晚于章节的两次清理才就绪。脚本把本次请求中尚未加载的坐标存入 `gosh_glass_restore_v1`，等区块就绪再补，不强制加载区块。后续新打碎的玻璃留到下一次恢复。修改存档名无需修改脚本。复制整个存档会带上当时已有的记录，此后两个副本独立保存。

适用于 Minecraft Java 1.20.1、Forge 47.4.29。当前实例使用 KubeJS 2001.6.5-build.26、TaCZ 1.2.0-hotfix2 和 TacZ: NPCs 2.1.0。

急救包的物品名是 `gosh:medkit_field`，原版金苹果不受影响。玻璃脚本只需要 TaCZ 和 KubeJS 就能单独使用。

## 清洁工不移动时

先看 `logs/kubejs/server.log` 是否加载 [gosh_bleach.js](server_scripts/gosh_bleach.js)。只复制地图会漏掉它。脚本负责按路段移动和追击，出场、移速、记录与门控见[清洁工伏击](../packs/gosh_enemy/README.md#清洁工伏击)。

在测试副本执行 `/goshchapter goto 30` 就能重看完整入场路线。用以下命令查路段，1～8 表示正在赶路，9 表示已藏好，C4 爆炸前应当静止。直接跳到 40 时从路段 9 开始。爆破后，第 10 段就能还击，11～12 段绕出，13 段主动追击。脚本按 NPC 的 UUID 读取路段分数。入场使用含迅捷的实际移速，出门按恢复后的基础移速移动，扣除这一刻 AI 已经沿路线走过的距离。遇阻连续 40 刻会在 `logs/kubejs/server.log` 记录 `RS-09 blocked`、路段和坐标。卡在门口时请核对[两扇门的高度和伪装](../docs/第一章/scene2-points.md#清洁工入场和暗室)。

```mcfunction
/scoreboard players get @e[type=tacznpcs:npc,tag=gosh.en.owned,tag=gosh.en.bleach,limit=1] gosh.en.leg
```

## 增援没有跟过来时

先用 `/function gosh_alarm:api/status` 看最近的派兵回执。若确认已经派出增援，检查实例的 `kubejs/server_scripts/gosh_reinforce.js` 是否与仓库一致，并在 `logs/kubejs/server.log` 中搜索文件名或 `Reinforcement navigation failed`。只复制存档会漏掉这份脚本。脚本使用 NPC 自带的寻路，门锁住或没有通路时可能无法抵达。距离配置与复测步骤见[增援追击](../packs/gosh_enemy/README.md#增援追击)。

## 调整巡逻视野和反应时间

在目标存档的 `datapacks/gosh_enemy/data/gosh_enemy/functions/config/enemy_stats.mcfunction` 中修改数值。保存后执行 `/reload`，再用 `/function gosh_enemy:api/stats` 查看生效值和加载错误。字段范围见 [Enemy 数值配置](../packs/gosh_enemy/README.md#统一调整敌人数值)。

两个巡逻脚本通过 `gosh_enemy:api/route_sight` 读取视野。普通高点读 `result.high`，地面普通巡逻点（包括带路线的 RS-01）从 `result.patrol` 读取[当前阶段视距](../packs/gosh_enemy/README.md#片区警戒阶段)。常态取 `global.patrol_sight`，战斗和搜索取 `global.alert_sight`。脚本跨路线共用最多每 4 刻一次的查询，协议槽忙时沿用缓存。RS-05 和 RS-06 分别使用各自的 `sight`。广告牌脚本从 `result.billboard` 读取[专属视距](../packs/gosh_enemy/README.md#正式巡逻点)，首次读取前使用该哨兵的默认视距。路线数组不含警戒半径，当前脚本不提供 `/goshsight` 指令。

### 站岗与高点

普通固定哨每隔 3～6 秒往左或右缓慢看 35°～55°，短暂停留后回正。巡逻兵利用端点原有的长停留时间转头。短拐角、出生错峰和受阻停步不触发。广告牌狙击手、监控员、26 号暗哨和清洁工沿用专属行为。接敌后停止扫视，交给模组瞄准。

高点守卫通过敌人包的目击与反应判定后，脚本再核对真实视线，补足原版搜敌对楼下目标的高度限制。带 `gosh.en.owned` 标签的 NPC 死亡时立即清除目标和待结算的近战前摇。

Enemy 数据包控制视角、遮挡与反应等待。常态按兵种的 `reaction_ticks` 等待，战斗警戒立即反应，搜索时等待减半。普通巡逻脚本按 `gosh.en.walk` 切换巡逻状态。`gosh.en.visible` 是脚本的视线缓存，片区续时只认数据包本刻确认的目击。

[广告牌哨兵](server_scripts/gosh_rs06.js)在北侧栏杆内沿横移，往返和停留时都面向加油站。脚本读取 `NoAI`，获准接战后才按原生视线选取目标并交给模组瞄准。请同时部署 Enemy 与这份脚本，[过线和警戒规则](../packs/gosh_enemy/README.md#正式巡逻点)以及栏杆上沿的遮挡判定由 Enemy 处理。

## 新增巡逻路线

1. 在 [Spawn 点位配置](../packs/gosh_spawn/README.md#配置点位) 中给正式普通点分配唯一的 `patrol:"gosh.path.<点位 id>"`。每条路线对应一个成员，多人巡逻应拆成不同点位。
2. 在 `gosh_patrol.js` 的 `goshRoutes` 中填写六项 `[点位 id, 脚底 X, 脚底 Y, 脚底 Z, X 位移, Z 位移]`。直线只填一个非零位移。例如 `["s1a_coyote",0.5,0,-417.5,0,-7]` 沿 Z 轴负方向走 7 格再折返。便利店 `s1a_double` 的拐点由 `goshShopLoop` 定义。广告牌路线由 `gosh_rs06.js` 单独处理，不加入 `goshRoutes`。
3. 检查路线是否在脚本扫描范围内。脚下方块须在 [patrol_floor](../packs/gosh_enemy/data/gosh_enemy/tags/blocks/patrol_floor.json) 内，脚部和头部须满足 [patrol_clear](../packs/gosh_enemy/data/gosh_enemy/tags/blocks/patrol_clear.json)。打开的铁活板门不能作为支撑。新增高台还要配置交战限位。
4. 同步点位与脚本后，在独立副本重开任务，检查往返、遇敌暂停和脱战恢复。日志中的 `[GOSH] blocked` 表示路线受阻，`[RS06]` 对应广告牌哨兵，`[GOSH glass]` 对应玻璃记录。单点白盒试刷不会自动获得正式路线。
