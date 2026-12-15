# gosh_safehouse — 汽车旅馆 204 室安全屋功能包

Minecraft Java 1.20.1 · `pack_format: 15` · v2.2

严格遵循 `docs/02-style-guide.md` 美术风格与 `docs/06-功能包架构.md` 规范制作（MC 1.20.1 原版 16×16 像素风建筑 + TaCZ 发光挂板武器展示墙）。

## 美术与场景元素
- **荒漠地表与公路**：红沙 / 红砂岩 / 粗泥 / 枯萎灌木 / 仙人掌 + 深灰柏油双车道公路、黄色实线、金属防撞护栏与高杆路灯。
- **汽车旅馆 204 室**：风化陶瓦与平滑砂岩立面、锈铜/深板岩波纹金属屋顶、屋顶空调外机、百叶窗、褪色青/品红/暖黄霓虹檐带与路边 `ROUTE 66 MOTEL` 高架霓虹招牌。
- **室内整备区**有独立隔断卫生间、旧双人床、复古小电视、讲台《悬赏档案 #01》、东墙 5×2 TaCZ 发光挂板（五把武器错落展示）、弹药急救补给桌与无线电。
- **门口静态肌肉车**：纯原版 16×16 手拼黑色美式肌肉车（预留 `gosh_chapter` 出击交互）。

## 依赖关系
安装必选的 `gosh_core`、对应版本的 TaCZ（提供东墙 `tacz:glow_gun_pegboard` 发光挂板）和本包即可建造 204 室。未启用整备包时，发光挂板使用原版物品作占位。完整整备需要另装 [gosh_loadout](../gosh_loadout/README.md)。

| 可选功能包 | 已激活时 | 缺失或停用时 |
|---|---|---|
| `gosh_loadout` | 展示五件装备，提供双槽整备、备弹和出车实物检查 | 展示五件原版占位物，交互提示整备不可用，出车跳过整备检查 |
| `gosh_chapter` | 查询阶段，接收出车请求并负责倒计时和切关 | 可在安全屋整备。车门只提示暂不出车，补给难度保持原状态 |
| `gosh_checkpoint` | 接收补给桌的医疗请求，计划补至 2 个战地急救包 | 当前提示医疗模块未激活，不发急救包；备弹独立结算 |
| `gosh_enemy` | 仅声明预留解耦，不负责敌人管理 | 不影响 204 室 |

总管发布阶段用 `current.ready` 识别可选缺失。运行时按 `current.status` 的 `active` 状态调用。用本包的 `api/status` 可查看 `optional_missing` 和 `optional_inactive`。

## 204 室玩法

1. 右键北侧简报桌领取三页《悬赏档案 #01》。补给难度不再由安全屋调整，统一由起始小屋控制。
2. 右键东墙任一展示位，打开五选二整备面板。右键东南角补给桌补足备弹，并独立请求医疗补给。房内四处装饰容器均已上锁。
3. 右键门口肌肉车。连续点击有 40 tick 冷却。整备在线时必须携带至少一件与已选型号匹配的正式配发物品。未选、缺少实物、接口异常有不同提示，均取消请求。

东墙整备面板按钮使用 `/trigger gosh_lo`，普通玩家无需 OP。非创造玩家须与对应交互体同维度且不超过 8 格。章节在线时只有阶段 0 可以整备。离屋、超距操作、停用、重载和成功出车都会使旧按钮失效。

## 更新旧存档

备份世界后替换存档 `datapacks/` 中的同名包，执行 `/reload`。**已有 204 室无需重建。** 旧锚点和房间区块加载后，首次刷新会自动执行迁移（`v1 -> v2 -> v3 -> v4`）：对齐锚点，补齐容器锁与新版讲台成书，校正 `ROOM 204` 门牌与路边霓虹标牌位置，将东墙展示框替换为 5×2 TaCZ 发光挂板及防误拿交互体，并清理旧安全屋难度会话。程序保留建筑与容器内容，写入 `schema_version:4`。再次加载只刷新展示。可用 `/data get storage gosh_safehouse:state` 查看版本。

