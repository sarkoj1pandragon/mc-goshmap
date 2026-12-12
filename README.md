# GOSH 地图工程

《GOSH》单章沙漠小镇地图的工程仓库。

## 目录

- `docs/` — [项目宪法](docs/01-constitution.md)、[风格](docs/02-style-guide.md)、[GDD](docs/03-gdd.md)、[MVP](docs/04-mvp.md)、[行动清单](docs/05-action-plan.md)、[功能包架构](docs/06-功能包架构.md)、[第一章剧情](docs/07-第一章剧情.md) 和 [模组台账](docs/modlist.md)
- `packs/` — Minecraft Java 1.20.1 数据包。下列五个包已入库，设计文档中的其他玩法包仍在规划中。
  - `packs/gosh_core/` — **总管包**（必装，负责功能注册、依赖检查与状态汇总）
  - `packs/gosh_hub/` — **可选起始小屋**（全局设置终端和六槽传送终端，独立于第一章剧情，详见 [packs/gosh_hub/README.md](packs/gosh_hub/README.md)）
  - `packs/gosh_safehouse/` — **第一章开场安全屋**（汽车旅馆 204 室、悬赏档案、整备墙与补给桌，详见 [packs/gosh_safehouse/README.md](packs/gosh_safehouse/README.md)）
  - `packs/gosh_loadout/` — **第一章整备**（五选二、配件、补给难度与背包结算，依赖 TaCZ，详见 [packs/gosh_loadout/README.md](packs/gosh_loadout/README.md)）
  - `packs/gosh_sample/` — **示例功能包**（最小功能包示例与建包参考，验证总管注册、手动启用、可选依赖与双实例隔离，详见 [packs/gosh_sample/README.md](packs/gosh_sample/README.md)）

## 安装到世界

把 `packs/gosh_core`（必装）以及需要的功能包（如 `packs/gosh_hub`、`packs/gosh_safehouse`、`packs/gosh_loadout`、`packs/gosh_sample`）复制到世界存档的 `datapacks/` 下，进入世界执行 `/reload`。
可通过 `/function gosh_core:api/status` 确认各功能包运行状态；各包具体建造、启用与操作命令详见对应目录内的 README。
