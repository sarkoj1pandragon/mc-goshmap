# gosh_hub — GOSH 起始小屋

Minecraft Java 1.20.1 · `pack_format: 15` · v1.3

起始小屋是玩家的**极简开局大厅**，同时也为作者保留管理员调试终端。普通玩家进服后在小屋内通过零权限 `/trigger gosh_hub` 交互选定难度、阅读简要说明并点击进入 204 室开始第一章。进出小屋与使用调试传送不推进章节。

## 旧屋更新

1. 在存档的 `datapacks/` 里用新版完整替换旧的 `gosh_hub/`，保留 `gosh_core/`（同步更新 `gosh_safehouse/` 以挂载 `#gosh_hub:safehouse_tp`）。不要同时加载新旧两份。旧的 `gosh-hub`（命名空间 `gosh:`）属于更早的独立包，不在本次自动兼容范围内。
2. 进入世界执行 `/reload`，靠近小屋，确认 `/function gosh_hub:api/status` 显示 `active`。
3. 在小屋内依次执行以下命令更新告示牌文字、终端浮空字与交互标签，其余建筑与记录保留：
   - `/function gosh_hub:api/repair_signs`
   - `/function gosh_hub:api/settings/repair`

已有建筑不会随重载自动更新。若只需修正文字与终端标签，无需重建。

## 依赖与首次建造

- 必装 `gosh_core`，无需 Mod；可选联动 `gosh_loadout`（同步备弹档位）、`gosh_safehouse`（传送进入 204 室）、`gosh_chapter`（后续接入开场剧情演出）。缺少总管时状态为 `missing_core`，操作暂停。
- 首次加载默认自动启用（`auto`），`/reload` 不建房，不重新设置时间、天气、难度或出生点。主动暂停后重载仍保持 `standby`。
- 将 `gosh_core/` 和 `gosh_hub/` 放入世界的 `datapacks/`，执行 `/reload` 和 `/function gosh_core:api/status`。
- 靠近主世界的目标地块，执行 `/execute positioned <x> <y> <z> run function gosh_hub:api/install`。坐标向下取整，Y 是地板层，范围为 -64 至 307。默认位置可直接用 `/function gosh_hub:api/install_default`。

**安装会覆盖地形、应用基准规则并将世界出生点设到屋内。** 以地板原点为基准，小屋清空 X -12 至 12、Y 0 至 12、Z -10 至 12。公路铺在 X -26 至 26、Y 0、Z 12 至 21，两根路灯位于 X ±14、Z 21，高 3 格。重建和卸载都会影响这片区域内的方块及容器，请提前备份。

## 玩家开局大厅（零权限 `/trigger`）

