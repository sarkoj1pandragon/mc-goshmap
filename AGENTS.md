# AGENTS.md · `mc-goshmap` AI 协作强制规范

所有在本仓库工作的 AI Agent 在动手改代码或改文档前，必须遵守以下规则。

## 1. 平台与安全红线

- **运行基线**：Minecraft Java `1.20.1` · Forge `47.4.29` · 数据包 `pack_format: 15`。
  - 严禁使用 1.20.2+ 语法：函数宏（`$()`）、`return run`、`function ... with`、`if function`。
  - 功能包之间严禁直接读写其他包的内部函数或内部存储；跨包通信只通过公开 `api/*` 或 `#gosh_*` 函数标签 + `storage gosh_protocol:call` 进行。
- **存档红线**：严禁在主存档 `saves/Gosh_main` 中执行场景建造、清场命令或安装未验收草稿包；实机测试一律在独立测试存档副本中进行。
- **文档红线**：新建、修改或删除任何项目文档前，必须先征得用户明确同意。用户已明确要求的操作无需重复确认。涉及授权范围外的文档时，即使只是修复链接、调整编号或按同步规则更新，也必须先列出涉及的文件和拟做的改动，取得同意后再操作。
- **存档跟踪**：`saves/Gosh_main` 按单人维护基线随仓跟踪，个人测试存档副本与备份不进 Git。

## 2. 五项唯一事实源（SSOT）

严禁在多个文档间重复手抄易漂移的细节；非主源文档只写职责边界并链接回主源：

| 事实域 | 唯一事实源（SSOT） |
|---|---|
| 已实现功能包的版本、公开 API、函数标签、存储键与默认参数 | 对应包 `packs/<pack>/README.md`（总管 `gosh_core` 见 [docs/06-功能包架构.md](docs/06-功能包架构.md)） |
| 场景 1/2 的坐标、门体、灯光、触发区与敌位点位清单 | [docs/scene1-points.md](docs/scene1-points.md)、[docs/scene2-points.md](docs/scene2-points.md) |
| 正式敌人编号、武器、血量与机制基线 | [docs/08-第一章敌人大全.md](docs/08-第一章敌人大全.md) 总表（与 `packs/gosh_enemy/data/gosh_enemy/functions/internal/identity/catalog.mcfunction` 一一对应） |
| 模块实现状态与跨模块依赖关系 | 根 [README.md](README.md) 功能包清单 + [docs/03-gdd.md#模块关系图](docs/03-gdd.md#模块关系图) |
| 模组版本与美术/音效/自定义物品清单 | [docs/modlist.md](docs/modlist.md)、[docs/02-style-guide.md](docs/02-style-guide.md) |

## 3. 随功能更新的强制同步规则

- 改动任意 `packs/<pack>/` 代码时，**同一次提交/修改必须同步更新该包的 `README.md`**。
- 若改动涉及版本号、实现状态（`已实现`/`未实现`/`已预留接口`）或跨包依赖变动，必须同步更新根 [README.md](README.md) 与 [docs/03-gdd.md#模块关系图](docs/03-gdd.md#模块关系图)。
- 改动 `gosh_core`、`gosh_hub`、`gosh_safehouse` 或 `gosh_loadout` 后，必须核对并按要求同步 `saves/Gosh_main/datapacks/` 对应副本，或在交付说明中明示未同步原因。
- 禁止在文档中使用带行号的脆弱锚点（如 `#L27-L29`）或手动章节号引用（如 `§八.2`、`§六.4`），一律改用相对文件路径链接或 Markdown 标题锚点。
- 代码中预埋的解耦声明或空函数标签在文档中统一标为「预留接口」，不得误写为已生效逻辑或废弃代码。

## 4. 交付前必做 4 项自检

每次完成代码或文档修改后、向用户汇报前，必须逐项确认：

1. **包清单对齐**：核对 `packs/*/data/*/functions/api/register.mcfunction` 中的 `version`、`required`、`optional` 与包 `README.md`、根 [README.md](README.md)、[docs/03-gdd.md](docs/03-gdd.md) 一致。
2. **标签配对**：核对本次新增或修改的 `#gosh_*` 函数标签调用方与订阅方成对匹配（未实现接收方标明预留）。
3. **链接有效**：核对本次修改文档中的所有相对路径链接与标题锚点均指向真实存在的文件与标题。
4. **存档与工作区干净**：核对 `saves/Gosh_main/datapacks/` 同步状态，并检查 `git status` 未混入个人测试存档或临时文件。
