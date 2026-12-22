# GOSH 服务端脚本

适用于 Minecraft Java 1.20.1、Forge 47.4.29。当前实例使用 KubeJS 2001.6.5-build.26、TaCZ 1.2.0-hotfix2 和 TacZ: NPCs 2.1.0。

## 安装

把需要的文件复制到游戏实例的 `kubejs/server_scripts/`。该目录由实例内所有存档共用。首次安装或新增命令后退回主菜单再进入存档。修改已有脚本可执行 `/reload`，在实例的 `logs/kubejs/server.log` 中检查脚本加载和报错。替换模组文件需完全重启游戏。

| 脚本 | 作用 | 配套内容 |
|---|---|---|
| [gosh_patrol.js](server_scripts/gosh_patrol.js) | 场景一普通路线、便利店环线、高台限位及索敌 | [Enemy](../packs/gosh_enemy/README.md#哨兵视野) 和 [Spawn](../packs/gosh_spawn/README.md#配置点位) |
| [gosh_rs06.js](server_scripts/gosh_rs06.js) | 广告牌哨兵单独巡逻，交战时限制在平台内 | 同上，另需正确安装 NPC 模板和[枪械补丁](../compat/tacznpcs-rs01/README.md) |
| [gosh_restore.js](server_scripts/gosh_restore.js) | 记录 TaCZ 子弹击碎的玻璃，按需恢复 | 可在安装 TaCZ 和 KubeJS 的任意存档单独使用。自动重开由 [Chapter](../packs/gosh_chapter/README.md#重开与个人重生点) 调用 |

## 玻璃记录与恢复

脚本通过 `TimelessGunEvents.ammoHitBlock` 读取命中前的材质和属性。仅处理 `forge:glass` 和 `forge:glass_panes`，在服务器 tick 确认原位变为空气或含水玻璃留下的水源后才记账。玩家和 NPC 的 TaCZ 子弹均可触发。普通挖掘、创世神编辑和未击碎的命中不会单独创建记录。

记录随当前存档的 `server.persistentData` 保存，键名为 `gosh_glass_v1`，同一存档按维度和坐标区分。修改存档名无需修改脚本。复制整个存档会带上当时已有的记录，此后两个副本独立保存。

以下命令需要权限等级 2。恢复和清空针对当前存档的所有维度。

| 命令 | 用法 |
|---|---|
| `/goshrestore status` | 查看待恢复点数 |
| `/goshrestore restore` | 只在原位仍为空气或预期水源时补回玻璃。已被其他方块占用的记录会跳过并移除。未加载或恢复失败的记录保留，靠近后再次执行 |
| `/goshrestore clear` | 删除全部待恢复记录，保持地图原状。用于决定永久保留缺口时 |

改建前建议先恢复旧记录，再用创世神拆窗。如果直接把已击碎的位置改成空门洞，脚本无法区分门洞和弹孔。需要保留这些缺口时，先确认其他破损也可以放弃，再清空记录。

## 调整巡逻视野和反应时间

在目标存档的 `datapacks/gosh_enemy/data/gosh_enemy/functions/config/enemy_stats.mcfunction` 中修改数值。保存后执行 `/reload`，再用 `/function gosh_enemy:api/stats` 查看生效值和加载错误。字段范围见 [Enemy 数值配置](../packs/gosh_enemy/README.md#统一调整敌人数值)。

两个巡逻脚本通过 `gosh_enemy:api/route_sight` 读取视野。普通巡逻点共用 `global.patrol_sight`，包括带路线的 RS-01。RS-05 和 RS-06 分别使用各自的 `sight`。路线数组不含警戒半径，当前脚本不提供 `/goshsight` 指令。

Enemy 数据包按兵种的 `reaction_ticks` 控制从发现玩家到允许战斗的等待时间。普通巡逻脚本用 `gosh.en.visible` 补充视线判定，按 `gosh.en.walk` 切换巡逻状态。广告牌脚本读取 `NoAI`，进入战斗后才选取目标。RS-06 未过线时的近身发现范围由 `actors.RS-06.close_sight` 控制，近身接敌不会记为过线。

## 新增巡逻路线

1. 在 [Spawn 点位配置](../packs/gosh_spawn/README.md#配置点位) 中给正式普通点分配唯一的 `patrol:"gosh.path.<点位 id>"`。每条路线对应一个成员，多人巡逻应拆成不同点位。
2. 在 `gosh_patrol.js` 的 `goshRoutes` 中填写六项 `[点位 id, 脚底 X, 脚底 Y, 脚底 Z, X 位移, Z 位移]`。直线只填一个非零位移。例如 `["s1a_coyote",0.5,0,-417.5,0,-7]` 沿 Z 轴负方向走 7 格再折返。便利店 `s1a_double` 的拐点由 `goshShopLoop` 定义。广告牌路线由 `gosh_rs06.js` 单独处理，不加入 `goshRoutes`。
3. 检查路线是否在脚本扫描范围内。脚下方块须在 [patrol_floor](../packs/gosh_enemy/data/gosh_enemy/tags/blocks/patrol_floor.json) 内，脚部和头部须满足 [patrol_clear](../packs/gosh_enemy/data/gosh_enemy/tags/blocks/patrol_clear.json)。打开的铁活板门不能作为支撑。新增高台还要配置交战限位。
4. 同步点位与脚本后，在独立副本重开任务，检查往返、遇敌暂停和脱战恢复。日志中的 `[GOSH] blocked` 表示路线受阻，`[RS06]` 对应广告牌哨兵，`[GOSH glass]` 对应玻璃记录。单点白盒试刷不会自动获得正式路线。
