# gosh_alarm · 警报

版本 `0.1`，自动模式，适用于 Minecraft Java `1.20.1`、Forge `47.4.29`（`pack_format: 15`）单人关卡。必需依赖为 `gosh_core`、`gosh_spawn`、`gosh_enemy`、`gosh_chapter`，无可选依赖，以[注册声明](data/gosh_alarm/functions/api/register.mcfunction)为准。

**先看屏幕顶部的暴露条。** 敌人发现玩家后会按自身反应时间开火，目击报警另行计时。及时躲到掩体后能降低暴露值。正门开闸等剧情动作会直接触发警报。

## 无线电查询

[api/query_radio](data/gosh_alarm/functions/api/query_radio.mcfunction) 接收 `packet.context`。仅在包已激活且完整片区凭据吻合时返回 `ok:1b`。声光警报计时大于零时另有 `ringing:1b` 和最近报警来源 `source`。[无线电包](../gosh_radio/README.md)通过 `#gosh_radio:call/alarm` 读取，不触碰暴露计时、灯光和增援。战斗曲本身不表示已报警。

## 货仓断电

[清洁工](../gosh_enemy/README.md#清洁工伏击)由章节调度。断电后听见暗门、遇到清洁工，仍可能是整场无警报。他不参与目击上报，出击不触发警报，也不消耗派兵次数。

**拉闸后趁电工复电前进入主仓，整个内场都不会报警。** 从西门或正门进入都一样。守卫仍会发现玩家并还击，但不再累计暴露、监听枪声、呼叫增援或亮起警报灯。C4 破门和屠夫半血也不会触发最后警报。CP-40 重试保留入仓时的供电状态。

外围仍按原规则判定目击和枪声。刷卡开启正门卷帘时，即使断电也会请求一次**外围**警报。穿门切到断电主仓后，清除外围的提示和计时，不再续响。电工在进仓前合闸则恢复主仓的正常警报规则。

## 哪些行为会报警

| 来源 | 触发条件 | 玩家应对 |
|---|---|---|
| 目击 | 普通守卫连续目击 40 刻（约 2 秒），RS-05 无线电手 30 刻（约 1.5 秒），RS-06 广告牌哨兵 60 刻（约 3 秒） | 及时躲到能挡住视线的掩体后，留出消退时间 |
| 枪声 | 已启用片区内仍有存活敌人时，使用支持的枪械打出未消音的一发 | 提前装消音器。消音只防枪声报警，不防目击或敌人还击 |
| 货仓正门 | 正门读卡成功、卷帘开始开启时直接触发外围警报 | 想隐蔽进入请改走西门。西门外仍受目击与枪声判定 |
| 主仓最后警报 | 主仓有电时，防爆门实际炸开或屠夫首次降至半血，先发生者触发 | 两者在同一次主仓访问中共用一次强制警报 |

### 暴露条怎么算

[Enemy](../gosh_enemy/README.md) 提供本刻视线判定与成员编号。警报包为每名常驻敌人单独计分，满分 120。普通守卫每刻 +3，RS-05 +4，RS-06 +2。失去视线后每刻 -6（满值约 1 秒清零，归零即移除）。屏幕仅显示当前最高的一条（75% 以下为黄色，75% 及以上变红），多人目击不叠加，增援敌人不计暴露条。

假设普通守卫看到你 20 刻，暴露达 50%（60/120）。躲开 5 刻后降至 25%（30/120）。同一人再看到你 30 刻即报警。若换作此前未见过你的另一名守卫，他会从零开始计数。详见[目击计时](data/gosh_alarm/functions/internal/meter.mcfunction)。

### 枪声怎么识别

支持 M700、M9A4、MP5A5、M870、AK-47 和场景一彩蛋箱里的龙息 SPAS-12（`tacz:spas_12`）。彩蛋枪无需配装槽标记，和配装枪共用消音器判定。

系统比较相邻游戏刻同一玩家、同一快捷栏位、同一枪种、配装槽与枪口配件下的弹药总数（弹匣 + 膛内弹），合计正好减少 1 发才判定为开枪。切枪、拉栓（总数不变）与换弹（总数增加）不会触发。同一刻减少多发会漏判。详见[弹药采样](data/gosh_alarm/functions/internal/gun/tick.mcfunction)与[消音器清单](data/gosh_alarm/functions/internal/gun/muzzle.mcfunction)。

## 报警后会发生什么

- 警报触发时，[本区警报灯](data/gosh_alarm/functions/internal/lamps/sound.mcfunction)立即响一声，随后每 80 刻（约 4 秒）响一次。红条和闪灯持续 400 刻（约 20 秒），完整一轮共响 5 次。再次触发警报时沿用原有节奏。红条结束、切区或进入断电主仓时停止循环。
- 每次发声都以灯体中心为声源，越靠近越响。使用 `master` 声道的原版 `block.note_block.bit`，音调 1.15。传播范围在 1A、2B 约为 160 格，在 1B、2A 约为 112 格。
- 触发时先令当前片区警戒，再向 [Spawn](../gosh_spawn/README.md) 请求增援。同一场景同一轮共用一次增援机会。外围已派过人，进有电的主仓仍能报警，增援名额则已用完。实际出场人数还受容量与入口状态限制。
- 正式增援会跳过离玩家 12 格以内的入口和落脚点。入口过近、被堵或未加载时会尝试备用入口。所有入口都不可用时，可能只听到警报，看不到增援。
- 两个场景的增援都会[跟进玩家当前位置](../gosh_enemy/README.md#增援追击)。红条消失后，在场增援仍可继续追击。入口见[场景一点位](../../docs/第一章/scene1-points.md)和[场景二点位](../../docs/第一章/scene2-points.md)。
- 场景二首次派人时，有电最多 3 人。断电时只有外围能请求增援，最多 2 人，后续复电不补发。主仓有电且监控员阵亡后，普通警报（目击或枪声）会延后 100 刻（约 5 秒）触发。强制警报会取消等待并立即拉响。
- **红条结束后，守卫可能仍在战斗或搜索。** [敌人包](../gosh_enemy/README.md#片区警戒阶段)根据实际目击单独倒计时。持续目击可延长战斗，搜索时重新确认目标也会恢复战斗。这两种情况本身都不延长声光、不重复派兵。新的报警仍按上面的触发条件判断。
- 切换片区会重置本地计时。CP-50 取得账本后停止新警报。

## 安装与排查

将本包与全部必需包放入同一存档的 `datapacks/`（确保 `pack.mcmeta` 位于各包顶层），重进世界或执行 `/reload`。实机测试请在独立存档副本中操作。

| 命令 | 用途 |
|---|---|
| `/function gosh_alarm:api/status` | 查看运行状态（`active`/`standby`/`blocked`）、当前片区、暴露百分比、声光警报剩余刻数与最近响应 |
| `/function gosh_enemy:api/status` | 查看当前片区的敌人处于常态、战斗警戒还是搜索，以及剩余刻数 |
| `/function gosh_alarm:api/disable` | 暂停判定并清理当前提示（已生成的敌人仍由敌人包管理） |
| `/function gosh_alarm:api/enable` | 恢复判定。若处于 `blocked`，先补齐缺失依赖再 `/reload` |

### 常见问题排查
- 看不到暴露条时，先用 `/function gosh_alarm:api/status` 确认状态为 `active` 且已识别当前片区。断电主仓会退出警报判定并隐藏暴露条。再检查是否处于冒险/生存模式（创造与旁观模式不参与普通判定）、是否已离开整备区、剧情是否已授权当前片区，以及守卫是否确实具备视线。
- 开枪没有报警时，先确认当前片区启用了警报、仍有存活敌人，且不在断电主仓。再检查手里的枪是否在[识别清单](#枪声怎么识别)中、是否装了消音器。测试彩蛋枪时，先持稳再开一枪，确认相邻两刻弹药总数减少 1 发。

## 开发接口

本包订阅总管标签 `#gosh_core:register`、`#gosh_core:resolve`、`#gosh_core:publish`、`#gosh_core:report` 以及 `#minecraft:tick`。跨包调用统一使用 `storage gosh_protocol:call` 的 `packet` 与 `result`，同步调用后由调用方取走并清理结果。私有存储 `gosh_alarm:runtime`（运行态、上下文、观察与计时）、`gosh_alarm:state`（启用开关、已触发强制警报记录、最近响应）与 `gosh_alarm:work`（单刻临时数据）禁止其他包直接读写。

| 方向 | 接口 | 约定 |
|---|---|---|
| 被 Chapter 调用 | [`gosh_alarm:api/force`](data/gosh_alarm/functions/api/force.mcfunction) | 以存活且非旁观的在场玩家身份执行。`packet.source` 为 `chapter`。`reason` 在 `s2/2a` 填 `front`，在 `s2/2b` 填 `final`。`context` 须与 Spawn 当前完整上下文一致。正常接受返回 `{ok:1b}`，重复请求另带 `duplicate:1b`。断电或 CP-50 的有效 `final` 请求返回 `{ok:1b,suppressed:1b}`，让 Chapter 撤销待办，不记为已报警、不唤醒全区、不占增援名额。无效或警戒失败返回 `{ok:0b}` |
| 运维/测试调用 | `gosh_alarm:api/status` / `enable` / `disable` | 查看状态或切换启停，见上表 |
| 调用 Spawn | `gosh_spawn:api/observe_zone`、`gosh_spawn:api/request_reinforce` | 查询当前片区上下文。触发时先发 `alert_only:1b` 警戒，再发 `alert_only:0b` 请求增援，流程见[警戒与增援](data/gosh_alarm/functions/internal/trigger.mcfunction) |
| 调用 Enemy | `gosh_enemy:api/field/observe` | 获取本刻存活人数、常驻守卫视线判定与成员编号 |
| 调用 Chapter | `gosh_chapter:api/query_task`、`gosh_chapter:api/query_power` | 在 `2b` 通过 `query_task` 读取供电、阶段与监控员状态。普通和强制请求共用[主仓判定](data/gosh_alarm/functions/internal/warehouse.mcfunction)。在 `s2` 增援前通过 `query_power` 读取供电状态 |
