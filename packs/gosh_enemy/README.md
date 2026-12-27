# gosh_enemy · 1.3 敌人管理与白盒测试

单人主世界，Minecraft Java 1.20.1、Forge 47.4.29、TaCZ 1.2.0-hotfix2（默认内容包）、TacZ: NPCs 2.1.0。安装前确认本目录包含 `pack.mcmeta` 和 `data/`。将 [gosh_core](../gosh_core/) 和完整的 `gosh_enemy` 目录放入独立测试存档的 `datapacks/`。注册时必需 `gosh_core`，可选依赖为 `gosh_chapter`（未检验）、`gosh_alarm`、`gosh_radio` 和 `gosh_loadout`。代码待实机验收，场地由测试者搭建。只初始化白盒 A/B。正式关卡由 [Spawn](../gosh_spawn/README.md) 调用本包的通用接口。

## 统一调整敌人数值

只改 [enemy_stats.mcfunction](data/gosh_enemy/functions/config/enemy_stats.mcfunction) 中各行末尾的数值。文件按全局、RS-01～RS-15、五种白盒兵种分区，注释列出单位和有效范围。正式点、增援、调试面板共用这份配置。

1. 首次部署时把完整的 `gosh_enemy` 放入独立测试存档。将场景一的[巡逻脚本](../../kubejs/server_scripts/gosh_patrol.js)、[广告牌哨兵脚本](../../kubejs/server_scripts/gosh_rs06.js)和两个场景共用的[增援追击脚本](../../kubejs/server_scripts/gosh_reinforce.js)一起更新到实例的 `kubejs/server_scripts/`。
2. 修改存档实际加载的配置文件并保存。如果编辑的是仓库源码，先把文件同步到测试副本的相同位置。保留原有的 `d`、`b` 后缀和命令路径。
3. 执行 `/reload`，完成后用 `/function gosh_enemy:api/stats` 查看全局设置、当前缓存难度、各角色计算值和加载错误。该命令不刷怪，也不需要准备协议参数。它显示数据包计算的结果，无法判断游戏是否安装了配套 JAR。

例如，将烟哨的 `hp` 行末尾改成 `12d`，将全局 `hp_multiplier` 改成 `1.5d`，新生成的烟哨就有 18 点生命。只想调整烟哨时，保持全局倍率为 `1.0d`。

