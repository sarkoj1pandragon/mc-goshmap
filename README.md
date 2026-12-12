# GOSH 地图工程

《GOSH》单章沙漠小镇地图的工程仓库。

## 目录

- `docs/` — 六份设计文档（宪法、风格、GDD、MVP、行动清单、[功能包架构](docs/06-功能包架构.md)）
- `packs/` — **统一数据包目录**（1.20.1，原 `module/` 已整合入本目录；当前仓库仅保留 `docs/` 与 `packs/`，暂不纳入 `templates/`、`tools/`、`tests/`）
  - `packs/gosh_core/` — **总管包**（必装，负责功能注册、依赖检查与状态汇总）
  - `packs/gosh_hub/` — **起始小屋功能包**（原版方块；荒漠安全屋、全局设置终端、六槽传送终端，详见 [packs/gosh_hub/README.md](packs/gosh_hub/README.md)）
  - `packs/gosh_safehouse/` — **汽车旅馆 204 室安全屋功能包**（美西荒漠风安全屋、悬赏档案与整备交互入口，详见 [packs/gosh_safehouse/README.md](packs/gosh_safehouse/README.md)）
  - `packs/gosh_sample/` — **示例功能包**（最小功能包示例与建包参考，验证总管注册、手动启用、可选依赖与双实例隔离，详见 [packs/gosh_sample/README.md](packs/gosh_sample/README.md)）

## 安装到世界

把 `packs/gosh_core`（必装）以及需要的功能包（如 `packs/gosh_hub`、`packs/gosh_safehouse`、`packs/gosh_sample`）复制到世界存档的 `datapacks/` 下，进入世界执行 `/reload`。
可通过 `/function gosh_core:api/status` 确认各功能包运行状态；各包具体建造、启用与操作命令详见对应目录内的 README。
