# gosh_interact · 关卡机关

版本 `0.1`，自动模式，适用于 Minecraft Java `1.20.1`、Forge `47.4.29`（`pack_format: 15`）单人关卡。必需依赖为 `gosh_core` 和 `gosh_chapter`，无可选依赖，见[注册声明](data/gosh_interact/functions/api/register.mcfunction)。完整游玩还需 Chapter 配套的敌人、刷怪、检查点与警报包。

靠近浮空提示文字，右键下方的交互区域即可操作。门禁卡、C4 和账本只需放在背包里。**刷卡只负责开门，走过门洞才会保存进度。** 本包负责交互实体、任务物品与门灯方块，[Chapter](../gosh_chapter/README.md) 负责剧情条件判定、存档与敌人片区切换。

## 第一章怎么玩

| 位置 | 操作 | 结果 |
|---|---|---|
| CP-15 地下交易厅 | 击杀怀特后，右键长桌领取仓库门禁卡 | 打开单向逃生通道。领卡不存档，地下残敌仍在 |
| 逃生出口 | 沿通道走出地面出口 | 保存 CP-20。回到肌肉车旁右键出发前往货仓 |
| CP-30 货仓外围 | 到站回满生命并[补足备弹和急救包](../gosh_checkpoint/README.md#玩法)，整备后离开安全区，按需去西翼配电箱断电 | 进入外围战斗，也可直接前往任一读卡器 |
| 西门或正门 | 右键读卡器刷卡，再穿过开启的对应门洞 | 西门立即开门。正门开闸约 3 秒，即使断电也触发外围警报。实际入仓后保存 CP-40 |
| CP-40 主仓 | 右键北侧防爆门安放 C4，5 秒倒计时内退至 4 格以外 | 爆破仅清除预设门体，过近会受爆炸伤害。主仓有电时，破门与屠夫半血共用一次最后警报 |
| 账本室 | 破门并击杀屠夫后，右键长桌领取加密账本 | 确认入包后保存 CP-50 并打开后门。停止新刷怪调度，场内残敌仍有威胁 |
| CP-50 撤离谷 | 携带本轮账本，右键接应皮卡驾驶室旁提示 | 通过核验后由章节包清退战场，播放[皮卡转场并回旅馆查看战绩](../gosh_chapter/README.md#皮卡撤离与旅馆结算) |

东装卸口没有刷卡器，只有清洁工经过时短暂打开。玩家仍须从西门或正门进入才能保存 CP-40。防爆前室的暗门会在清洁工进出时开启，离开门洞后关闭。C4 倒计时不会提前放人，成功爆破才出击。

机关包按 `api/query_task` 返回的 `bleach_doors.east` 和 `bleach_doors.secret` 控制两扇门。东门门槛与月台等高。暗门需要[清洁工脚本](../../kubejs/server_scripts/gosh_bleach.js)。门体与目标状态不符时，机关包给玩家添加一次性标签 `gosh.it.secret_open` 或 `gosh.it.secret_shut`。脚本核对两半门后静默切换开合并移除标签，保留伪装。旧存档门下残留的红石块会还原为磨制深板岩。爆破声和其他门的声音保持原样。断电不锁住清洁工。详见[清洁工入场和暗室](../../docs/第一章/scene2-points.md#清洁工入场和暗室)。

入口补给箱仍由 [Checkpoint](../gosh_checkpoint/README.md) 管理。场景一点位详见[场景一点位表](../../docs/第一章/scene1-points.md)。

## 断电与警报

场景一没有断电机关。场景二外围每轮可拉闸断电一次，拉闸后熄灭 47 盏主灯与配电箱指示灯，并关闭 300 个补光点（警报灯独立工作）。主仓普通守卫的首次目视距离降至原来的 3/4（向下取整，至少 1 格），但不影响已接敌的目标。

断电后，电工会从配电房北门出来，绕到你拉闸的东外墙。断电满 20 秒后，他必须站在外面的开关前且未交战才能合闸。你可以在门外拦截他，或趁复电前进入主仓。断电时进仓，两个入口都能避开主仓警报，守卫仍会开火。正门开闸触发的外围警报不会带入主仓。主仓有电时，监控员阵亡只推迟普通警报。增援人数与延时规则见[警报包](../gosh_alarm/README.md)。

## 重试与遗失物品

### 手册重开时收回任务物品

通过[行动手册确认重开](../gosh_chapter/README.md#重开与个人重生点)并成功回到起始小屋时，机关包收回玩家背包和副手里带任务标记的**货仓门禁卡、C4 炸药包、加密账本**，同时清除签发凭据、货仓会话和待补发记录。刚从地下长桌领卡、还没进货仓时也会收回门禁卡。

普通纸、烟火之星、书、悬赏档案、急救包和常规装备保留。彩蛋枪和金弹药盒由[章节包另行收回](../gosh_chapter/README.md#彩蛋装备)。箱内物品不变。丢在地上的物品遵循章节包的掉落物清理规则。

### 检查点重试规则
- 在 **CP-30** 重试会重置门体、灯光与本轮断电机会。正常出车或使用下方货仓测试入口均可获得有效任务物品。
- 在 **CP-40** 重试会回到西侧过渡间，保留入仓时的入口与供电状态。取消未完成的爆破、重新封门并恢复所需 C4。
- 在 **CP-50** 重试会回到后门外，保留已破门、屠夫阵亡与已取账本的状态，并恢复账本。

### 任务物品遗失处理
- 门禁卡遗失后，在 CP-20 右键肌肉车、在 CP-30 右键读卡器即可复核补领。C4 遗失时右键防爆门补领。补领后再点一次，才能出发、开门或安放 C4。
- 账本遗失后，回账本室右键长桌重新领取。
- 未取得领卡资格时，读卡器会提示先解决怀特并在交易厅领卡。此时尝试补领 C4 也会提示拿卡进仓。游戏内不再向玩家显示跳关命令，调试方法见[安装与排查](#安装与排查)。
- 背包已满时请先腾出空位再右键重试。自行复制同名物品无法替代当前玩家与本轮凭据。

## 安装与排查

将本包与同版本 Chapter 等配套包放入同一存档的 `datapacks/`（`pack.mcmeta` 位于各包顶层），重进世界或执行 `/reload`。下列调试入口会改动剧情进度，仅在独立测试副本中使用。

- `/goshchapter goto 20` 准备有效卡。`goto 30` 和 `goto 40` 准备卡和 C4。`goto 50` 只准备撤离所需的账本。`/function gosh_chapter:api/live/test_warehouse` 等同 `goto 30`。完整步骤见[章节跳关说明](../gosh_chapter/README.md#真实跳关与调试面板)。
- 每次访问只自动核验一次。首次装不下时会等背包变化再补发。已安装炸药或已破门时不会再发 C4。签发成功后再丢弃物品，按上面的遗失流程补领。

### 常见问题排查
- 如果没有交互提示或右键无响应，请确认玩家位于主世界、非旁观且存活，且依赖包均已加载并重载。靠近后等待交互点刷新。交互点每 5 刻检查一次，灯具和部分方块每 40 刻检查一次。
- 旧档停在 CP-30 时，直接走进仓库不会激活内场。请在外侧刷卡并穿过对应门洞，看到 CP-40 提示后再检查刷怪。如果人已在关着门的仓内，可先重试 CP-30。

## 开发接口

常规交互基于 `minecraft:interaction`、文字展示实体与[右键进度](data/gosh_interact/advancements)（触发后立即撤销以便重复响应）。本包每 5 刻检查一次在场存活非旁观玩家，按任务更新交互点和门体。货仓灯光和固定设施每 40 刻校准一次，未加载的区块会在加载后补齐。本包不提供独立的 `enable`/`disable`/`status` 命令，启停由总管自动管理。

本包订阅总管标签 `#gosh_core:register`、`#gosh_core:resolve`、`#gosh_core:publish`、`#gosh_core:report` 与 `#minecraft:tick`。跨包调用统一经 `storage gosh_protocol:call` 的 `packet` / `result` 同步完成（由调用方写入 `packet` 并在读取 `result` 后清理），所有操作以当前玩家为执行者。私有存储 `gosh_interact:runtime`（运行态 `info`）、`gosh_interact:state`（物品凭据与货仓访问会话）与 `gosh_interact:work`（单次处理临时数据）禁止外部读写。

| 方向 | 接口 | 输入与返回 |
|---|---|---|
| 被 Chapter 调用 | [`gosh_interact:api/end_run`](data/gosh_interact/functions/api/end_run.mcfunction) | 通过 `#gosh_chapter:call/interact/end_run` 接收 `from:"gosh_chapter"` 和 `run_id`。在重开收尾时核对局号，无需货仓会话。收回物品后返回 `{ok:1b}`。请求无效返回 `invalid_request`，局号缺失、不符或任务仍可游玩时返回 `invalid_run`。 |
| 被 Chapter 调用 | [`gosh_interact:api/verify`](data/gosh_interact/functions/api/verify.mcfunction) | `packet` 传 `run_id`、`card_source`。校验玩家背包内的门禁卡与本轮凭据，成功返回 `{ok:1b}`（若逃生通道区块已加载且确认开放，另带 `passage_open:1b`）。包未激活、玩家无效或凭据不符返回 `{ok:0b, reason:"invalid_card"}` |
| 被 Chapter 调用 | [`gosh_interact:api/warehouse`](data/gosh_interact/functions/api/warehouse.mcfunction) | `packet` 传 `run_id`、`visit`、`action`（`cut` / `restore` / `plant` / `blast` / `ledger` / `evac`）。核对玩家 UUID 与当前会话一致后执行方块/物品操作，通过 `result.ok` 告知 Chapter 能否提交剧情 |
| 调用 Chapter | `gosh_chapter:api/query_task` | 读取当前场景、阶段、任务凭据与货仓状态，用于交互点摆放与状态核验 |
| 调用 Chapter | `gosh_chapter:api/on_event` | 发送 `source:"interact"` 与交互事件。场景一使用 `table`、`depart`。场景二为 `power`、`west`、`front`、`plant`、`ledger`、`evac`（附带 `run_id` 与 `visit`） |

剧情击杀条件（如怀特、屠夫、电工、监控员）由 Chapter 接收 Enemy 角色事件后判定，不由本包直接检测。