| 配置项 | 生效规则 |
|---|---|
| `hp`、`speed` | 分别乘以 `hp_multiplier`、`speed_multiplier`，生命保留三位小数，移速保留五位。倍率和全局追踪距离保留两位。锁速岗位仍遵守岗位规则 |
| `ammo`、`chamber` | 分别设置弹匣计数和膛内子弹。空枪需同时设置为 `0`、`0b`。数据包不读取枪械内容包容量，请按实际枪型填写 |
| `follow`、`route_follow` | 非零 `follow` 对该身份的所有来源优先。为零时，RS-05 巡逻点与带 `watch_z` 的 RS-06 正式点优先取各自的 `route_follow`。其余普通点和增援分别继承 `follow_normal`、`follow_reinforce` |
| `sight`、`patrol_sight`、`alert_sight`、`high_sight`、`high_alert_sight`、`ambush_sight` | 整数 1～128 格。分别控制常态固定哨、常态巡逻、普通成员战斗和搜索、普通高点常态、高点战斗和搜索、26 号暗哨的[主动发现范围](#哨兵视野)。RS-05 和 RS-06 的专属点位另读角色配置 |
| `reaction_ticks` | 全部 15 个正式编号在真实战场（scene 3）的正式点位成员连续发现玩家后等待 0～200 个游戏刻再进入战斗。20 刻约 1 秒，0 立即。失去目标或重载会清除等待进度，已在战斗中不重复等待。受击和战斗警戒跳过等待，搜索时减半并向上取整。首枪仍受模组影响。增援、白盒和调试场景不使用此机制 |
| `actors.RS-06.close_sight` | 广告牌常态且未过线时的近身范围，整数 0～128 格，默认 8，0 关闭。实际范围不超过该角色视野，仍检查遮挡和反应时间 |
| `cap_normal`、`cap_alarm` | 默认普通人数上限为 50，含增援总上限为 70，均计入预留。仅当正式 1A 沿用旧值 12 / 15 时才临时扩为 24 / 27。重载校验和生成使用[同一套上限](data/gosh_enemy/functions/internal/capacity.mcfunction)。自定义上限仍按实际值检查，不移除已有成员 |

**重载不会给在场敌人回血、补弹或改写其移速与追踪属性。** 调试面板和 `api/tune/*` 临时调整最终值，不重复乘倍率。重载或重新启用时清除临时值，旧存档中的调参也会被文件设置替换。需要保留的旧调整请先写入文件。

加载时整份配置一起生效。缺项、类型或数值错误、倍率换算后越界、人数上限与已有占用或预留冲突时，沿用上一次有效配置。首次加载失败且没有可用记录时保持待机。查看 `api/stats` 或 `api/status` 中的错误，修正后重新执行 `/reload`。若整个配置函数无法解析，请在游戏日志中查看具体行。包内私有存储 `gosh_enemy:config` 的 `active` 保存最近有效值，`issue` 保存当前错误。

### 难度倍率

难度档位来自 [Loadout](../gosh_loadout/README.md) 的当前选择。Enemy 每 5 tick 通过可选公开标签 `#gosh_enemy:call/loadout/set_difficulty` 调用 `gosh_loadout:api/set_difficulty` 的查询接口，并将结果缓存到运行时。未安装或未启用 Loadout、查询失败时按普通档处理。

| 档位 | 生命字段与默认值 | 移速字段与默认值 |
| :--- | :--- | :--- |
| 简单（tier 1） | `difficulty_easy_hp`，`0.85d` | `difficulty_easy_speed`，`0.9d` |
| 普通（tier 2） | `difficulty_normal_hp`，`1.0d` | `difficulty_normal_speed`，`1.0d` |
| 困难（tier 3） | `difficulty_hard_hp`，`1.25d` | `difficulty_hard_speed`，`1.1d` |

六个字段均为 0.01～10 的两位小数，在新生成正式敌人（点位成员和正式增援）时与基础 HP、移速相乘；白盒、已生成成员和其他战斗参数不受影响。`/function gosh_enemy:api/stats` 会显示当前缓存的难度档位和两个百分比。普通档下 T1 为 17 HP；困难档下为 21.25 HP。按当前枪械数据，M9A4 配 Wraith 的首段爆头为 15，普通档也无法对 T1 一枪爆头；AK47 首段爆头为 18，普通档可一枪爆头，困难档不可。

### 枪械战斗参数

**首次部署需要同时更新敌人包和[枪械参数补丁](../../compat/tacznpcs-rs01/README.md)并重启游戏。** 从旧配置升级时，把自定义值填入新版文件，保留新增的全局参数、六个难度字段及每个角色的七个枪械字段。之后只改配置并执行 `/reload` 即可。普通点、增援和白盒兵种按身份分别取值，同一枪型也可使用不同数值。

| 角色字段 | 默认值与范围 | 作用 |
|---|---|---|
| `damage_multiplier` | 默认 `1.0d`，0～10 | 与全局同名倍率相乘，作用于 TaCZ 子弹的基础伤害。保留原有距离衰减、爆头及护甲结算。其他伤害脚本仍可能改变最终扣血 |
| `shot_interval` | 默认 `0`，整数 0～200 tick | 成功开火后的最短间隔，跨组也生效。0 仅保留武器自身限制，不能绕过射速、拉栓和换弹 |
| `burst_count` | 默认 `0`，整数 0～100 | 每组成功开火次数。0 沿用 NPC 原有选择。一次霰弹射击只扣一次，空枪和冷却不扣次数 |
| `burst_delay` | 默认 `0`，整数 0～400 tick | 从本组最后一次开火到下组首次开火的目标间隔。0 使用原有 AI 组间停顿。与单发冷却同时计时，等待较晚结束的一项 |
| `post_reload_delay` | 默认 `5`，整数 -1～400 刻 | 面板显示「换弹后」。服务端换弹完成后等待的时间，5 刻约 0.25 秒。填 -1 沿用原版随机延迟，0 不额外等待。独立于间隔倍率和发现反应时间，仍受武器冷却、上膛和视线限制 |
| `accuracy` | 默认 `-1`，整数 -1～100 | -1 保留模组原值并忽略全局加成。0～100 控制额外瞄准偏移，数值越高偏移越小。100 仍受枪械原生散布影响 |
| `reload_speed` | 默认 `1.0d`，0.1～10 | 与全局 `reload_multiplier` 相乘。2 表示服务端以两倍速度推进换弹，客户端动画与声音可能不同步 |

全局伤害倍率默认 `0.5d`，换弹和间隔倍率默认均为 `1.0d`。输入倍率保留两位小数，伤害与换弹的全局值、角色值和乘积都要在各自的范围内。全局 `interval_multiplier` 允许 0.1～10，作用于指定的单发间隔、指定的组间间隔和 AI 默认组间停顿。非零间隔四舍五入到整 tick，最小 1 tick。全局 `accuracy_bonus` 默认 0，允许整数 -100～100，叠加后限制到 0～100。额外偏移在俯仰和水平角组成的圆盘内随机选取，最大半径为 `(100 - 最终精准度) × 0.12°`。精准度没有固定命中率含义。

例如，给 RS-01 设 `shot_interval = 6`、`burst_count = 3`、`burst_delay = 20`，间隔倍率保持 1。在每秒 20 tick、持续可见且枪械允许的情况下，目标节奏是每组 3 发，组内至少间隔 0.3 秒，组间停顿 1 秒。实际编辑时只替换原命令末尾的数字。

重载后，下一发子弹使用新伤害和精准度，下一次成功射击设置新的单发冷却，下一组使用新的连射次数，组间停顿在每组结束时计算。换弹后等待在下一次换弹结束时取值。已生成的子弹、已开始的冷却和换弹、当前组的剩余发数均保留。卸载区块中的成员在重新载入并恢复管理时更新。升级前的成员按场景账本中的成员号和 UUID 恢复身份，无法匹配时不推测枪型对应的兵种。

敌人包以实体计分板向补丁提供数值。`gosh.en.kind` 保存身份序号，`gosh.en.rev` 用于识别需要更新的成员。`gosh.en.dmg` 和 `gosh.en.reload` 使用万分比，`gosh.en.pace` 使用百分比，`gosh.en.shot`、`gosh.en.burst`、`gosh.en.delay`、`gosh.en.post`、`gosh.en.aim` 保存计算后的整数。日常调参只改配置文件。

## 安装和身份

原有场景一巡逻需安装 [KubeJS 服务端脚本](../../kubejs/README.md)。新增地面点、地面增援和货仓巡逻已由数据包驱动。

**NPC 配置随仓提供。** 退出游戏，将 [tacznpc_loadouts.json](../../compat/tacznpcs-rs01/config/tacznpc_loadouts.json) 和 [tacznpc_factions.json](../../compat/tacznpcs-rs01/config/tacznpc_factions.json) 放到当前实例的 `config/`。已有自定义配置时按[安装说明](../../compat/tacznpcs-rs01/README.md#安装-npc-配置)合并。装好配置和补丁后重启客户端。

**枪械参数与首次开火（仓库补丁待实测）**。关闭游戏，把原 TacZ: NPCs 备份到 `mods/` 之外，再用[枪械参数版 JAR](../../compat/tacznpcs-rs01/tacznpcs-2.1.0-1.20.1.jar)替换同名文件并重启。该版本已包含首次开火、计时和固定烟哨换弹躲避修复，只安装一份。旧版文件名相同，请按[补丁说明](../../compat/tacznpcs-rs01/README.md)核对 SHA-256。

本包生成的普通点敌人、增援和白盒测试敌人均带有 `gosh.en.owned` 标签。安装补丁后，已装弹的敌人首次遇敌可直接瞄准开火，打空后仍需换弹。

场景一实测使用了另一版同名补丁。实测版只在首个射击刻检查膛内子弹，并把换弹避让修正扩展到定岗巡逻兵。仓库版也检查弹匣余量，换弹避让修正仅覆盖固定烟哨。请按补丁哈希区分版本，不能用实测版的结果替代仓库版验收。

在独立测试副本用 `/function gosh_enemy:api/rs01function` 录点后单点新刷，观察烟哨能否跳过首次换弹，以及打空后能否换弹续射。单点只验证枪械行为。验证主动发现时，请在未警戒的正式片区用生存模式进入无遮挡的视野范围，再退到范围外。两种普通点共用烟哨标签，只有正式点额外启用[哨兵视野](#哨兵视野)。

白盒五套均与 `gosh_raiders` 同阵营，敌对 `players`、`gosh_civilians`、`villagers`。白盒的 `smg / heavy / lt / boss` 均复用已验证的 `gosh_raider_sentry` 模板（随仓模板穿戴皮革头盔与胸甲，实测 TTK 时需留意护甲减伤）并在生成后改写装备与属性。保留本地伤害脚本。

| test_role | 主手 | 普通掉落 |
|---|---|---|
| sentry | glock_17 | 9mm |
| smg | hk_mp5a5 | 9mm |
| heavy | m870 | 12g |
| lt | ak47 | 762x39 |
| boss | rhino357 | 空表，357mag 不在三种整备掉落内 |

普通点与波次槽各选一个 `test_role` 或 `actor_id`。正式角色基线见[第一章敌人大全](../../docs/第一章/08-第一章敌人大全.md)。包内注册表 `gosh_enemy:internal/identity/catalog` 保留身份、枪型、配件和掉落，数值由[统一配置](#统一调整敌人数值)提供。M9A4 和 M870 的正式初始计数与本地默认内容表有差异，正式接入时需复核。

`gosh_enemy:state installed_templates` 是管理员确认的名单，数据包无法读取客户端 JSON。默认只有五套白盒。未登记的模板返回 `missing_template`，编号错误返回 `invalid_actor`。确认实例已安装相应的正式模板并重启后再登记：仅 RS-01 用 `/function gosh_enemy:api/test/register_rs01`，RS-01～RS-05 用 `/function gosh_enemy:api/test/register_rs01_05`，RS-06～RS-15 用 `/function gosh_enemy:api/test/register_rs06_15`，全部 15 套已装齐时可用 `/function gosh_enemy:api/test/register_actors`。登记不能代替安装；模组实际缺模板时，刷怪可能返回 `init_failed`。

## 启停与面板

### RS-01～RS-15 正式角色入口

面板可选 RS-01～RS-15。也可通过 `api/rs01function`～`api/rs15function` 打开指定角色的测试面板。以下举前五个入口为例，完整角色配置见[第一章敌人大全](../../docs/第一章/08-第一章敌人大全.md)。

| 入口 | 角色 | 模板 | 默认站位 | 主手 |
| :--- | :--- | :--- | :--- | :--- |
| `/function gosh_enemy:api/rs01function` | RS-01 烟哨 | `rs_01_smoke` | `guard` | `tacz:m9a4` |
| `/function gosh_enemy:api/rs02function` | RS-02 酒鬼 | `rs_02_rye` | `guard` | `tacz:m870` |
| `/function gosh_enemy:api/rs03function` | RS-03 巡逻仔 | `rs_03_coyote` | `roam` | `tacz:hk_mp5a5` |
| `/function gosh_enemy:api/rs04function` | RS-04 双管 | `rs_04_double` | `hold` | `tacz:m870` |
| `/function gosh_enemy:api/rs05function` | RS-05 无线电手 | `rs_05_static` | `hold` | `tacz:m9a4` |

这些入口默认使用 `test_a/main/p1`，待应用的增援三槽均为当前角色，可在面板中改选站位。角色选择、生成和剧情行为分别验收，特殊行为的接入见[敌人模块设计](../../docs/09-敌人模块设计.md)。

RS-01～RS-15 的皮肤由存档根目录的 `resources.zip` 自动加载。皮肤 ID 为 `gosh:entity/enemy/<模板名>.png`。实例 `config/tacznpc_loadouts.json` 的对应模板须将 `skin[0].id` 指向该 ID，设置 `slim:false`。修改模板配置后重启客户端。

#### 正式角色验收步骤

1. 确认测试副本的 `resources.zip` 与 `level.dat` 同级。若只复制了数据包，按[升级说明](../../saves/README.md#更新地图资源)补上地图资源。核对待测模板与同名皮肤的绑定。
2. 将更新后的 `gosh_enemy` 数据包同步到实际测试存档，进入后执行 `/reload`；确认无加载错误，`/function gosh_enemy:api/status` 返回 active。
3. 用本节对应的登记函数登记已安装的模板。用 `/data get storage gosh_enemy:state installed_templates` 核对名单，重复登记不得产生重复条目。
4. 用面板的 RS 按钮或 `api/rs01function`～`api/rs15function` 选角色，录点后点「单点」。检查新 NPC 的皮肤、名称、HP、枪械和录点时选择的站位。已生成的旧 NPC 不会随数据包重载重新创建。
5. 回归：`/function gosh_enemy:api/debug` 的哨兵与任一白盒兵种仍可选中生成；连续 `/reload` 两次后 `installed_templates` 不变；配置中未安装的模板不要预登记；直接试刷未登记模板应返回 `missing_template`。

第一次布置敌人可先看[敌人调试面板使用教程](../../docs/10-敌人调试面板使用教程.md)，按面板顺序查找按钮、点号复用规则和必需名额示例。

```mcfunction
/reload
/function gosh_core:api/status
/function gosh_enemy:api/status
/function gosh_enemy:api/debug
```

默认 `active`，缺总管为 `missing_core`。管理员可用 `api/disable`、`api/enable` 保存启停偏好。停用阻止新业务，保留已有 NPC 和账本，仍检查死亡与过期。若要撤走敌人，先清场。

更新存档中的数据包后执行 `/reload`，等重载完成再执行 `/function gosh_enemy:api/debug`。确认新面板首行有「敌人 1.3 · 落点直生」，再按[单点试刷步骤](../../docs/09-敌人模块设计.md#2-聊天栏调试面板function-gosh_enemyapidebug)检查敌人首次出现的位置。

面板用 `/trigger gosh_en`。选 A 或 B 和片区。站在两角依次点「角一」「角二」，按整格取小端包含、大端排除，冲突仍保存并返回 `conflicts`。站在触发位置点「中心」。选点号、身份、必需性、岗位后点「录点」，另在可站立处录 west、east。为各槽选好身份和岗位，依次写槽，再点「应用编组」。清普通只删本轮未用点，清入口不动实体。调参影响后续生成。点「下轮停用 / 恢复刷怪」可单独停用或恢复所选普通点（`pause:1b` 预约下轮停用，`pause:2b` 生效停用）：生效后名额预留与 `validate_scene` 均跳过该点（必需岗被停用则报 `missing_required`），`spawn_point` 返回 `reason:"paused"`，重录该点会保留停用状态。

- `guard` 默认站定，受伤或本区响应后恢复移速。`hold` 始终锁速，仍可能被推开。`roam` 正常移动，超出栓绳距离会拉回触发中心。正式增援接到[追击任务](#增援追击)后不受这项回拉限制。白盒增援保留原来的入场朝向和游走引导。
- 归属每次按脚下坐标和维度重算。每 5 tick 检查一次进球边沿，距离按 1/32 格计算。跨区重叠返回 `ambiguous_zone`。选区与显式生成不会改变玩家归属。
- 默认 `test_a/main`、`test_b/main` 中心为 (180,0,0)、(280,0,0)，各有 p1、p2 和双入口。**Y 是脚底高度**。请先手搭平台或按实际高度重录，生成前加载目标区块。
- 白盒的进球触发、录点、单点和整区生成只作用于 A/B。临时调参按身份或全局生效，正式关卡共用这些数值。

在测试场景可用「重置轮次 → 确认重置」让所选场景清场并回到第 1 轮，录好的配置不变。面板归回第 1 轮后，调用 `begin_round` 须带查询返回的负 `clear_epoch`；当前它不会比较非负清场代号，不能把普通清场后的旧请求过滤交给它。

## 哨兵视野

### 供无线电读取的交战状态

[api/query_radio](data/gosh_enemy/functions/api/query_radio.mcfunction) 接收 `packet.context`。激活且当前战区凭据吻合时返回 `ok:1b`，仅在条件成立时附带 `combat`（战斗警戒）、`contact`（本刻已确认目击）、`guards`（有常驻岗哨）和 `cleaner`（清洁工存活）。[无线电包](../gosh_radio/README.md)通过 `#gosh_radio:call/enemy` 读取。查询不会修改 NPC、刷新警戒或触发增援。

### 片区警戒阶段

地面普通巡逻和普通固定哨共用下表。高点沿用相同的视角和反应时间，距离见[哨兵视野](#哨兵视野)。距离按三维直线计算，水平视角为左右合计。20 游戏刻约为 1 秒。

| 阶段 | 默认视距 | 水平视角 | 首次确认目标 | 何时切换 |
|---|---|---|---|---|
| 常态 | 16 格 | 120° | 等待角色的 `reaction_ticks` | 当前片区收到有效警报后进入战斗警戒 |
| 战斗警戒 | 24 格 | 180° | 立即 | 每次确认目击都重置为 400 刻。连续 20 秒无人确认目击后转为搜索 |
| 搜索 | 24 格 | 150° | 等待原时长的一半，奇数向上取整 | 确认目击或再次报警即回到战斗警戒。300 刻（15 秒）内一直没有确认目击或新警报则恢复常态 |

**躲开所有守卫的视线约 35 秒后，普通地面成员恢复 16 格视距，高点恢复 24 格。** 从最后一次确认目击或有效报警算起。只要本区有一名常驻敌人通过视角、距离、遮挡检查并获准接战，就能刷新战斗计时。隔墙追击、单纯受击和巡逻暂挂都不能代替目击。增援不参与续时。搜索时未接敌的巡逻员继续走原路线，固定哨按岗位行动，守卫不会自动获得玩家坐标。

[片区计时](data/gosh_enemy/functions/internal/alert/tick.mcfunction)与[声光警报](../gosh_alarm/README.md#报警后会发生什么)分别运行。续时本身不会延长红条、重放警报声或额外派兵。切换片区会清掉旧计时。`/reload` 保留当前阶段和剩余刻数，旧版永久警戒首次加载时转为一轮战斗警戒。

- `/function gosh_enemy:api/status` 在敌人包启用后分行显示地面和高点的常态、战斗与搜索基础视距，均为断电折算前的值。身处起始小屋等尚未激活战斗片区的地方时，会提示「当前无活动片区」。激活后显示片区和警戒阶段，战斗与搜索期间另显示剩余游戏刻。鼠标悬停在「已启用」上可查看完整登记信息。
- `/function gosh_enemy:api/stats` 显示配置视距。`/function gosh_alarm:api/status` 显示声光警报还剩多久。

### 正式巡逻点

[Spawn 点位配置](../gosh_spawn/README.md#配置点位)传入 `patrol` 时，Enemy 为成员添加 `gosh.en.patrol` 和路线标签。下表是主动发现半径，不控制生成距离或枪械射程。

| 成员 | 半径配置 | 特殊规则 |
|---|---|---|
| 普通巡逻点 | 常态 `global.patrol_sight`，战斗和搜索 `global.alert_sight` | 包括带路线的 RS-01 |
| 普通固定哨 | 常态 `global.sight`，战斗和搜索 `global.alert_sight` | 常态可有角色覆盖值 |
| [普通高点](data/gosh_enemy/functions/internal/sight/high.mcfunction) | 常态 `global.high_sight`，战斗和搜索 `global.high_alert_sight` | 默认 24 / 32 / 32 格。主仓断电时为 18 / 24 / 24 格。原生追踪距离至少 32 格 |
| RS-05 无线电手 | `actors.RS-05.sight` | 东西屋顶两个点各阶段均为 32 格 |
| RS-06 广告牌哨兵 | `actors.RS-06.sight` | 常态未越线时只在 8 格内主动发现玩家。越过 `watch_z` 后视距为 128 格，退回公路仍保留。战斗和搜索期间即使没越线也临时使用 128 格 |
| 26 号暗哨 | `global.ambush_sight` | 各阶段 8 格，断电后 7 格，仍要透过窄缝目视 |

RS-06 使用带 MK5HD 瞄具的 M700，旧模板手持 MP5 时由生成流程替换。掉落表使用 [30-06 弹药](data/gosh_enemy/loot_tables/ammo/30_06.json)。[广告牌脚本](../../kubejs/server_scripts/gosh_rs06.js)让他面向加油站横移，在两端停留时保持朝向。接敌后由模组瞄准，`hold` 继续限制移动。正式点的 `route_follow` 也设为 128 格。修改配置后，`/reload` 会更新视距。已在场的哨兵保留原追踪距离，重试 CP-10 重新生成后两项距离才会一起更新。

- [过线记录](data/gosh_enemy/functions/internal/sight/crossing.mcfunction)只在玩家实际越线时写入，警报和受击都不会写入。若玩家一直没越线，搜索结束就恢复近身限制。角色被攻击仍可反击。[Alarm](../gosh_alarm/README.md) 另行累计目击暴露值。
- [栏杆判定](data/gosh_enemy/predicates/spider_rail.json)仅对 `gosh.en.spider` 和本岗前方的东西向[框架栏杆](data/gosh_enemy/tags/blocks/spider_rail.json)生效。视线越过栏杆上沿后，继续检查栏杆外侧的其他方块。栏杆本体、墙面和其他哨位的遮挡照常生效。

分拣猫道、主仓西高廊和天桥的守卫会靠栏俯视，铁栏本体、墙面、玻璃仍能挡住视线。普通固定哨间歇转头，巡逻兵在端点停留时扫视。实际目击按转动后的方向判定。死亡时取消尚未打出的近战，已发射的子弹保持原判定。详见[巡逻脚本](../../kubejs/README.md#站岗与高点)。

`guard` 和 `hold` 限制模组原生移动。非战斗时脚本可沿路线分步移动，接敌时交给 TaCZ NPC。战斗警戒期间未接敌的巡逻员继续移动。丢失目标 20 刻后，数据包巡逻员会从当前位置走向上次未到达的路点。原有 KubeJS 巡逻员如果离脱队位置超过 2 格，会先保留模组 AI，每 10 刻再检查一次。

场景一原有路线继续使用 [KubeJS 脚本](../../kubejs/README.md)，广告牌哨兵单独处理。场景一编辑器新增的地上、地下路线（含 49 号环线和 50 号往返线）及货仓路线由[路线调度](data/gosh_enemy/functions/internal/route/tick.mcfunction)按 `gosh.path.<点位 id>` 分配，每刻前进约 0.1 格，转角和端点短暂停留。地面、脚部或头部通行检查失败时停步。

[电工](data/gosh_enemy/functions/internal/entity/switch.mcfunction)在 2A 断电时改走北门，经变压器旁的通道到配电箱外侧。进出时会检查[北门右扇](data/gosh_enemy/functions/internal/entity/switch_door.mcfunction)，遇到关门就一起打开上下两半。左扇保持原状，门洞被其他方块堵住时停步。交战时暂停，合闸后原路回屋。站位见[货仓点位表](../../docs/第一章/scene2-points.md)。

防爆闸室的 26 号暗哨使用 `hold`，留在掩体内透过窄缝观察 C4 点。片区警报不会解除他的移动限制。C4 中心距他约 6.42 格，[断电视距](data/gosh_enemy/functions/internal/sight/dark.mcfunction)仅对 `gosh.en.ambush` 按原值的 7/8 向下取整（默认 8 格降至 7 格），其他主仓敌人按 3/4 计算，地面常态默认由 16 格降到 12 格，高点常态由 24 格降到 18 格。目视仍须通过朝向、距离和遮挡检查。

### 视野调参范围

`api/tune/sight` 仅调整常态固定哨，无法覆盖巡逻、战斗与搜索的视距，也不会改变 26 号暗哨的专属范围。

距离允许整数 1～128。省略 `actor_id` 调共同默认值。单独指定烟哨 RS-01 或门岗 RS-10 时，优先应用该角色的覆盖值。省略 `distance` 查询，传 `reset:1b` 恢复对应文件值。角色的文件值为 0 时继承当前共同默认值。临时设置保存在 `tuning.sight` 和 `tuning.actor_overrides`，对现存哨兵下一 tick 生效。

```mcfunction
/data modify storage gosh_protocol:call packet set value {actor_id:"RS-01",distance:10}
/function gosh_enemy:api/tune/sight
/data get storage gosh_protocol:call result
/data remove storage gosh_protocol:call result
```

所有正式普通点共用[目击判定](data/gosh_enemy/functions/internal/sight/sample.mcfunction)。玩家需处于[当前阶段的视角](data/gosh_enemy/functions/internal/sight/cone.mcfunction)内，距离不超过 2.5 格时也可以从背后被发现。两种情况都要满足发现距离和视线要求。视线从敌人眼睛向玩家眼睛每 1/4 格检查一次，除广告牌哨兵和[高廊指定栏杆内侧的空隙](data/gosh_enemy/predicates/catwalk_rail.json)外，[可穿过的方块](data/gosh_enemy/tags/blocks/sight_clear.json)按整格判定。

受击反击和已有战斗目标可以保持 AI 开启，目击计时仍按实际视线计算。白盒和增援由模组管理。枪声识别见[警报包](../gosh_alarm/README.md#枪声怎么识别)。

## 增援追击

**警报拉响时就请求派兵。** 正式增援的入口和最终落脚点都要离玩家超过 12 格。入口太近、被堵或未加载时会尝试备用入口。这个限制只管出生，增援出发后可以靠近玩家。派兵次数和断电限制见[警报包](../gosh_alarm/README.md#报警后会发生什么)。

- **范围和移动**。两个场景的四个片区都使用[增援追击脚本](../../kubejs/server_scripts/gosh_reinforce.js)。默认 `follow_reinforce` 为 128 格。每 5 刻（正常约 0.25 秒）按增援自身的追踪属性查找范围内最近的存活玩家，忽略创造和旁观模式。目标移动后会跟着改道。目标离开范围后停止引导，重新进入可继续追击。
- **绕路和接敌**。看不见玩家时只向当前位置寻路。能看见时才把玩家设为攻击目标，24 格内的近距离交战交由模组控制。实际开火、躲避和通路受模组与地形限制。脚本不会传送增援、穿墙或替它开门。
- **适用对象**。[出发检查](data/gosh_enemy/functions/internal/wave/advance.mcfunction)只给本轮本区的可移动正式增援加 `gosh.en.pursue`。增援中的 `guard` 出发时解锁，`hold`、常驻守卫和白盒不参与。1A 第三人仍错开 18 刻出发。红条消失、常驻守卫解除警戒或经过 30 秒都不会结束追击，切区或重试按已有规则清退旧成员。
- **部署和复测**。重载后已在场的增援保留原追踪属性。验证新距离时，请在独立测试副本重试检查点，重新引发警报，换掩体后观察增援是否改道。可用 `/function gosh_enemy:api/stats` 核对配置，用 `/function gosh_alarm:api/status` 区分未派兵和已派兵但无法接近。

## 清洁工伏击

**RS-09 独立行动。** 正常抵达货仓就出发，经过东装卸口，沿东侧过道绕到防爆前室，穿过伪装门后等候。C4 成功炸开防爆门才出击。提前击杀可以阻止伏击。出发和出击都不依赖供电或警报。实际开火交给 TacZ NPCs，实机效果待验收。

- **身份与装备**。需登记 `rs_09_bleach`。使用普通生成流程核验模板、难度、血量、弹药、枪械参数和掉落。货仓专属成员的 M9A4 装 Wraith 消音器。独立成员号和死亡乘客只用于这一名清洁工，普通单点测试不启动剧情。
- **速度**。[数值配置](data/gosh_enemy/functions/config/enemy_stats.mcfunction)通过校验时，取 15 个正式角色乘过全局倍率后的最高移速，生成时再乘本局难度倍率。测试角色不参与。只有入场赶路时借用最高移速并叠加迅捷 V。到达暗室时清除迅捷，恢复 RS-09 自身配置乘过本局难度倍率的移速。直接跳到暗室、爆破出门和后续追击都用本人移速。旧版已潜伏或已出击的清洁工会在下次检查时恢复一次。
- **路线与射击**。[服务端脚本](../../kubejs/server_scripts/gosh_bleach.js)读取实际移速，验明门已开才通过。赶路和潜伏期间关闭自主寻敌，仍可被击杀。爆破触发出击后，进入第 10 段立即恢复 AI。在 8 格内看见玩家就能还击，即便还在暗室里。离开门洞后再收门，失去视线则沿路线绕出并寻路追赶。详见[点位与门体](../../docs/第一章/scene2-points.md#清洁工入场和暗室)。
- **现场归属**。`gosh.en.bleach` 标记剧情成员，使用独立场景编号 4。它不在 `field.members`、普通点、增援波次或目击统计里。换片区时保留，换访问号或结束任务时清理。赶路期间临时加载沿途区块，到达、死亡或清退时只释放本包申请成功的区块。 通道堵塞或漏装脚本时，约 30 秒后也会释放区块，不会把清洁工传送到终点。

[api/bleach](data/gosh_enemy/functions/api/bleach.mcfunction) 接收 Chapter 经 `#gosh_chapter:call/enemy/bleach` 送来的 `gosh_protocol:call packet`。请求带 `from:"gosh_chapter"`。下表只列此角色专用字段。

| 请求 | 处理和回执 |
|---|---|
| `action:"sync"` | 用 `key:{run_id,visit}` 识别同一次货仓访问，`stage` 为 30、40 或 50。`hidden` 表示直接潜伏，`start` 中的重试记录优先。`breached` 表示已爆破。返回 `doors.east`、`doors.secret`，仅明确为真时开门 |
| 同步时附 `capture:1b` | 返回一次 `snapshot`，包含实际 `pos`、`rot` 和 `leg`，已提前阵亡时返回 `{dead:1b}`。重试规则见[章节包](../gosh_chapter/README.md#清洁工与检查点) |
| `action:"stop"` | 清理本次访问的清洁工和临时加载记录 |

私有记录在 `gosh_enemy:state bleach`，包括访问标识、成员号、起点、爆破与区块记录。脚本只驱动带 `gosh.en.owned` 和 `gosh.en.bleach` 的实体。公开路段分数 `gosh.en.leg` 的 1～8 是进场，9 是潜伏，10～12 是出门包抄，13 是交战追踪。排查见[清洁工不移动时](../../kubejs/README.md#清洁工不移动时)。

## 正式关卡接口

`api/field/*` 面向调度、章节与警报包，共用 `storage gosh_protocol:call`。同一时刻只有一个正式工作片区。配置由调用方提供，Enemy 保留当前实体、活动中心、名额、已成功成员和派兵记录。以下名称均省略 `gosh_enemy:api/field/`。

| 接口 | 输入和结果 |
|---|---|
| `prepare` | 单区 `points`、`entrances`、`wave` 和整关必需人数 `must`。查模板、点位格式、入口、编组和容量，失败返回 `errors` |
| `query` | 无参。返回 `context`、`consumed`、`occupied`、`reinforced_round`、清退与停刷标志 |
| `select` | 对照前次 `expected`，提交新 `context`、`anchor` 和 `must`。同一操作重放只查结果。换区清退旧成员并保留同轮消耗。切到 `off` 停刷 |
| `spawn` | 当前 `context`、一个 `point` 和正整数 `slot`。成功返回 `receipt`，同点同序号重放返回 `already_spawned`。失败不扣次数 |
| `reinforce` | 当前 `context`、`entrances`、`wave`，可选 `alert_only` 和 `power_cut`。同关同轮共用一次增援 |
| `observe` | Alarm 提供当前 `context`，同步返回 `alive` 和 `observers`。常驻成员携带 `id`、`seen` 和 `limit`，增援只计入存活人数 |
| `power` | Chapter 提供 `context` 和 `power_cut`。2A 仅在同轮电工抵达室外闸前、未交战且铜箱仍在时返回 `ready:1b`。2B 断电时缩短首次目视距离 |

上下文含 `run_id`、`scene`、`round`、`clear_epoch`、`zone`、`zone_epoch` 和 `op`。代号 3 留给正式现场，实体的 `gosh.en.zone` 保存片区代号，区块重载时过期成员静默清退。旧版 1.1 的加油站数据仅供首次迁移，沿用同轮已消耗点、派兵记录与匹配的成员。旧版自改坐标和编组不会自动改写 Spawn 的配置文件。

## 公开接口

下表省略 `gosh_enemy:api/`。总管按 `register / resolve / publish / report` 调度。业务参数用 SNBT，调用前清结果，调用后立即读取并清理。无参查询当前片区由玩家执行。示例在 A 首轮查询或试刷时使用。

```mcfunction
/data remove storage gosh_protocol:call result
/data modify storage gosh_protocol:call packet set value {scene:"test_a",round:1,point_id:"p1"}
/function gosh_enemy:api/spawn_point
/data get storage gosh_protocol:call result
/data remove storage gosh_protocol:call result
```

| 接口 | 参数与结果 |
|---|---|
| query_current / query_scene | 无参 / `{scene:"test_a"}`。前者只数本区加载存活者，后者返回整关 `alive`；两者均返回整关 `occupied`、`normal_occupied`、`reserved`，以及当前轮、代号、锁和派兵状态 |
| begin_round | `{scene:"test_a",round:2,spawn_now:1b,zone:"upper"}`。正整数只进一轮，当前轮幂等，过期或跳轮拒绝。推进返回 advanced，生成另看 spawn_result |
| spawn_zone / spawn_point | 上下文加片区，单点加 point_id。检查 spawned、deferred、errors。已用 ID 不重刷，重录也保留消耗 |
| request_reinforce | 上下文加片区，可加 alert_only:1b 或 power_cut:1b。先响应本区，整关一波，断电取前两槽。检查 zone_alerted、reinforcement_sent、spawned、reason |
| clear_scene / stop_scene | 上下文。代号加一并作废占用。清场后显式刷出未用普通点才恢复。停刷只接受同代号重复停刷或合法开下一轮 |
| validate_scene | scene，可加 `required_points:[{zone:"main",point_id:"trade_white",actor_id:"RS-07"}]` 校验缺失岗。另查场景自带清单、边界、入口、全部点及编组，查看 errors |
| point/corner → point/bounds / point/center | scene、zone，配合 `/execute positioned X Y Z run function …`。第二角默认替换，可 append:1b。中心可带 trigger_radius、leash_radius（默认 28、24） |
| point/record / point/entrance | scene、zone、id。普通点另填身份，可带 post、required:1b、special_drop（已存在的战利品表 ID，覆盖默认表） |
| point/clear / point/wave | scene、zone。清点 kind 可取 points、entrances、all（默认）。编组如 `wave:[{test_role:"smg",post:"roam"},{test_role:"smg",post:"roam"},{test_role:"heavy",post:"guard"}]`，1 至 3 槽，优先于场景默认编组 |
| stats | 玩家无参执行，直接在聊天栏显示[当前数值](#统一调整敌人数值)，不读写协议槽 |
| route_sight | 供巡逻脚本无参同步查询。只在公共 `packet` 和 `result` 均空闲时调用。`result.patrol` 和 `result.high` 随当前阶段返回普通巡逻和普通高点视距，`result.radio` 和 `result.billboard` 返回各自专属值。读完立即清理 `result`。通道繁忙时脚本沿用缓存，初次读取前使用原版路线距离 |
| tune/caps / tune/follow / tune/role | 分别传 `{cap_normal:50,cap_alarm:70}`、`{follow_normal:28d,follow_reinforce:128d}`、`{test_role:"lt",hp:14d,speed:0.26d}` 或 `{actor_id:"RS-07",hp:52d}` |
| test/load_full_preset / test/load_stress_preset | 无参，替换 A 配置，保留轮次与锁。已有占用或本轮已用点时拒绝，先到区外开下一轮。B 不变 |
| test/enable_all_points | 无参，启用 A 场景 `p1~p12` 的完整测试点位，实际复用满编预设。会覆盖 A 的现有测试点位，已有占用或本轮已用点时拒绝 |
| test/heavy | 无参，打开已选择重装兵的调试面板。点位仍通过面板手动选择和录入，不替换场景配置 |
| test/lt | 无参，打开已选择副官的调试面板。点位仍通过面板手动选择和录入，不替换场景配置 |
| test/boss | 无参，打开已选择首领的调试面板。点位仍通过面板手动选择和录入，不替换场景配置 |
| `rs01function`～`rs15function` | 无参，选中对应正式角色并打开调试面板（`test_a/main/p1`，待应用增援三槽为该角色） |
| `test/register_rs01` / `test/register_rs01_05` | 无参，在确认客户端已配置重启后，分别登记 `rs_01_smoke` 或 `rs_01_smoke`～`rs_05_static` 五套模板到 `installed_templates` |
| `test/register_rs06_15` | 无参，确认实例已安装 RS-06～RS-15 的模板并重启后，分批登记这十套模板 |
| `test/register_actors` | 无参，确认实例已装齐全部 15 套正式模板并重启后，登记至 `installed_templates` |

上下文为 `{scene:"test_a",round:1,clear_epoch:0}`，仅单区可省略 zone。代号缺省为 0，延时请求必须保留原值。清场保留普通点消耗和整关派兵记录。普通占用加预留不得超过 `cap_normal`，全部占用加预留不得超过 `cap_alarm`。超额调参或录点返回 `cap_conflict`。暂缓点仅在重新进入或显式重试时处理。增援零余量消耗配额，部分成功不补发，缺入口、缺模板或初始化全失败不扣配额。

## 验收与订阅

1. 在区外重载两次，查总管仅一条登记。录 A、B 两场，进入 A 后核对站位、受击解锁、同口径备弹、零装备和零经验。对照物留在地上。
2. A 单区满编预设应为 12 + 3，重复报警为 already_reinforced。下一轮首次报警时点「断电报警」。按钮仅为本次增援请求传入 `power_cut:1b`，默认编组从 3 人减到 2 人，已派出的增援不撤回。白盒没有接入电闸、照明或自动恢复供电。清 B 后检查 A，重载及重登核对消耗。
3. 双层预设以 A 的 X、Z 为中心，upper 的 Y 范围为 [4,16)，脚底 8，lower 为 [-4,4)，脚底 0。两层都要手搭可站立平台。先刷上层 10 人再报警，下层 p1、p2 必需，p3 至 p5 暂缓。其余边界见[敌人模块设计 · 边界验收](../../docs/09-敌人模块设计.md#4-边界验收独立于-5-分钟演示均待实测)。

`scenes.test_a.members` 等保存 UUID、member_id、归属、身份和来源。卸载只减少 alive。每 tick 由随行 marker 经载体确认零血，再按成员号和 UUID 销账。旧代号先撤销归属、禁掉落再送虚空。不要手删随行 marker 或直接改账本。此外，当 `guard` 站位敌人受击或响应警报解锁移动时，本包会为其添加公有标签 `gosh.hostile`（仅限解锁后的 `guard`，`roam`/`hold`/增援不带此标签，清场虚空化时同步移除）。

## 角色事件广播

正式普通点通过 `#gosh_enemy:on_actor_event` 同步广播 `death` 和 `half_hp`。Chapter 已订阅，按场景处理怀特、电工、监控员和屠夫。Alarm 通过 `api/field/observe` 查询视线，未直接订阅角色事件。清场、换轮、卸载和增援不触发剧情。

订阅方只可在标签执行期间读取 `storage gosh_enemy:event packet`。载荷包含 `scene`、`zone`、`round`、`clear_epoch`、`actor_id`、`point_id` 和 `event`。新正式成员还带 `zone_epoch`、`member_id` 和 `slot`。订阅方可复制所需字段到本包，禁止改写或清空载荷。敌人包在广播返回后清理。延时和供电归后续章节与警报包。