新建时会向下对齐坐标，覆盖场地、设置世界出生点和黄昏氛围。非原点测试可在独立世界执行 `/execute positioned 100 10 100 run function gosh_safehouse:api/install`。当前只支持一个 204 室实例。

## 公开命令（`gosh_safehouse:api/*`）
- `/function gosh_safehouse:api/install_origin` — 在主世界 `minecraft:overworld` 默认出生点 `(0, 0, 0)` 建造安全屋（地表层 `y=-1`，站立面 `y=0`）
- `/execute positioned <x> <y> <z> run function gosh_safehouse:api/install` — 在主世界 `minecraft:overworld` 的指定坐标建造安全屋（`y` 为站立地面高度）
- `/function gosh_safehouse:api/tp` — 传送回 204 室安全屋内部
- `/function gosh_safehouse:api/briefing` — 领取《悬赏档案 #01》成书
- `/function gosh_safehouse:api/atmosphere` — 锁定美西荒漠黄昏氛围（突出红沙与霓虹对比）
- `/function gosh_safehouse:api/rebuild` / `remove` — 原地重建 / 移除安全屋
- `/function gosh_safehouse:api/enable` / `disable` / `status` — 启用 / 暂停 / 查询状态
- `/function gosh_safehouse:api/refresh_rack` — 刷新展示，区块尚未就绪时保留刷新请求
- `/function gosh_safehouse:api/close_sessions` — 关闭当前武器整备会话

> 总管生命周期回调 `api/register`、`resolve`、`publish`、`report` 通过 `#gosh_core:*` 标签自动调度。

## 对接约定与存储

- 建造结束后在锚点调用 `#gosh_safehouse:on_build`（预留接口，当前为空标签）。本包订阅 `#gosh_loadout:on_state_change`，立即切换真实展示物与原版占位物；同时订阅 `#gosh_hub:safehouse_tp`（挂载 `gosh_safehouse:api/tp`）接收起始小屋入室传送。
- `#gosh_safehouse:loadout_open`、`loadout_resupply`、`loadout_check_ready`、`loadout_provide_rack`、`loadout_close_session` 由整备包实现。返回结构见[整备接口](../gosh_loadout/README.md)。
- 章节包订阅的 `#gosh_safehouse:chapter_query_stage`（预留接口，当前仅由补给桌调用）、`#gosh_safehouse:chapter_depart_request`（预留接口）以及 `#gosh_loadout:query_stage`（预留接口，东墙武器架通过整备包调用）尚未接入实现。当前仅在章节包 `active` 时查询，整备只接受 `{ok:1b,stage:0}`；启用但无有效回执时不开整备，未启用章节时保留独立整备。
- 通过初检后，`#gosh_safehouse:chapter_depart_request`（预留接口）接收 `{from:"motel_204"}`。章节包负责去重、3 秒倒计时、切关前复检及成功后调用 `gosh_loadout:api/lock_difficulty` 和 `gosh_safehouse:api/close_sessions`。本包不会自行切关或锁档。
- `#gosh_safehouse:checkpoint_safehouse_medkit`（预留接口）接收相同的来源参数，检查点包尚未接入，现有补给桌独立结算备弹和医疗提示。`tp` 不返回抵达回执；`close_sessions` 的 `{ok:1b}` 不验证整备包的下游回执。车门当前冷却 40 tick，章节未激活时只提示，激活后发请求但不消费受理回执。

| 数据位置 | 内容 |
|---|---|
| `gosh_safehouse:runtime` | 运行态状态、可选依赖缺失/未启用清单、出车初检标记 `can_depart` 与待刷新队列 |
| `gosh_safehouse:state` | 启用偏好 `enabled`、安装坐标、数据结构版本 `schema_version:4` 等持久状态 |
| `gosh_safehouse:work` | 跨包调用与迁移过程中的临时工作区 |
| `gosh.sh.in`、`gosh.sh.prompt`、`gosh.sh.car_cd` | 玩家是否在 204 室内标记、进屋提示防重复标记与车门 40 tick 冷却计分板 |