北侧点「简要说明」，或在东侧打开「开始第一章」，都能看到[同一份委托简介](data/gosh_hub/functions/internal/lobby/background.mcfunction)。先交代 Judge 的身份、怀特取卡的地点和天亮前要交的账本。说明页还列出[脱战回血规则](../gosh_checkpoint/README.md#脱战回血)。打开面板不接单，确认进入 204 室才开始。更新已有小屋只需同步数据包并执行 `/reload`，无需重建。

玩家首次进入已安装小屋的世界时，只收到一条不占背包的简短聊天提示，不再自动发放手册。屋内两个交互终端均通过 `/trigger gosh_hub` 驱动，冒险模式普通玩家无需 OP 即可点击（非创造玩家须距离小屋中心不超过 20 格）：

- **北侧终端「难度与说明」**（原控制台位置）：打开 `api/lobby`，提供三档难度（简单 · 充裕 / 普通 · 标准 / 困难 · 紧凑）与「简要说明」「开始第一章」入口。切换难度会同时修改原版战斗难度，并通过 `#gosh_hub:loadout_set_difficulty` 同步 `gosh_loadout` 的备弹档位（章节锁档后拒绝修改）。
- **东侧终端「开始第一章」**（原传送台位置）：打开 `api/start_panel`，确认当前难度后点击出发（当原版难度为和平 `0` 时，执行「开始第一章」会自动升为简单 · 充裕 `1`）。触发时自动锁定第一章基准规则（黄昏 `12500`、晴天、关闭时间/天气流动、原版自然回血与火焰蔓延、禁用生物自然生成与破坏、保留物品栏、生存切冒险），优先调用 `#gosh_hub:chapter_start`。章节未激活或缺少该服务时，只要安全屋已激活，仍会走 `#gosh_hub:safehouse_tp` 并显示标题，这是独立传送路径，不代表章节进度已经建立；章节已激活但返回 `{ok:0b,reason:"already_started"}`、其他失败或无回执时，只显示对应提示并留在小屋，不再回退传送。

## 管理员调试命令

以下入口仍保留给作者与管理员（需要命令权限）：

| 命令 | 用途 |
|---|---|
| `/function gosh_hub:api/install`、`/function gosh_hub:api/install_default` | 在当前位置或主世界 `(0, 64, 0)` 建造小屋 |
| `/function gosh_hub:api/repair_signs`、`/function gosh_hub:api/settings/repair` | 分别仅更新告示牌、终端交互实体与浮空字 |
| `/function gosh_hub:api/rebuild`、`/function gosh_hub:api/uninstall` | 原地重建或移除小屋方块与实体 |
| `/function gosh_hub:api/menu`、`/function gosh_hub:api/settings`、`/function gosh_hub:api/tp` | 打开总览、环境规则调试面板与六槽自由传送终端 |
| `/function gosh_hub:api/tp_hub`、`/function gosh_hub:api/tp/back` | 返回起始小屋或上一次传送前的位置 |
| `/function gosh_hub:api/lobby`、`/function gosh_hub:api/start_panel`、`/function gosh_hub:api/start_chapter` | 手动打开大厅面板、确认面板或直接开始第一章 |
| `/function gosh_hub:api/enable`、`/function gosh_hub:api/disable`、`/function gosh_hub:api/status` | 启用、暂停或查询状态 |
| `/function gosh_hub:api/about`、`/function gosh_hub:api/help` | 查看包简介与命令帮助 |

> `api/settings/*`（除 `settings/repair` 外的 20 个规则与环境子入口）与 `api/tp/{set,warp,clear}/{1..6}` 为聊天面板按钮的内部回调；`api/register`、`resolve`、`publish`、`report` 由总管按生命周期调用。

## 跨包接口与存储

沿用 `gosh_sample` 模板的总管协议，`api/publish` 会记录缺失的可选依赖到 `info.optional_missing`。对外声明三条解耦函数标签（前两条已接通，第三条由未检验的章节草稿挂载）：

- `#gosh_hub:loadout_set_difficulty`：由 `gosh_loadout` 挂载，接收 `gosh_protocol:call packet {from:"gosh_hub",difficulty:"easy"|"normal"|"hard"|"peaceful"}`。
- `#gosh_hub:safehouse_tp`：由 `gosh_safehouse` 挂载 `gosh_safehouse:api/tp`，用于直接送入 204 室。
- `#gosh_hub:chapter_start`：由 `gosh_chapter` 接管开场演出与入室，接收 `packet {from:"gosh_hub",chapter:1}`，返回 `{ok:1b}`；章节未安装时该标签为空。

| 数据位置 | 内容 |
|---|---|
| `gosh_hub:runtime` | 运行状态、建造检查结果和本次传送的临时数据 |
| `gosh_hub:state` | 启用偏好、初始化标记、安装标记和回屋坐标 |
| `gosh_hub:waypoints` | 管理员六槽调试传送点与 `back` 位置 |
| `gosh.cfg.*`、`gosh.joined`、`gosh.wp.*`、`gosh.hub.tmp`、`gosh_hub` | 基准设置、入服记录、传送坐标显示、临时运算与玩家大厅触发器 |
