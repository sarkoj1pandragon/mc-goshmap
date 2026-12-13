# gosh_safehouse — 汽车旅馆 204 室安全屋功能包

严格遵循 `docs/02-style-guide.md` 美术风格与 `docs/06-功能包架构.md` 规范制作（MC 1.20.1 原版 16×16 像素风建筑 + TaCZ 发光挂板武器展示墙）。

## 美术与场景元素
- **荒漠地表与公路**：红沙 / 红砂岩 / 粗泥 / 枯萎灌木 / 仙人掌 + 深灰柏油双车道公路、黄色双实线、金属防撞护栏与高杆路灯。
- **汽车旅馆 204 室**：风化陶瓦与平滑砂岩立面、锈铜/深板岩波纹金属屋顶、屋顶空调外机、百叶窗、褪色青/品红/暖黄霓虹檐带与路边 `ROUTE 66 MOTEL` 高架霓虹招牌。
- **室内整备区**有独立隔断卫生间、旧双人床、复古小电视、讲台《悬赏档案 #01》、东墙 5×2 TaCZ 发光挂板（五把武器错落展示）、弹药急救补给桌与无线电。
- **门口静态肌肉车**：纯原版 16×16 手拼黑色美式肌肉车（预留 `gosh_chapter` 出击交互）。

## 依赖关系
安装必选的 `gosh_core`、对应版本的 TaCZ（提供东墙 `tacz:glow_gun_pegboard` 发光挂板）和本包即可建造 204 室。未启用整备包时，发光挂板使用原版物品作占位。完整整备需要另装 [gosh_loadout](../gosh_loadout/README.md)。

| 可选功能包 | 已激活时 | 缺失或停用时 |
|---|---|---|
| `gosh_loadout` | 展示五件装备，提供双槽整备、备弹、补给难度和出车实物检查 | 展示五件原版占位物，交互提示整备不可用，出车跳过整备检查 |
| `gosh_chapter` | 查询阶段，接收出车请求并负责倒计时和切关 | 可在安全屋整备。车门只提示暂不出车，补给难度保持原状态 |
| `gosh_checkpoint` | 接收补给桌的医疗请求，计划补至 2 个战地急救包 | 提示医疗不可用，备弹独立结算 |
| `gosh_enemy` | 预留场景联动 | 不影响 204 室 |

总管发布阶段用 `current.ready` 识别可选缺失。运行时按 `current.status` 的 `active` 状态调用。用本包的 `api/status` 可查看 `optional_missing` 和 `optional_inactive`。

## 204 室玩法

1. 右键北侧简报桌领取三页《悬赏档案 #01》。未锁定时可在聊天里选简单、普通或困难三档补给难度，与小屋的世界难度独立。
2. 右键东墙任一展示位，打开五选二整备面板。右键东南角补给桌补足备弹，并独立请求医疗补给。房内四处装饰容器均已上锁。
3. 右键门口肌肉车。连续点击有 40 tick 冷却。整备在线时必须携带至少一件与已选型号匹配的正式配发物品。未选、缺少实物、接口异常有不同提示，均取消请求。

按钮使用 `/trigger gosh_sh` 和 `/trigger gosh_lo`，普通玩家无需 OP。非创造玩家须与对应交互体同维度且不超过 8 格。章节在线时只有阶段 0 可以整备。离屋、超距操作、停用、重载和成功出车都会使相应旧按钮失效。

## 更新旧存档

备份世界后替换存档 `datapacks/` 中的同名包，执行 `/reload`。**已有 204 室无需重建。** 旧锚点和房间区块加载后，首次刷新会自动执行迁移（`v1 -> v2 -> v3`）：对齐锚点，补齐容器锁与讲台成书，校正 `ROOM 204` 门牌与路边霓虹标牌位置，并将东墙展示框替换为 5×2 TaCZ 发光挂板及防误拿交互体。程序保留建筑与容器内容，写入 `schema_version:3`。再次加载只刷新展示。可用 `/data get storage gosh_safehouse:state` 查看版本。

新建时会向下对齐坐标，覆盖场地、设置世界出生点和黄昏氛围。非原点测试可在独立世界执行 `/execute positioned 100 10 100 run function gosh_safehouse:api/install`。当前只支持一个 204 室实例。

## 公开命令（`gosh_safehouse:api/*`）
- `/function gosh_safehouse:api/install_origin` — 在 `world` 默认出生点 `(0, 0, 0)` 建造安全屋（地表层 `y=-1`，站立面 `y=0`）
- `/execute positioned <x> <y> <z> run function gosh_safehouse:api/install` — 在任意坐标建造安全屋（`y` 为站立地面高度）
- `/function gosh_safehouse:api/tp` — 传送回 204 室安全屋内部
- `/function gosh_safehouse:api/briefing` — 领取《悬赏档案 #01》成书
- `/function gosh_safehouse:api/atmosphere` — 锁定美西荒漠黄昏氛围（突出红沙与霓虹对比）
- `/function gosh_safehouse:api/rebuild` / `remove` — 原地重建 / 移除安全屋
- `/function gosh_safehouse:api/enable` / `disable` / `status` — 启用 / 暂停 / 查询状态
- `/function gosh_safehouse:api/refresh_rack` — 刷新展示，区块尚未就绪时保留刷新请求
- `/function gosh_safehouse:api/close_sessions` — 同时关闭补给难度和武器整备会话
- `/function gosh_safehouse:api/close_difficulty` — 仅关闭补给难度会话，供整备包恢复或重置时调用

## 对接约定

- 建造结束后在锚点调用 `#gosh_safehouse:on_build`。本包订阅 `#gosh_loadout:on_state_change`，立即切换真实展示物与原版占位物。
- `#gosh_safehouse:loadout_open`、`loadout_resupply`、`loadout_check_ready`、`loadout_set_difficulty`、`loadout_provide_rack`、`loadout_close_session` 由整备包实现。返回结构见[整备接口](../gosh_loadout/README.md)。
- 章节包订阅 `#gosh_safehouse:chapter_query_stage` 和 `#gosh_loadout:query_stage`。阶段查询应返回 `{ok:1b,stage:0}` 等整数阶段。接口无效时不开放整备。
- 通过初检后，`#gosh_safehouse:chapter_depart_request` 接收 `{from:"motel_204"}`。章节包负责去重、3 秒倒计时、切关前复检及成功后调用 `gosh_loadout:api/lock_difficulty` 和 `gosh_safehouse:api/close_sessions`。本包不会自行切关或锁档。
- `#gosh_safehouse:checkpoint_safehouse_medkit` 接收相同的来源参数，检查点包负责医疗发放和限领，回传 `{ok:1b}` 或失败原因。未安装的可选服务均通过空标签降级。
