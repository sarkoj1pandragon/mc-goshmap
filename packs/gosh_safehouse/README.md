# gosh_safehouse — 汽车旅馆 204 室安全屋功能包

进 204 室后，先去东墙选枪，再去东南角拿补给。准备好了就右键门口的黑车，在车门旁等 3 秒。

## 204 室玩法

| 去哪儿 | 右键能做什么 |
|---|---|
| 北边的简报桌 | 拿到《悬赏档案 #01》。第一页认人，第二页看路线，第三页查装备和[各难度的急救包数量](../gosh_checkpoint/README.md#玩法) |
| 东墙的枪架 | 从五把枪里选两把。想省事就点聊天栏里的[配装预设](../gosh_loadout/README.md#玩家流程) |
| 东南角的补给桌 | 补齐备弹和[急救包](../gosh_checkpoint/README.md#玩法)。房里另外四个上锁的容器只是摆设 |
| 门口的黑色肌肉车 | 出发去加油站。倒计时结束前别离开车门，走远了就得再点一次 |

**车开不走？** 先确认你已经在起始小屋点过「开始第一章」，身上还带着至少一把从枪架选的配发枪。刚点过车门要等 2 秒才能再点。如果聊天栏提示缺少功能包，按下面的表检查安装。

难度在起始小屋选。选枪不用管理员权限。离开房间或离枪架超过 8 格后，回到枪架旁重新右键就能打开新面板。

线人会提醒你选枪、带上武器。补给桌、武器架和车门的故障提示各自标明位置。若无法补弹或领取急救包，按[依赖关系](#依赖关系)检查对应功能包。

## 更新旧存档

**已有 204 室不用重建。** 先备份存档，替换副本里 `datapacks/` 下的同名包，执行 `/reload`，再进一次房间。建筑和箱子里的东西会保留。

首次加载旧房间时，程序会自动校正房间位置标记、门牌和霓虹招牌，补上容器锁和新版任务书，把东墙展示框换成 5×2 发光挂板，并清掉旧版难度按钮。用 `/data get storage gosh_safehouse:state` 查到 `schema_version:4` 就表示升级完成（v1 → v2 → v3 → v4）。

**已经拿过的档案也会更新。** 载入时检查单人玩家的快捷栏、背包和副手。204 室所在区块加载后，再检查原来的讲台。只有书名为《悬赏档案 #01》、作者为线人且含旧版配给页的成书才会原位换页。不会重发书、改物品槽、重置讲台页码或触发领档案的通讯。放在箱子里的旧书不会自动更新，可到简报桌重新领一本。

新领的书由[发书函数](data/gosh_safehouse/functions/internal/briefing.mcfunction)提供，讲台和旧书共用[换页用的书稿](data/gosh_safehouse/functions/internal/briefing_data.mcfunction)。修改正文时保持两者一致。旧书按[配给页原文](data/gosh_safehouse/functions/internal/migrate/briefing.mcfunction)匹配，[物品修饰器](data/gosh_safehouse/item_modifiers/briefing_pages.json)只替换书页。

## 依赖关系
安装必选的 `gosh_core`、对应版本的 TaCZ（提供东墙 `tacz:glow_gun_pegboard` 发光挂板）和本包即可建造 204 室。未启用整备包时，发光挂板使用原版物品作占位。完整整备需要另装 [gosh_loadout](../gosh_loadout/README.md)。

| 可选功能包 | 已激活时 | 缺失或停用时 |
|---|---|---|
| `gosh_loadout` | 展示五件装备，提供双槽整备、备弹和出车实物检查 | 展示五件原版占位物，交互提示整备不可用，出车跳过整备检查 |
| `gosh_chapter` | 查询阶段，接收出车请求并负责倒计时和切关 | 可在安全屋整备。车门会提示第一章未启用，补给难度保持原状态 |
| [gosh_checkpoint](../gosh_checkpoint/README.md) | 补给桌按整备难度补足急救包，保留超额 | 提示医疗模块未激活，备弹独立结算 |
| [gosh_radio](../gosh_radio/README.md) | 领档案后在独立 HUD 接入线人 | 仍发书，在聊天栏提示选枪出发 |
| `gosh_enemy` | 预留接口，安全屋不会刷敌人 | 不影响 204 室 |

总管发布阶段用 `current.ready` 识别可选缺失。运行时按 `current.status` 的 `active` 状态调用。用本包的 `api/status` 可查看 `optional_missing` 和 `optional_inactive`。

Minecraft Java 1.20.1 · `pack_format: 15` · v2.3

## 美术与场景元素
- **荒漠地表与公路**：红沙 / 红砂岩 / 粗泥 / 枯萎灌木 / 仙人掌 + 深灰柏油双车道公路、黄色实线、金属防撞护栏与高杆路灯。
- **汽车旅馆 204 室**：风化陶瓦与平滑砂岩立面、锈铜/深板岩波纹金属屋顶、屋顶空调外机、百叶窗、褪色青/品红/暖黄霓虹檐带与路边 `ROUTE 66 MOTEL` 高架霓虹招牌。
- **室内整备区**有独立隔断卫生间、旧双人床、复古小电视、讲台《悬赏档案 #01》、东墙 5×2 TaCZ 发光挂板（五把武器错落展示）、弹药急救补给桌与无线电。

门口的黑色肌肉车用原版方块搭成。右键车门后，由[章节包](../gosh_chapter/README.md#010-出车)检查出车条件。通过检查才会听到关门和点火声。倒计时中离开车门，引擎声就会停下。再次点击不会叠放车声。

## 公开命令（`gosh_safehouse:api/*`）

**建造、重建和移除会改动地图，只在独立测试副本里操作。** 新建时会向下对齐坐标，覆盖场地、设置世界出生点和黄昏氛围。非原点测试可在独立世界执行 `/execute positioned 100 10 100 run function gosh_safehouse:api/install`。当前只支持一个 204 室实例。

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
- 章节包订阅的 `#gosh_safehouse:chapter_query_stage`（由补给桌调用）、`#gosh_safehouse:chapter_depart_request`，以及整备包转发的 `#gosh_loadout:query_stage`（由东墙武器架调用），由仓库内未检验的章节草稿挂载实现。章节包 `active` 时查询阶段：`{ok:0b,reason:"not_started"}` 与 `{ok:1b,stage:0}` 均按阶段 0 放行；其他阶段或无有效回执时不开整备和补给；章节未启用时保留独立整备。
- 通过初检后，`#gosh_safehouse:chapter_depart_request` 接收 `{from:"motel_204"}`。章节包负责去重、3 秒倒计时、切关前复检及成功后调用 `gosh_loadout:api/lock_difficulty` 和 `gosh_safehouse:api/close_sessions`。本包不会自行切关或锁档。
- `#gosh_safehouse:call/radio/say` 可选调用 `gosh_radio:api/say`。仅在领档案时发送简报事件，收到成功响应后省略同一句聊天提示。缺少服务端桥接或未在 204 室时保留原提示。
- `#gosh_safehouse:checkpoint_safehouse_medkit` 由 [检查点包](../gosh_checkpoint/README.md)的 `api/safehouse_medkit` 订阅，接收 `{from:"motel_204"}`。补给桌分别请求备弹和急救包，整备面板只请求备弹。
- `tp` 不返回抵达回执。`close_sessions` 的 `{ok:1b}` 不验证整备包的下游回执。车门当前冷却 40 tick，章节未激活时只提示，激活后发请求但不消费受理回执。

| 数据位置 | 内容 |
|---|---|
| `gosh_safehouse:runtime` | 运行态状态、可选依赖缺失/未启用清单、出车初检标记 `can_depart` 与待刷新队列 |
| `gosh_safehouse:state` | 启用偏好 `enabled`、安装坐标、数据结构版本 `schema_version:4` 等持久状态 |
| `gosh_safehouse:work` | 跨包调用与迁移过程中的临时工作区 |
| `gosh.sh.in`、`gosh.sh.prompt`、`gosh.sh.car_cd` | 玩家是否在 204 室内标记、进屋提示防重复标记与车门 40 tick 冷却计分板 |
