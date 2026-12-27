# gosh_chapter

**现在能打到哪儿？** 从起始小屋开始第一章，去 [204 室](../gosh_safehouse/README.md#204-室玩法)选枪，坐黑车到加油站，再进北院车库。进车库会自动存点，走到楼梯底下才会刷地下的敌人。击杀怀特后去长桌领卡，走出单向门保存 CP-20，回肌肉车去货仓。刷卡穿门保存 CP-40，破门击杀屠夫并拿到加密账本保存 CP-50，最后上皮卡，回到[旅馆结算室](#皮卡撤离与旅馆结算)。

《红沙账本》章节包 `0.3`，适用 Minecraft Java 1.20.1、Forge 47.4.29、`pack_format: 15`。完整流程仍标为**未检验**，需要在独立存档副本里跑完。

## 本局统计

打开《第一章 · 行动手册》，点「查看本局统计」，或直接输入 `/trigger gosh_stats`。旧版「查看本局击杀」按钮和 `/trigger gosh_kills` 也会显示六项统计。这些操作不需要管理员权限。调试面板 `/goshchapter status` 显示同一份结果。乘皮卡撤离后自动结算，本局数字就此固定。

| 项目 | 怎么算 |
|---|---|
| 行动用时 | 抵达加油站后开始，按在线游戏刻累计到撤离。暂停游戏、离线和在 204 室整备的时间不计。 |
| 击杀人数 | 致命伤能追溯到玩家时，守卫、增援、首领和清洁工每人计一次。近战、枪弹、箭和有玩家归属的爆炸都算。清场、敌人补刀、过期成员和无主环境伤害不算。 |
| 阵亡次数 | 任务中每次原版死亡记一次。打开死亡菜单、重生、手动重试不增加次数。 |
| 挑战难度 | 在 204 室显示当前选择，出车后以整备包锁定的简单、普通或困难档位为准。 |
| 命中率 | 命中正式敌人并造成有效伤害的射击次数 ÷ 成功开火次数，显示一位小数。霰弹多颗命中、穿透多人、穿甲分段伤害都只计一次。没开枪显示「—」。 |
| 弹药消耗 | 每次成功开火，弹匣和弹膛合计少一发才计一发。无限弹药射击参与命中率计算，耗弹为零。空枪、换弹、补给、丢弃弹药都不算开火或耗弹。 |

**整章累计**。加油站、货仓和拿到账本后的撤离路段共用本局统计。重试检查点、同局实地跳关、重登和 `/reload` 保留累计，重试后新刷出的敌人可再次计入。模拟调试不计。开新局归零。旧局只给缺少的计数补 0，更新前的数据无法追溯。

**命中率和耗弹需要新版 [GOSH Checkpoint](../../compat/gosh-checkpoint/README.md#枪械统计)**。旧版同名 JAR 只有死亡菜单。提示「未接入枪械统计」时，退出游戏替换 JAR 并重启。要测完整战绩，请从新局开始。

### 六项统计验收

1. 在独立副本选好难度，从 204 室出车。输入 `/trigger gosh_stats`，核对难度、计时和未开枪提示。
2. 用会消耗子弹的单发枪朝空处开一枪，再打中正式守卫一枪。应显示命中率 `50.0%（1/2）`、耗弹 2 发。换弹后数字不变。再用霰弹枪近距离命中一次，应显示 `66.7%（2/3）`、耗弹 3 发。击杀只在目标死亡时增加。
3. 阵亡一次后重试检查点，阵亡应为 1。再手动重试一次，仍为 1。核对击杀、枪械统计和时间延续。重登后到货仓再查看，确认沿用同一局。
4. 乘皮卡撤离，确认引擎声结束后才回到旅馆。核对聊天栏、柜台和手册里的战绩一致。回小屋开新局，确认时间与计数归零。

### 统计接口

[隐藏进度](data/gosh_chapter/advancements/kill.json)和[枪械命中](data/gosh_chapter/functions/internal/stats/hit.mcfunction)共用[现场敌人判定](data/gosh_chapter/predicates/active_enemy.json)。普通点和增援检查片区、轮次和清场代号，清洁工检查局号和货仓访问号。[阵亡统计](data/gosh_chapter/functions/internal/stats/death.mcfunction)单独消费 `gosh.ch.falls` 的死亡增量，不清除出车与手册使用的计分项。难度取锁档回执，204 室及缺少档位的旧局通过 [Loadout 查询](data/gosh_chapter/tags/functions/call/loadout/set_difficulty.json)读取。

[枪械接口](data/gosh_chapter/functions/api/gun_stats.mcfunction)经 `gosh_protocol:call` 收发数据。玩家发 `{event:"ready"}` 报到，成功开火后发 `{event:"shot",ammo:1}`，未耗弹时传 `ammo:0`。收到 `ok:1b`、`run_id` 和 `visit` 后，以受击者身份发 `{event:"hit",run_id:…,visit:…}`。只接受本局本次访问的有效敌人。同发去重由模组负责。

开局后 [api/status](data/gosh_chapter/functions/api/status.mcfunction) 返回 [统计摘要](data/gosh_chapter/functions/internal/stats/summary.mcfunction)，包括 `elapsed`（游戏刻）、`kills`、`deaths`、`tier`、`shots`、`hits`、`ammo_used`、`gun_stats`（枪械统计是否接入）和 `accuracy_permille`（命中率千分数，无射击时为 -1）。[撤离结算](data/gosh_chapter/functions/internal/warehouse/evac.mcfunction)把摘要和局号写入 `gosh_chapter:state last_completion`。

## 皮卡撤离与旅馆结算

在 CP-50 带着本轮加密账本右键皮卡。章节包复核账本并确认战场清退成功后，立即停表，把本局战绩写入 `last_completion`。保留阶段 50 和 `settled:1b`，车程不计入行动用时。未满足条件时不会播放车声或传送。

| 时机 | 玩家看到和听到的内容 |
|---|---|
| 上车 | 画面渐黑，皮卡关门、发动，驶过碎石路。无线电暂停配乐和字幕。 |
| 第 60 刻 | [检查旅馆落点](data/gosh_chapter/functions/internal/epilogue/land.mcfunction)，在黑屏中移到夜班后室的红地毯上，面朝回执。 |
| 第 80 刻 | 画面恢复，显示「第一章 红沙账本 · 完」和六项战绩。[无线电](../gosh_radio/README.md#自动切歌)接入[线人的四句片尾通讯](../gosh_radio/README.md#开场新闻与片尾通讯)和《尾灯向西》。 |

讲台上的《红沙账本 · 悬赏回执》可以翻页。柜台的「查看战绩」和行动手册共用 `/trigger gosh_stats`。要重开，仍在手册中选择重新开始并确认。

[转场进度](data/gosh_chapter/functions/internal/epilogue/tick.mcfunction)保存在 `pending`，`kind` 为 `epilogue`。`run_id` 绑定本局，`elapsed` 按在线游戏刻推进。`step` 从 `pickup` 变成 `office` 或 `onsite`。重登或重载后从剩余步骤继续，不重复上车、传送或结算。已结束的旧局不会补传。结束或停用时只释放本次申请成功的区块票。

[结算室](../../docs/第一章/scene2-points.md#旅馆结算室)未加载、标志方块缺失、落点被堵或传送失败时，玩家留在原地，仍会收到战绩和提示。安装方法见[主存档](../../saves/README.md#更新地图资源)。

## 单人任务失败界面

装好[死亡菜单模组](../../compat/gosh-checkpoint/README.md#安装)后，在战斗中死亡会有三个选择。按钮刚出现时要等一下才能点。

| 想做什么 | 点哪个按钮 | 接下来会怎样 |
|---|---|---|
| 从刚才存的地方接着打 | 重试检查点 | 计时接着走，按保存的阶段重新刷敌。CP-20 和 CP-50 停刷，CP-30 能在车旁重新选枪 |
| 从加油站重新打 | 重新开始任务 | 确认后开新局，计时归零，保留配装和难度 |
| 回 204 室换枪 | 返回安全屋 | 确认后开新局，回到 204 室，解除难度锁定 |

要回最开始的小屋，用[行动手册](../gosh_spawn/README.md#用行动手册重新开始)重开。还没开章、在 204 室、转场中、模拟调试、已经结案或章节接口不可用时，仍然显示原版死亡界面。

## 重试与配给

开章后可以一直冲刺。重生时会补上饱和效果，包括在 204 室普通重生。饥饿条只管冲刺。低于半血时，躲好等一会儿就能[慢慢回到半血](../gosh_checkpoint/README.md#脱战回血)。想直接回满，可以用[急救包或补给箱](../gosh_checkpoint/README.md#玩法)。

- **走进检查点**只存进度。坐车抵达 CP-30 并存点成功后立即回满生命，再按难度补齐一次急救包和已选配装的备弹。各弹种只补不足，保留超额子弹和弹匣。背包满时照常回血，整理背包后只补物资。车库和主仓入口的「治疗与补给」箱仍需右键领取。
- **重试检查点**会回满血、装满弹匣，按难度补齐急救包。[备弹](../gosh_loadout/README.md#游戏内备弹额度默认表支持在线调试)按弹种单独补到标准，已有的超额备弹和其他口径都保留。这里的箱子会关上，没领过也一样，下一处仍能领。
- **背包装不下**时，游戏会先暂停刷敌。腾出空位就会自动补发，接着打就行。

重试、跳关和重开会尝试[修复被子弹打碎的玻璃](../../kubejs/README.md#玻璃记录与恢复)。**已经加载的地方，地上掉的东西会清掉，包括你自己扔的。** 清理地面掉落物不会影响背包、箱子或经验球。门体与任务道具会按已确认的节点恢复，见[机关包的重试规则](../gosh_interact/README.md#重试与遗失物品)。

### 彩蛋装备

**场景一的彩蛋箱每局只补一次。** 首次进入场景一，等[彩蛋箱所在区块](../../docs/第一章/scene1-points.md#彩蛋箱)加载后，[章节包](data/gosh_chapter/functions/internal/scene/s1/refill_cache.mcfunction)用模板箱的物品覆盖玩家箱的全部内容。别把要保留的东西存进玩家箱。补货后记录 `run.s1_cache_filled`，即使没拿走物品也算本局已补。死亡后选「重试检查点」、同局跳关、重登或 `/reload` 都不会补第二次。开新局后，再进入场景一就能重新补货。

**重开收回彩蛋枪和金弹药盒，重试检查点保留。** 手册确认重开并成功回到小屋时收回。死亡菜单的「重新开始任务」和「返回安全屋」也会开新局，在新局生效时收回。取消确认、同局跳关、重登或 `/reload` 不会收回。

只有从领取箱发出的两件装备带 `gosh_s1_cache:1b` 标记。清理时同时检查[物品类型](data/gosh_chapter/tags/items/s1_cache_equipment.json)和标记，覆盖背包、快捷栏与副手。更换配件或用掉子弹不影响识别。同型号普通装备和更新前未标记的物品会保留。不会搜索其他容器。

## 真实跳关与调试面板

**只在测试副本里跳关。** 跳关会改写当前进度、检查点、重生点和剧情记录。已经开局就沿用这局和计时，没开局就新建一局。非零节点为目标场景准备新一轮。机关包按这次访问核验任务道具，旧局物品不能冒用。

| 跳到的检查点 | 本次准备的任务物品 | 直接可测的内容 |
|---|---|---|
| 0、10、15 | 无 | 204 整备、地上战斗、下楼击杀怀特后到长桌领卡 |
| 20 | 门禁卡 | 已从单向门出来，可回肌肉车出发 |
| 30 | 门禁卡、C4 | 车旁整备、断电、刷卡入仓 |
| 40 | 门禁卡、C4 | 按已通过西门处理，可安装炸药 |
| 50 | 加密账本 | 防爆门已破，屠夫已死，可上皮卡撤离 |

`/function gosh_chapter:api/live/test_warehouse` 与 `/goshchapter goto 30` 走同一流程。跳到 CP-30 也会回满生命，其他普通跳关保留当前生命。配给只补缺少的急救包与所选配装的备弹，保留枪、弹匣和多余物资。没选配装时只补急救包。配给装不下会先停刷，腾出位置后继续。任务物品另由[机关包](../gosh_interact/README.md#任务物品遗失处理)核验，首次没装下会在背包变化后重试。

**调试重打会单独重置对应的补给箱。** `goto 10` 或 `goto 15` 重置车库箱，`goto 30` 或 `goto 40` 重置主仓箱。成功跳关后解除该箱的重试关闭标记，并通知[检查点包](../gosh_checkpoint/README.md#玩法)清掉本局该箱的领取记录。仍要到达 CP-15 或 CP-40 才能领取。其他箱子、彩蛋、普通重试和失败的跳关不受影响。

装好[快捷命令脚本](../../kubejs/server_scripts/gosh_chapter.js)并重启游戏，用 `/goshchapter` 或 `/goshchapter status` 打开面板。没装脚本也能用 `/function gosh_chapter:api/panel`。需要有命令权限，活着的时候用。

| 想测什么 | 输入什么 |
|---|---|
| 直接去北院车库 | `/goshchapter goto 15` |
| 去货仓车旁换枪 | `/goshchapter goto 30` |
| 试主仓入口的补给箱 | `/goshchapter goto 40` |
| 重试当前检查点 | `/goshchapter retry` |
| 结束这一局，回起始小屋 | `/goshchapter restart`，再点确认 |

编号可以填 0、10、15、20、30、40、50。0 回 204 室并解锁难度。30 到货仓车旁，点聊天里的「更换配装」就能换枪。离车超过 8 格就开战，走回来也不能再换，重试 30 才能重新选。

## 片区调度

**跑远了，地上的敌人会消失吗？** 只离开加油站附近，地上的敌人还在。走进北院车库地面内侧，游戏才会让剩下的地面敌人离场，存下车库的进度。不需要先杀光他们。

| 已提交阶段 | Chapter 指令 |
|---|---|
| 10 | 1A。进入车库地面内侧后请求 1B，收齐回执才原地保存 15 |
| 15 | 1B 在楼梯底启动。怀特死亡后开放长桌领卡，拿卡仍保留残敌，穿过单向出口后才停刷并保存 20 |
| 20 | 地面出口，停刷。持有效卡右键肌肉车前往货仓，确认 CP-30 后回满生命并补齐急救包和备弹 |
| 30 | 到站时清洁工开始行动。离开整备区启用 2A。刷卡开门，实际穿过授权门洞才切到 2B |
| 40 | 进入 2B 就尝试生成全区常驻敌人。防爆门破开、屠夫死亡且账本入包后保存 50 |
| 50 或任务完成 | 取得账本后停刷，残敌保留到上车。重试或直接跳转 50 不重新出兵。成功撤离后清退战场，进入[旅馆结算](#皮卡撤离与旅馆结算) |

### 清洁工与检查点

正常坐车抵达 CP-30，玩家还在整备区时清洁工就从东装卸口出发。Chapter 每 5 刻通过可选标签 `#gosh_chapter:call/enemy/bleach` 同步[清洁工](../gosh_enemy/README.md#清洁工伏击)。`api/query_task` 将 `bleach_doors` 交给机关包控制两道门。C4 破门成功才发出出击信号，断电不影响行动。

| 操作 | 清洁工从哪里开始 |
|---|---|
| 坐车抵达、调试跳到 30 或重试 CP-30 | 每次都从[东装卸月台外的 #20 刷新点](../../docs/第一章/scene2-points.md#清洁工入场和暗室)出发，沿原路线进入暗室。重复跳到 30 也会重新出发 |
| 调试直接跳到 40 | 从暗室开始潜伏，重试时仍在暗室 |
| 正常通过西门或正门，保存 CP-40 | 清退外围后仍是原来那个人。只在换区成功时把位置、朝向与路段写入 `run.facts.bleach_start`。进仓前已击杀则记录死亡 |
| 重试 CP-40 | 每次恢复进仓瞬间的记录。赶路的从原地继续，藏好的留在暗室，进仓前已死的不再生成。进仓后击杀不回写检查点。旧 CP-40 没有记录时按已藏好处理 |
| 拿到账本或撤离 | 正常拿到账本后仍有可能被追击。跳到或重试 50 不补人。结案、重开或离开场景二时清理 |

### 任务事件与恢复

- `api/query_task` 向机关、警报和[无线电](../gosh_radio/README.md)包返回 `stage`、`scene`、`run_id`、`visit`、`playable`、门禁卡资格和已确认的剧情事实。[脱战回血脚本](../../kubejs/server_scripts/gosh_recovery.js)只用此接口核对当前局号和可玩状态。无线电带 `{from:"gosh_radio"}` 查询时，附带可用的片区凭据 `radio_context`。皮卡转场期间还会返回 `epilogue:1b`，此时战绩已冻结。`api/query_power` 只提供当前断电结果。条件字段可能缺省，只有明确返回真才能放行。
- `api/on_event` 接收来源为 `interact` 的玩家操作。按阶段、位置和本轮凭据复核。货仓还要匹配访问号。物品、门体和重试规则见[机关包](../gosh_interact/README.md)。
- Chapter 在 `#gosh_enemy:on_actor_event` 同步广播时读取怀特、电工、监控员和屠夫的事件。只接受本轮对应点位和成员的事件。由 `gosh_enemy:api/field/power` 同步供电并核对电工到位情况，经 `gosh_alarm:api/force` 请求正门开闸或主仓最后警报。断电时只保留正门的外围强制警报。主仓收到 `suppressed:1b` 后撤销待办，复电也不补响。见[货仓断电](../gosh_alarm/README.md#货仓断电)。

正式出车和车库切区由 Chapter 发起。每个游戏刻只选一名在线玩家推进共享流程，每 5 tick 请求一次当前片区。此处仍按单人流程处理，未实现多人同步。调试、停用、玩家离线和未开章时停止调度。Spawn 通过 `api/authorize_spawn` 同步核对本次指令，过期请求无效。关卡点位、楼梯底检测、调参和失败重试见 [Spawn](../gosh_spawn/README.md)。

## 当前能力

下面是给改包和排查问题的人看的。

- Core 生命周期登记、解析、启用、停用和状态查询；登记为 `mode:"auto"`，首次安装默认 `enabled:1b`
- 持久章节状态（阶段、访问记录、在途操作与回执）和阶段查询
- 大厅开章 `api/start`：来源校验、204 室传送落点核验、局号递增和开章标题演出
- 204 室车门 0→10 出车：初检、60 tick 倒计时、结束时复检、传送到场景 1、抵达核验、开轮、锁档、关闭会话与提交阶段 10
- 停用与重载：`api/disable` 后 `/reload` 保持 `standby`，不会重新激活，也不会让出车倒计时卡在 `busy`
- 调试入口、重载恢复和白盒重置接口边界：未实装入口如实返回 `not_implemented` 或 `not_in_debug`

安装并 `/reload` 后，`gosh_protocol:catalog` 的 `current.status` 中应恰有一条 `id` 为 `gosh_chapter` 的条目。章节包以 `mode:"auto"` 登记：首次初始化 `gosh_chapter:state` 时默认写入 `enabled:1b`，已存在的 `enabled` 不会被重载覆盖；运行态为 `standby` 且 `enabled:1b` 时自动发布为 `active`。执行 `api/disable` 会把 `enabled` 置为 `0b` 并发布为 `standby`，此后再 `/reload` 仍保持 `standby`，直到再次执行 `api/enable`。`active` 只表示章节包已发布并启用，不代表第一章已开始。大厅的“开始第一章”入口只在 `gosh_chapter` 处于 `active` 时调用本包 `api/start`，`api/start` 不会静默启用已停用的章节包。单独测试 204 室时可临时执行 `api/disable`：章节包停用后，安全屋与整备按“未安装章节包”的方式放行。

### 跳关和死亡菜单接口

调用方以玩家为执行者，向 `gosh_protocol:call packet` 写入 `{mode:"debug",stage:15}` 或 `{mode:"retry"}`，调用 `gosh_chapter:api/jump`。后者忽略外部阶段，只读本局检查点。成功返回 `{ok:1b,live:1b,stage:15,zone:"1b"}`，失败返回 `ok:0b` 和原因。要求 Chapter、Loadout、Spawn 和 Enemy 激活。模拟调试、转场中、旁观或死亡时拒绝。战斗跳转重新开轮，仍遵循目标片区的生成条件。退出战斗时停刷并清退旧成员。

阶段 30 在车旁允许换装时，`api/query_stage` 会额外返回 `can_equip:1b`。

与调试面板中经由 Spawn 返回大厅的旧重开流程分开。死亡菜单只调用 Chapter 公开函数，使用玩家执行上下文和 `gosh_protocol:call`。单人集成服务端的死亡事件调用 `api/death_menu`，成功返回 `{ok:1b,run_id:1,checkpoint:15}`。在原版重生事件中，模组将同一次死亡的两个编号和 `action`（`retry`、`restart` 或 `safehouse`）送到 `api/death_action`。Chapter 校验后调 `api/jump`。新局请求内部用 `fresh:1b`，在开轮成功后提交新局号。失效请求返回 `stale_death`，按钮选择只消费一次。

### 重试时怎么恢复现场

开章后玩家持续获得饱和 I，隐藏粒子，保留冲刺能力。死亡重生（含 204 室原版重生）、旧局续玩或效果被清除后会自动补发，背包已满也不受影响。大厅正式开章时关闭原版自然回血，饱和本身不治疗。回到起始小屋、结案或停用章节后，撤销带有 `gosh.ch.saturation` 标记的章节饱和，保留其他药水效果。

启用[检查点包](../gosh_checkpoint/README.md)后，Chapter 通过 `#gosh_chapter:call/checkpoint/restore` 发起四种配给。开章和从死亡菜单回到 204 室用 `initial`。重试和从 CP-10 重开用 `restore`，落地清场后恢复生命和物资。只有同局重试会带 `keep_surplus:1b`。背包满时，`run.facts.retry_supply_pending` 记录这次重试，腾出空间后仍按弹种补差，成功后清除标记。死亡菜单重新开始任务按新局配给结算。重试 CP-15 或 CP-40 还会关闭本局对应的补给箱。

从场景一坐车抵达并保存 CP-30 后，[到站配给](data/gosh_chapter/functions/internal/ration/warehouse.mcfunction)用 `warehouse` 请求[检查点包](../gosh_checkpoint/README.md#玩法)补足备弹和急救包。没有选择配装时只补急救包。背包空间不足或物品冲突时，`run.visits.s2.supply_pending` 记录本次待补发的配给。整理背包后按现有库存重新计算差额，兼容旧存档的 `medkits_pending`。取消出车、换枪、重载和折返不会新增领取机会。

普通跳关用 `jump`，`check_ready` 返回 `no_loadout` 时附带 `no_loadout:1b`。若进入配给等待，`run.facts.jump_supply_pending` 保证恢复时仍只补差额，不会变成死亡重试的整套配装。

背包空间不够时，回执含 `ration_wait:1b,zone:"off"`。本次轮次与落点已保存，暂停刷敌。背包变化后自动重新结算，同一轮继续，不重复传送或清场。安全屋内可整理背包后直接使用补给桌。

跳转与重试通过[玻璃恢复函数](data/gosh_chapter/functions/internal/restart/restore_glass.mcfunction)执行 `goshrestore restore`，并用 `kill @e[type=minecraft:item]` 清理掉落物。跨阶段时先在离开旧区域前清一次，成功后由 `internal/tick` 延迟 2 tick [再清一次](data/gosh_chapter/functions/internal/jump/post_cleanup.mcfunction)。正式出车到达加油站后也会延迟 2 tick 补清。还没加载的玻璃由脚本等区块就绪后补回。

## 开章 api/start

大厅以 `{from:"gosh_hub",chapter:1}` 调用。`api/start` 先把 `gosh_protocol:call packet` 复制到 `gosh_chapter:work packet` 并清空公共槽，再依次校验：

1. 执行者是玩家且来源为 `{from:"gosh_hub",chapter:1}`，否则返回 `{ok:0b,reason:"invalid_source"}`
2. 运行态为 `active` 且 `enabled:1b`，否则返回 `{ok:0b,reason:"inactive"}`（不会自动启用）
3. 本章节尚未开章，否则返回 `{ok:0b,reason:"already_started"}`
4. `gosh_safehouse` 在 `current.status` 中处于 `active`，否则返回 `{ok:0b,reason:"missing_service",missing:["safehouse"]}`

校验通过后调用 `#gosh_chapter:call/safehouse/tp`，并以 `execute at @s run function gosh_chapter:internal/scene/s0/arrive` 核验落点：必须位于主世界且处于 `x[-6,6]`、`y[-2,5]`、`z[-6,4]` 的 204 室到达区，204 室原点传送落点为 `(0.5, 0.0, -0.5)`。未通过时返回 `{ok:0b,reason:"arrival_unverified"}`，不提交任何开章状态。

确认抵达后才提交：移除 `pending`，读取 `state.next_run` 写入 `run.id`（缺失时兜底为 `1`），并用计分板 `gosh.ch.tmp` 把 `state.next_run` 递增 1；写入新的 `run`（阶段 0、检查点 0、场景 `safehouse`、`settled:0b`、`elapsed:0`、空 `facts` 与两关 `visits`）。章节进度跟随存档，换玩家继续时忽略旧存档的 `owner` 字段。随后补发大厅交接后跳过的开章演出：点击音效、`title times 10 50 15`、标题“第一章 · 红沙账本”和副标题“汽车旅馆 204 室”。成功返回 `{ok:1b,stage:0,arrival:"verified"}` 并附带 `run_id`。

## 0→10 出车

在 204 室出发去加油站、从公路出发去货仓，都使用同一辆黑色肌肉车的[过场音效](../../docs/02-style-guide.md#车辆过场音效)。受理出车后，关门、点火和怠速声伴随 60 tick 倒计时。离车取消、死亡或重载会停止点火声。确认抵达加油站或成功保存 CP-30 后，才在玩家的新位置播放加速驶离声。重复请求、装备检查失败或门禁卡无效都不会再次点火。

结尾皮卡的音效和转场由[撤离结算](#皮卡撤离与旅馆结算)控制。

肌肉车按钮经 `gosh_safehouse:chapter_depart_request` 调用 `gosh_chapter:api/depart_request`，请求来源必须为 `motel_204`。初检失败会直接返回原因并留在 204 室；全部条件满足后才建立 60 tick 倒计时，连续点击不会延长。倒计时结束时复检，确认抵达加油站后提交阶段 10。

初检条件：

- 章节运行态为 `active`，第一章已开始且处于阶段 0，没有其他在途 `pending`，执行者必须是玩家
- 玩家位于 204 室车门范围：主世界 `x[-0.5,11.5]`、`y[-3,6]`、`z[1.5,13.5]`
- `gosh_safehouse` 已激活
- `gosh_loadout` 已激活时，`api/check_ready` 必须返回 `{ok:1b,status:"active",ready:1b,reason:"ok"}`
- `gosh_enemy` 和 `gosh_spawn` 都已激活，Spawn 的 `api/prepare_scene` 已通过两区预检。记录当前轮和清场代号。缺模板时显示首个失败项，修复后再出车。

倒计时期间每 tick 检查阶段与车门，倒计时结束时再次执行同样的初检。离开车门、阶段变化、死亡、退出、重载或结束时复检失败，都会取消尚未出发的倒计时。传送前记录目标位置与操作号，随后传送到主世界 `(-19.5, 0.0, -373.5)`、朝向 180°/0°；抵达以落点盒 `x[-25.5,-13.5]`、`y[-6,6]`、`z[-379.5,-367.5]` 核验。

确认抵达后按以下顺序完成转场，每一步的成功结果都会写入 `pending.receipts`：

1. 用 `round + 1` 请求 Spawn 选择 1A。核对完整上下文后记入 `pending.spawn_context`，同一请求重试沿用原轮。未加载点由 Spawn 单独重试。
2. 若出车时整备已激活（`pending.loadout_used:1b`），调用 `api/lock_difficulty` 并核对 `{ok:1b,locked:1b}`
3. 调用安全屋 `api/close_sessions`
4. 若整备参与，调用 `api/close_session`
5. 提交 `chapter_stage:10`、`checkpoint:10`、`scene:"s1"`、`visits.s1{visited:1b,round,clear_epoch}`，并移除 `pending`

任一步失败会保留已完成的回执和 `pending`，向玩家提示一次后继续重试；已抵达但未完成的操作会保持原目标，不会重新开始，也不会因中途死亡清除。重载会取消尚未出发的倒计时，但保留已进入传送或已抵达未完成的 `pending`。`api/disable` 只取消 `countdown` 步骤的待办并刷新目录状态；停用期间 `api/depart_request` 与 `api/query_stage` 都返回 `inactive`，此后再 `/reload` 仍保持 `standby`（`enabled:0b` 不会被覆盖），不会开始新的出车。

## 出车回执

`api/depart_request` 失败时返回 `ok:0b` 并向点击玩家显示原因；除无提示的情形外，文案统一使用 `[章节] ` 前缀：

| 条件 | `result.reason` | 玩家提示 |
|---|---|---|
| 调用者或来源无效 | `invalid_source` | 无提示 |
| 章节运行态不是 `active` 或 `enabled` 不是 `1b` | `inactive` | `第一章未启用，暂时不能出发。` |
| 第一章尚未开始 | `not_started` | `先回起始小屋，选「开始第一章」。` |
| 已开始但不在阶段 0 | `wrong_stage` | `现在不能从旅馆出发。` |
| 已有在途 `pending` | `busy` | `正在发车，别离开车门。` |
| 不在 204 室车门范围 | `not_at_door` | `回到 204 室门口的黑车旁再试。` |
| 缺少正式服务 | `missing_service` | `暂时不能出发。请检查以下功能包。` 随后逐行列出缺项。`result.missing` 保存 `gosh_enemy`、`gosh_spawn`、`safehouse`、`loadout` |
| 整备未通过 | `not_ready` | 提示去东墙选枪、带上已选的枪或检查配装。`result.detail` 保留整备原因。安全屋已先行做过一次整备初检，本条主要在倒计时复检或直调时触发 |

可以出发时，车门返回 `{ok:1b,accepted:1b,stage:0,seconds:3}`，聊天栏显示「发动机已启动，3 秒后出发。」离车太远会取消行程，并提醒玩家回到车门旁重新右键。

## 重开与个人重生点

[行动手册](../gosh_spawn/README.md#用行动手册重新开始) 使用 `gosh_restart` 触发器。值 1 请求重开，2 确认，3 补领。开章、重载和死亡重生时检查背包，用 `goshRestart:1b` 识别本包的成书。已有手册时不重复发放。背包满时允许腾出位置后点击补领，也可直接从聊天栏重开。

**确认重开并成功回到小屋后，行动手册、[本局任务物品](../gosh_interact/README.md#手册重开时收回任务物品)和[彩蛋装备](#彩蛋装备)会一起收回。** 只打开确认提示、等到确认过期或重开中途失败，都不会执行这一步。死亡菜单的「重试检查点」仍按检查点恢复物品。

| 时机 | 个人重生点 |
|---|---|
| 从小屋终端开章，核验抵达 204 室 | 安全屋出生标记所在方块，当前为 `0 0 -1` |
| 车门出发，核验抵达加油站 | 第一章加油站入口 `-20 0 -374`，对应传送落点 `-19.5 0 -373.5` |
| 确认重开并抵达小屋 | 相对小屋原点 `~ ~1 ~7` 的南门外木板，当前为 `-80 0 7`，面朝北 |

仅设置执行玩家的个人重生点，世界出生点不变。旧存档缺少重生点标记时，玩家上线后按已提交的阶段补设。未选择死亡菜单操作的原版重生保留原局和敌人轮次。

手册经 Spawn 的两个公开入口发起请求。Spawn 通过 `#gosh_spawn:call/chapter/restart` 回调 `gosh_chapter:api/restart`，请求为 `{from:"gosh_spawn",confirm:0b}`，确认时改为 `confirm:1b`。请求和确认均不校验开章玩家的 UUID。调试、出车转场、死亡或旁观时拒绝。确认绑定局号和阶段，超时、重载、阶段变化或使用后失效。

1. 检查小屋、安全屋、整备、Spawn、Enemy 服务与小屋门前落点。沿用当前局号与轮次发送 `zone:"off"`。停刷后记录 `pending{kind:"restart",step:"stopped"}`，暂停旧局扫描和计时。阶段 0 尚未出车，跳过停刷。
2. 传送至起始小屋门前，核验抵达并设置个人重生点。关闭会话后记录 `step:"closed"`。调用 `api/unlock_difficulty` 解除难度锁，保留难度值与配装。
3. 解锁成功后，[重开收尾函数](data/gosh_chapter/functions/internal/restart/finish.mcfunction) 在旧局号仍有效时通过 [`#gosh_chapter:call/interact/end_run`](data/gosh_chapter/tags/functions/call/interact/end_run.json) 通知机关包收回任务物品。机关包是可选依赖，未安装时仍可回小屋。
4. 调用[玻璃恢复函数](data/gosh_chapter/functions/internal/restart/restore_glass.mcfunction) 执行 `goshrestore restore`，再执行 `kill @e[type=minecraft:item]`。清理范围包括所有已加载维度的掉落物，不区分来源，玩家扔在地上的物品也会消失。背包、容器和经验球不在该选择器范围内。未加载区块里的掉落物不会被清理。
5. 清空本局进度和历史，收回行动手册和彩蛋装备，返回 `{ok:1b,started:0b,arrival:"hub"}`。阶段查询恢复 `not_started`。下一次在小屋开章才分配新局号，下一次出车才开启新轮次。

玻璃恢复需要 [KubeJS 玻璃脚本](../../kubejs/README.md#玻璃记录与恢复)。命令独立放在子函数中，未注册时该子函数可能加载失败，重开主流程仍继续清理掉落物并结束本局。脚本在区块加载后自动补回本次请求中延后的玻璃，期间不会再次清理掉落物。重开成功只确认章节状态已重置，不保证每处玻璃都恢复。未选择死亡恢复选项的普通死亡和取消确认不会执行这两项清理。

预检失败不会清退敌人。若停刷未获确认，返回 `stop_failed`。停刷后遇到 `hub_unavailable`、`arrival_unverified`、`close_failed` 或 `unlock_failed`，旧局进度暂存，已清退的敌人不会自动恢复。修复对应服务后重新请求并确认，跳过已确认的停刷与关会话步骤，再次核验落点。重载本身不会发起重开。

## 依赖与状态

硬依赖为 `gosh_core`；`gosh_hub`、`gosh_safehouse`、`gosh_loadout`、`gosh_enemy`、`gosh_spawn`、`gosh_alarm`、`gosh_checkpoint`、`gosh_interact`、`gosh_radio` 在注册信息中列为可选依赖，发布时按 `gosh_protocol:catalog` 的 `current.ready` 把缺失项写入 `runtime.info.optional_missing`。出车初检实际要求安全屋、Spawn 与敌人包处于 `active`（整备激活时强制校验），缺少对应服务会返回 `missing_service`。跨包只通过公开 `api/*`、`#gosh_*` 函数标签和 `storage gosh_protocol:call`（只读 `gosh_protocol:catalog` 公开清单）通信：

- `gosh_safehouse`：`api/tp`、`api/close_sessions`；`tp` 没有抵达回执，章节自行核验落点
- `gosh_loadout`：`api/check_ready`、`api/lock_difficulty`、`api/unlock_difficulty`、`api/close_session`
- `gosh_checkpoint` 经 `api/restore` 结算初始、重试、跳关及抵达货仓时的物资，补给箱通过 `api/query_stage` 核对进度。调试跳关在提交后通过 [`#gosh_chapter:call/checkpoint/reset_box`](data/gosh_chapter/tags/functions/call/checkpoint/reset_box.json) 通知检查点包重置对应箱。
- `gosh_spawn` 提供 `api/prepare_scene`、`api/set_zone_state`、`api/restart` 与 `api/restart_confirm`。Spawn 管理敌人调度。Chapter 另向 Enemy 传递货仓供电与片区上下文。

章节状态保存在 `gosh_chapter:state`，包括 `enabled`、`next_run`、`next_op`、`debug`、`history`、`resets`、`sandbox`（调试局，`debug:1b` 时存在）、`run{id,started,chapter_stage,checkpoint,scene,settled,elapsed,kills,deaths,tier,shots,hits,ammo_used,visits,facts}`、[结算记录](#统计接口)与单笔 `pending{kind,from,to,scene,step,elapsed,death,op,run_id,base_round,target_round,clear_epoch,target,tier,loadout_used,receipts,warned,ticket}`。`gosh_chapter:runtime` 保存生命周期发布状态。计时只在阶段 10 提交后且 `run.settled:0b`、有玩家在线时累加，阶段 0 与已结案状态不计时。

`api/query_stage` 在章节未激活或 `enabled` 不为 `1b` 时返回 `inactive`，未开始时返回 `not_started`，转场中或等待配给时返回 `busy`。正常回执包含 `ok:1b`、`stage`、`run_id` 和 `checkpoint`，当前检查点重试关箱或结案时另有 `box_closed:1b`。本局 `run.closed_15`、`run.closed_40` 与 `run.ration_wait` 会随存档保留。旧版调试进仓后若有残留的 `closed_40`，加载时仅在货仓测试的发卡号与本次访问号一致时解除，保留实际领取记录。未在大厅正式开章（`run.started:0b`）时保持 `not_started`；204 室在 `not_started` 和正式阶段 0 都能整备。

## 已知边界

- `api/reset_level` 是预留接口，仍返回 `not_implemented`。
- `api/goto_*`（含 `api/debug/goto_*`）、`api/debug/event`、`api/debug/fail_next` 在非调试态返回 `{ok:0b,reason:"not_in_debug"}`，在调试态返回 `{ok:0b,reason:"not_implemented"}`，不再改写 `sandbox.stage` 或记录调试失败注入；`api/debug/back`、`api/debug/inspect` 在非调试态返回 `not_in_debug`，调试态保持既有的占位回执。
- `internal/reset/*` 与 `internal/debug/{inject,snapshot,restore}` 保留为安全的 `not_implemented` 单行骨架；`api/retry_checkpoint` 仍按缺项返回 `missing_service`。
- [无线电包](../gosh_radio/README.md)通过 `#gosh_radio:call/chapter` 查询任务快照，对比实际发生的剧情变化。Chapter 不等待 HUD 或配乐播放完成。机关、警报和检查点已在独立副本分段验证，仍需从开章到结案的完整人工试玩。

## 验证

只在测试副本运行。先看章节状态。

```mcfunction
/reload
/datapack list enabled
/data get storage gosh_protocol:catalog current.status
/function gosh_chapter:api/status
/function gosh_chapter:api/query_stage
/data get storage gosh_chapter:state
```

下面几条会停用章节包、检查重载后是否仍停用，再重新启用并传送到 204 室。

```mcfunction
/function gosh_chapter:api/disable
/reload
/function gosh_core:api/status
/function gosh_chapter:api/enable
/function gosh_safehouse:api/tp
```

`/reload` 后应能查到 `id` 为 `gosh_chapter` 的条目，首次安装为 `state:"active"`；执行 `api/disable` 后再 `/reload`，目录中仍为 `standby`，`api/query_stage` 返回 `{ok:0b,reason:"inactive"}`，再次 `api/enable` 恢复 `active`。第一章未开始（`run.started:0b`）时 `api/query_stage` 返回 `{ok:0b,reason:"not_started"}`。站在 204 室车门旁右键车辆时，由 `api/depart_request` 检查能否出发。条件满足时确认看见发动机启动和 3 秒倒计时，缺项或未就绪时按上表提示并保持原阶段。若日志出现 `Failed to load function gosh_chapter:*`，说明函数解析失败或文件未完整同步；本包 `minecraft:load`/`minecraft:tick` 标签使用必选引用，标签失效时会同时阻断其他功能包的 tick/load 函数，需先修正函数或移除本包。缺失服务时返回 `missing_service` 或 `no_reply`，不会伪造进度。
