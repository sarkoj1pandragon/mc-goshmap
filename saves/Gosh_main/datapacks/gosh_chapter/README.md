# gosh_chapter

> **未检验**。正式流程仍需在独立 Forge 副本验收。

《红沙账本》第一章章节状态机包，版本 `0.2`，运行基准 Minecraft Java 1.20.1、Forge 47.4.29、`pack_format: 15`。

## 真实跳关与调试面板

只在独立测试副本使用。以有函数权限的存活玩家执行 `/function gosh_chapter:api/panel`，点击目标即可传送。此操作直接改写当前局的阶段、检查点、重生点与剧情事实，沿用已有局号和计时。没有进行中的章节时建立新局。与预留的模拟接口 `api/goto_*` 相互独立。

安装 [快捷命令脚本](../../kubejs/server_scripts/gosh_chapter.js) 后重启实例，使用 `/goshchapter` 或 `/goshchapter status` 打开面板。用 `/goshchapter goto 15` 直达车库，编号可选 0、10、15、20、30、40、50。`/goshchapter retry` 重试当前检查点，`/goshchapter restart` 进入原有整章重开确认，确认后会清理掉落物并回大厅。

调用方以玩家为执行者，向 `gosh_protocol:call packet` 写入 `{mode:"debug",stage:15}` 或 `{mode:"retry"}`，调用 `gosh_chapter:api/jump`。后者忽略外部阶段，只读本局检查点。成功返回 `{ok:1b,live:1b,stage:15,zone:"1b"}`，失败返回 `ok:0b` 和原因。要求 Chapter、Loadout、Spawn 和 Enemy 激活。模拟调试、转场中、旁观或死亡时拒绝。战斗跳转重新开轮，仍遵循目标片区的生成条件。退出战斗时停刷并清退旧成员。

阶段 0 返回 204 并解锁难度。阶段 30 以肌肉车旁出生点为中心，半径暂定 8 格。点击聊天里的「更换配装」打开整备面板。此时 `api/query_stage` 额外返回 `can_equip:1b`。离开即关闭当前会话，返回范围内不会再次开放。重试 30 可重新整备。

本入口用于实地测关。跳转与重试会调用 [玻璃恢复函数](data/gosh_chapter/functions/internal/restart/restore_glass.mcfunction) 执行 `goshrestore restore` 并执行 `kill @e[type=minecraft:item]` 清理已加载维度的掉落物（跨阶段切换时在离开旧区域前也会先清理一次，并在成功后经 `internal/tick` 延迟 2 tick 通过 [落地补清函数](data/gosh_chapter/functions/internal/jump/post_cleanup.mcfunction) 再补清一次，以覆盖重生回调与跨区刚加载区块；正式 0→10 出车抵达时同样会延迟 2 tick 补清，不动背包、容器和经验球；未加载区块的玻璃记录保留，待加载后再试）。不会自动发枪、补血、恢复备弹或重置机关，也不伪造门禁卡、账本和任务核验。测试前可先在 204 选好配装。正式固定配给与场景机关恢复仍待接入。

## 单人任务失败界面

将[模组台账](../../docs/modlist.md)里的 GOSH Checkpoint 放进实例 mods，完整重启游戏。使用本版 Chapter 及真实跳关所需的功能包，在独立测试副本开启死亡不掉落、关闭立即重生。保留原版死亡和重生流程。菜单在死亡后短暂禁用按钮，避免误触。

| 选择 | 重生后执行 |
|---|---|
| 重试检查点 | 读取本局保存节点，保留局号和计时。当前战斗片区开新轮，CP-30 重新开放安全整备 |
| 重新开始任务 | 再次确认后从 CP-10 开新局，计时归零，保留配装和难度 |
| 返回安全屋 | 再次确认后回 204 开新局，解锁难度并允许整备 |

与调试面板中经由 Spawn 返回大厅的旧重开流程分开。死亡菜单只调用 Chapter 公开函数，使用玩家执行上下文和 `gosh_protocol:call`。单人集成服务端的死亡事件调用 `api/death_menu`，成功返回 `{ok:1b,run_id:1,checkpoint:15}`。在原版重生事件中，模组将同一次死亡的两个编号和 `action`（`retry`、`restart` 或 `safehouse`）送到 `api/death_action`。Chapter 校验后调 `api/jump`。新局请求内部用 `fresh:1b`，在开轮成功后提交新局号。失效请求返回 `stale_death`，按钮选择只消费一次。

未开章、204、结案、转场中、模拟调试或接口不可用时沿用原版。三个死亡选项经 `api/jump` 均会恢复已加载区块内被子弹击碎的玻璃并清理已加载维度的地面掉落物。当前仅支持单人，死亡后不额外结算弹药、医疗、任务物品或场景机关。独立的检查点数据包及其恢复接口仍未实现。

