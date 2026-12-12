# gosh_hub — GOSH 起始小屋

Minecraft Java 1.20.1 · `pack_format: 15` · v1.1

起始小屋是独立的工具房间，提供全局设置、六槽传送和回屋功能。进出小屋不推进章节。按单人地图设计，每个世界一间小屋，共用一套设置、六个传送点和一个返回位置。

## 旧屋更新

1. 在存档的 `datapacks/` 里用新版完整替换旧的 `gosh_hub/`，保留 `gosh_core/`。不要同时加载新旧两份。旧的 `gosh-hub`（命名空间 `gosh:`）属于更早的独立包，不在本次自动兼容范围内。
2. 进入世界执行 `/reload`，靠近小屋，确认 `/function gosh_hub:api/status` 显示 `active`。
3. 执行 `/function gosh_hub:api/repair_signs`。它只更新门上方的深色橡木墙牌和路边的橡木牌，保留其余建筑、容器、设置和传送点。原位置换成其他方块时会跳过该块。

已有建筑不会随重载自动更新。若只需修正文字，无需重建。原有公开入口和六槽坐标仍可使用。旧版的返回位置若只剩维度信息，首次找回需要对应标记所在的区块已加载。

## 依赖与首次建造

- 必装 `gosh_core`，无可选依赖，无需 Mod。缺少总管时状态为 `missing_core`，操作暂停。
- 首次加载默认自动启用（`auto`），`/reload` 不建房，不重新设置时间、天气、难度或出生点。主动暂停后重载仍保持 `standby`。
- 将 `gosh_core/` 和 `gosh_hub/` 放入世界的 `datapacks/`，执行 `/reload` 和 `/function gosh_core:api/status`。
- 靠近主世界的目标地块，执行 `/execute positioned <x> <y> <z> run function gosh_hub:api/install`。坐标向下取整，Y 是地板层，范围为 -64 至 307。默认位置可直接用 `/function gosh_hub:api/install_default`。

**安装会覆盖地形、应用全局设置并将世界出生点设到屋内。** 如需保留其他场景的出生点，请安排好安装顺序。以地板原点为基准，小屋清空 X -12 至 12、Y 0 至 12、Z -10 至 12。公路铺在 X -26 至 26、Y 0、Z 12 至 21，两根路灯位于 X ±14、Z 21，高 3 格。重建和卸载都会影响这片区域内的方块及容器，请提前备份。卸载不会还原地形、出生点或世界规则。

## 公开命令

右键屋内的控制台或传送台即可查看菜单。聊天按钮和手册调用 `/function`，使用时需要相应命令权限。

| 命令 | 用途 |
|---|---|
| `/function gosh_hub:api/install` | 在当前执行位置建造，已安装时拒绝重复建造 |
| `/function gosh_hub:api/install_default` | 在主世界 (0, 64, 0) 建造 |
| `/function gosh_hub:api/repair_signs` | 只更新两处告示牌 |
| `/function gosh_hub:api/settings/repair` | 只重建交互框与浮空字 |
| `/function gosh_hub:api/rebuild` | 原地重建，保留传送记录、设置和世界出生点 |
| `/function gosh_hub:api/uninstall` | 移除小屋、公路与传送记录，保留启用偏好和设置 |
| `/function gosh_hub:api/menu` | 打开主菜单 |
| `/function gosh_hub:api/settings` | 设置时间、天气、难度、规则、个人模式和欢迎提示 |
| `/function gosh_hub:api/tp` | 管理六个槽位，支持主世界、下界和末地 |
| `/function gosh_hub:api/tp_hub` | 返回起始小屋 |
| `/function gosh_hub:api/tp/back` | 回到上一次成功传送前的位置 |
| `/function gosh_hub:api/enable`、`/function gosh_hub:api/disable` | 启用或暂停，保留建筑、设置和传送记录 |
| `/function gosh_hub:api/status` | 查看运行状态和依赖 |
| `/function gosh_hub:api/help`、`/function gosh_hub:api/about` | 查看帮助和版本 |

菜单动作使用 `api/settings/*` 和 `api/tp/*`，包含启用检查。传送槽位的 `set/1`、`warp/1`、`clear/1` 分别记录、前往、清除第一个槽，编号可换成 1 至 6。请在安全的落脚点记录坐标。旧版“世界出生点”按钮实际使用小屋标记，已合并到“回小屋”。

## 模板与存储

沿用 [gosh_sample](../gosh_sample/README.md) 的总管协议。加载时由 `internal/probe` 检查总管，四个函数标签依次挂接 `api/register`、`api/resolve`、`api/publish` 和 `api/report`。启停通过总管刷新状态，其他包应只调用公开接口。

| 数据位置 | 内容 |
|---|---|
| `gosh_hub:runtime` | 运行状态、建造检查结果和本次传送的临时数据 |
| `gosh_hub:state` | 启用偏好、初始化标记、安装标记和回屋坐标 |
| `gosh_hub:waypoints` | `slot1` 至 `slot6` 和 `back` 的坐标及维度 |
| `gosh.cfg.*`、`gosh.joined`、`gosh.wp.*` | 兼容原有设置、首次进入记录和坐标显示 |
