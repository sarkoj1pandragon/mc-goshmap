# gosh_hub — GOSH 起始小屋功能包

已接入 `gosh_core` 功能包架构（Minecraft Java **1.20.1** 原版数据包，`pack_format: 15`）。
提供荒漠安全屋、全局设置终端与六槽跨维度传送终端，不依赖任何 Mod。

## 依赖与安装

- **必选依赖**：`packs/gosh_core`（缺少总管包时本包自动停用并提示 `missing_core`）
- **启用模式**：`auto`（总管就绪后自动激活，但**不会在 `/reload` 时自动破坏地形建房**，需手动执行安装命令）

安装步骤：
1. 将 `packs/gosh_core` 和 `packs/gosh_hub` 放入世界存档的 `datapacks/` 目录。
2. 进入世界执行 `/reload`，可通过 `/function gosh_core:api/status` 确认 `gosh_hub` 为 `active`。
3. 建造小屋（二选一）：
   - 在默认坐标 `(0, 64, 0)` 建造：`/function gosh_hub:api/install_default`
   - 在指定坐标建造（`y` 为地板层）：`/execute positioned <x> <y> <z> run function gosh_hub:api/install`

## 公开接口（`gosh_hub:api/*`）

| 命令 | 说明 |
| :--- | :--- |
| `/function gosh_hub:api/install` | 在当前执行位置建造小屋并初始化终端 |
| `/function gosh_hub:api/install_default` | 在 `(0, 64, 0)` 建造小屋 |
| `/function gosh_hub:api/rebuild` | 在原坐标原地重建小屋 |
| `/function gosh_hub:api/uninstall` | 移除小屋方块、交互实体、标记与传送点 |
| `/function gosh_hub:api/menu` | 打开主菜单 |
| `/function gosh_hub:api/settings` | 打开全局设置菜单 |
| `/function gosh_hub:api/tp` | 打开六槽传送终端 |
| `/function gosh_hub:api/tp_hub` | 传送回小屋 |
| `/function gosh_hub:api/enable` / `disable` | 启用 / 暂停本功能包（暂停保留建筑、设置与传送点） |
| `/function gosh_hub:api/status` | 查询本功能包运行状态 |
| `/function gosh_hub:api/help` / `about` | 查看帮助与模块信息 |