## 当前能力

- Core 生命周期登记、解析、启用、停用和状态查询；登记为 `mode:"auto"`，首次安装默认 `enabled:1b`
- 持久章节状态（阶段、访问记录、在途操作与回执）和阶段查询
- 大厅开章 `api/start`：来源校验、204 室传送落点核验、局号递增和开章标题演出
- 204 室车门 0→10 出车：初检、60 tick 倒计时、结束时复检、传送到场景 1、抵达核验、开轮、锁档、关闭会话与提交阶段 10
- 停用与重载：`api/disable` 后 `/reload` 保持 `standby`，不会重新激活，也不会让出车倒计时卡在 `busy`
- 调试入口、重载恢复和白盒重置接口边界：未实装入口如实返回 `not_implemented` 或 `not_in_debug`

安装并 `/reload` 后，`gosh_protocol:catalog` 的 `current.status` 中应恰有一条 `id` 为 `gosh_chapter` 的条目。章节包以 `mode:"auto"` 登记：首次初始化 `gosh_chapter:state` 时默认写入 `enabled:1b`，已存在的 `enabled` 不会被重载覆盖；运行态为 `standby` 且 `enabled:1b` 时自动发布为 `active`。执行 `api/disable` 会把 `enabled` 置为 `0b` 并发布为 `standby`，此后再 `/reload` 仍保持 `standby`，直到再次执行 `api/enable`。`active` 只表示章节包已发布并启用，不代表第一章已开始。大厅的“开始第一章”入口只在 `gosh_chapter` 处于 `active` 时调用本包 `api/start`，`api/start` 不会静默启用已停用的章节包。单独测试 204 室时可临时执行 `api/disable`：章节包停用后，安全屋与整备按“未安装章节包”的方式放行。

## 开章 api/start

大厅以 `{from:"gosh_hub",chapter:1}` 调用。`api/start` 先把 `gosh_protocol:call packet` 复制到 `gosh_chapter:work packet` 并清空公共槽，再依次校验：

1. 执行者是玩家且来源为 `{from:"gosh_hub",chapter:1}`，否则返回 `{ok:0b,reason:"invalid_source"}`
2. 运行态为 `active` 且 `enabled:1b`，否则返回 `{ok:0b,reason:"inactive"}`（不会自动启用）
3. 本章节尚未开章，否则返回 `{ok:0b,reason:"already_started"}`
4. `gosh_safehouse` 在 `current.status` 中处于 `active`，否则返回 `{ok:0b,reason:"missing_service",missing:["safehouse"]}`

校验通过后调用 `#gosh_chapter:call/safehouse/tp`，并以 `execute at @s run function gosh_chapter:internal/scene/s0/arrive` 核验落点：必须位于主世界且处于 `x[-6,6]`、`y[-2,5]`、`z[-6,4]` 的 204 室到达区，204 室原点传送落点为 `(0.5, 0.0, -0.5)`。未通过时返回 `{ok:0b,reason:"arrival_unverified"}`，不提交任何开章状态。

确认抵达后才提交：移除 `pending`，读取 `state.next_run` 写入 `run.id`（缺失时兜底为 `1`），并用计分板 `gosh.ch.tmp` 把 `state.next_run` 递增 1；写入新的 `run`（阶段 0、检查点 0、场景 `safehouse`、`settled:0b`、`elapsed:0`、空 `facts` 与两关 `visits`）。章节进度跟随存档，换玩家继续时忽略旧存档的 `owner` 字段。随后补发大厅交接后跳过的开章演出：点击音效、`title times 10 50 15`、标题“第一章 · 红沙账本”和副标题“汽车旅馆 204 室”。成功返回 `{ok:1b,stage:0,arrival:"verified"}` 并附带 `run_id`。

## 0→10 出车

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
| 章节运行态不是 `active` 或 `enabled` 不是 `1b` | `inactive` | `章节模块未激活，暂不出车。` |
| 第一章尚未开始 | `not_started` | `第一章尚未开始，请先在大厅开始。` |
| 已开始但不在阶段 0 | `wrong_stage` | `当前章节阶段无法出车。` |
| 已有在途 `pending` | `busy` | `出车准备中，请稍候。` |
| 不在 204 室车门范围 | `not_at_door` | `请先回到 204 室车门旁。` |
| 缺少正式服务 | `missing_service` | `暂不出车，缺少正式服务：`，随后逐行列出缺项；`result.missing` 保存 `gosh_enemy`、`gosh_spawn`、`safehouse`、`loadout` |
| 整备未通过 | `not_ready` | 未选整备、配发装备不完整或整备未就绪；`result.detail` 保留整备原因。安全屋已先行做过一次整备初检，本条主要在倒计时复检或直调时触发 |

受理成功返回 `{ok:1b,accepted:1b,stage:0,seconds:3}`，并提示“出车已受理，3 秒后出发。”。倒计时取消、抵达提醒与步骤重试提示以代码中的 `tellraw` 为准。

## 片区调度

正式出车和车库切区由 Chapter 发起。每个游戏刻只选一名在线玩家推进共享流程，每 5 tick 请求一次当前片区。此处仍按单人流程处理，未实现多人同步。调试、停用、玩家离线和未开章时停止调度。Spawn 通过 `api/authorize_spawn` 同步核对本次指令，过期请求无效。关卡点位、楼梯底检测、调参和失败重试见 [Spawn](../gosh_spawn/README.md)。

| 已提交阶段 | Chapter 指令 |
|---|---|
| 10 | 1A。进入车库地面内侧后请求 1B，收齐回执才原地保存 15 |
| 15 | 1B，仍按楼梯底与室内距离条件生成 |
| 20 | 逃生出口，停刷 |
| 30 | 真实跳关先进入整备区，离开后才启用 2A |
| 40 | 2B |
| 50 或结案 | `off`，关闭并清退 |

后半段只消费已确认的阶段与访问轮次。现有剧情入口到 15 为止，取卡、切关、门禁和结案事件尚未接通。仅走到货仓坐标无法触发 2A 或 2B。

## 重开与个人重生点

[行动手册](../gosh_spawn/README.md#用行动手册重新开始) 使用 `gosh_restart` 触发器。值 1 请求重开，2 确认，3 补领。开章、重载和死亡重生时检查背包，用 `goshRestart:1b` 识别本包的成书。已有手册时不重复发放。背包满时允许腾出位置后点击补领，也可直接从聊天栏重开。

| 时机 | 个人重生点 |
|---|---|
| 从小屋终端开章，核验抵达 204 室 | 安全屋出生标记所在方块，当前为 `0 0 -1` |
| 车门出发，核验抵达加油站 | 第一章加油站入口 `-20 0 -374`，对应传送落点 `-19.5 0 -373.5` |
| 确认重开并抵达小屋 | 相对小屋原点 `~ ~1 ~7` 的南门外木板，当前为 `-80 0 7`，面朝北 |

仅设置执行玩家的个人重生点，世界出生点不变。旧存档缺少重生点标记时，玩家上线后按已提交的阶段补设。死亡不重开，也不重置敌人轮次。

手册经 Spawn 的两个公开入口发起请求。Spawn 通过 `#gosh_spawn:call/chapter/restart` 回调 `gosh_chapter:api/restart`，请求为 `{from:"gosh_spawn",confirm:0b}`，确认时改为 `confirm:1b`。请求和确认均不校验开章玩家的 UUID。调试、出车转场、死亡或旁观时拒绝。确认绑定局号和阶段，超时、重载、阶段变化或使用后失效。

1. 检查小屋、安全屋、整备、Spawn、Enemy 服务与小屋门前落点。沿用当前局号与轮次发送 `zone:"off"`。停刷后记录 `pending{kind:"restart",step:"stopped"}`，暂停旧局扫描和计时。阶段 0 尚未出车，跳过停刷。
2. 传送至起始小屋门前，核验抵达并设置个人重生点。关闭会话后记录 `step:"closed"`。调用 `api/unlock_difficulty` 解除难度锁，保留难度值与配装。
3. 解锁成功后，[重开收尾函数](data/gosh_chapter/functions/internal/restart/finish.mcfunction) 先调用 [玻璃恢复函数](data/gosh_chapter/functions/internal/restart/restore_glass.mcfunction) 执行 `goshrestore restore`，再执行 `kill @e[type=minecraft:item]`。清理范围包括所有已加载维度的掉落物，不区分来源，玩家扔在地上的物品也会消失。背包、容器和经验球不在该选择器范围内。未加载区块里的掉落物不会被清理。
4. 清空本局进度和历史，收回行动手册，返回 `{ok:1b,started:0b,arrival:"hub"}`。阶段查询恢复 `not_started`。下一次在小屋开章才分配新局号，下一次出车才开启新轮次。

玻璃恢复需要 [KubeJS 玻璃脚本](../../kubejs/README.md#玻璃记录与恢复)。命令独立放在子函数中，未注册时该子函数可能加载失败，重开主流程仍继续清理掉落物并结束本局。未加载区块的玻璃记录会保留，加载后可手动重试。重开成功只确认章节状态已重置，不保证每处玻璃都恢复。未选择死亡恢复选项的普通死亡和取消确认不会执行这两项清理。

预检失败不会清退敌人。若停刷未获确认，返回 `stop_failed`。停刷后遇到 `hub_unavailable`、`arrival_unverified`、`close_failed` 或 `unlock_failed`，旧局进度暂存，已清退的敌人不会自动恢复。修复对应服务后重新请求并确认，跳过已确认的停刷与关会话步骤，再次核验落点。重载本身不会发起重开。

## 依赖与状态

硬依赖为 `gosh_core`；`gosh_hub`、`gosh_safehouse`、`gosh_loadout`、`gosh_enemy`、`gosh_spawn`、`gosh_alarm`、`gosh_checkpoint`、`gosh_interact`、`gosh_radio` 在注册信息中列为可选依赖，发布时按 `gosh_protocol:catalog` 的 `current.ready` 把缺失项写入 `runtime.info.optional_missing`。出车初检实际要求安全屋、Spawn 与敌人包处于 `active`（整备激活时强制校验），缺少对应服务会返回 `missing_service`。跨包只通过公开 `api/*`、`#gosh_*` 函数标签和 `storage gosh_protocol:call`（只读 `gosh_protocol:catalog` 公开清单）通信：

- `gosh_safehouse`：`api/tp`、`api/close_sessions`；`tp` 没有抵达回执，章节自行核验落点
- `gosh_loadout`：`api/check_ready`、`api/lock_difficulty`、`api/unlock_difficulty`、`api/close_session`
- `gosh_spawn` 提供 `api/prepare_scene`、`api/set_zone_state`、`api/restart` 与 `api/restart_confirm`。Enemy 的正式关卡接口由 Spawn 调用。

章节状态保存在 `gosh_chapter:state`：`enabled`、`next_run`、`next_op`、`debug`、`history`、`resets`、`sandbox`（调试局，`debug:1b` 时存在）、`run{id,started,chapter_stage,checkpoint,scene,settled,elapsed,visits,facts}` 与单笔 `pending{kind,from,to,scene,step,elapsed,death,op,run_id,base_round,target_round,clear_epoch,target,loadout_used,receipts,warned}`。`gosh_chapter:runtime` 保存生命周期发布状态。计时只在阶段 10 提交后且 `run.settled:0b`、有玩家在线时累加，阶段 0 与已结案状态不计时。

`api/query_stage` 的结果：运行态未激活、或 `enabled` 不为 `1b` 返回 `inactive`，未开始返回 `not_started`，存在在途操作返回 `busy`，否则返回 `{ok:1b,stage:<chapter_stage>}`。未在大厅正式开章（`run.started:0b`）时保持 `not_started`；204 室整备只在正式阶段 0 开放，单独测试 204 室时可先用 `api/disable` 临时停用章节包。

## 已知边界

- 车库之后的主线推进尚未实装：`api/on_event`、`api/reset_level` 始终返回 `{ok:0b,reason:"not_implemented"}`，且不修改 `run.*` 与 `next_op`；`internal/event/stage_*` 七个文件只保留安全骨架，各自返回 `not_implemented`。
- `api/goto_*`（含 `api/debug/goto_*`）、`api/debug/event`、`api/debug/fail_next` 在非调试态返回 `{ok:0b,reason:"not_in_debug"}`，在调试态返回 `{ok:0b,reason:"not_implemented"}`，不再改写 `sandbox.stage` 或记录调试失败注入；`api/debug/back`、`api/debug/inspect` 在非调试态返回 `not_in_debug`，调试态保持既有的占位回执。
- `internal/reset/*` 与 `internal/debug/{inject,snapshot,restore}` 保留为安全的 `not_implemented` 单行骨架；`api/retry_checkpoint` 仍按缺项返回 `missing_service`。
- 单章事件、检查点、警报、机关与无线电的正式接入尚未完成。

## 验证

```mcfunction
/reload
/datapack list enabled
/data get storage gosh_protocol:catalog current.status
/function gosh_chapter:api/status
/function gosh_chapter:api/query_stage
/data get storage gosh_chapter:state
/function gosh_chapter:api/disable
/reload
/function gosh_core:api/status
/function gosh_chapter:api/enable
/function gosh_safehouse:api/tp
```

`/reload` 后应能查到 `id` 为 `gosh_chapter` 的条目，首次安装为 `state:"active"`；执行 `api/disable` 后再 `/reload`，目录中仍为 `standby`，`api/query_stage` 返回 `{ok:0b,reason:"inactive"}`，再次 `api/enable` 恢复 `active`。第一章未开始（`run.started:0b`）时 `api/query_stage` 返回 `{ok:0b,reason:"not_started"}`。站在 204 室车门旁右键车辆时，应进入 `api/depart_request` 初检：条件满足则提示“出车已受理，3 秒后出发。”，缺项或未就绪时按上表提示并保持原阶段。若日志出现 `Failed to load function gosh_chapter:*`，说明函数解析失败或文件未完整同步；本包 `minecraft:load`/`minecraft:tick` 标签使用必选引用，标签失效时会同时阻断其他功能包的 tick/load 函数，需先修正函数或移除本包。缺失服务时返回 `missing_service` 或 `no_reply`，不会伪造进度。
