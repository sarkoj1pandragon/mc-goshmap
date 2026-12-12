# GOSH 地图工程

《GOSH》单章沙漠小镇地图的工程仓库。

## 目录

- `docs/` — 六份设计文档（宪法、风格、GDD、MVP、行动清单、功能包架构）
- `module/gosh_hub/` — **起始小屋数据包模块**（1.20.1，原版方块）
  - 荒漠安全屋、全局设置终端、六槽传送终端
  - 可直接放进其他地图的 `datapacks/`，详见 `module/gosh_hub/README.md`

## 安装到世界

把 `module/gosh_hub` 整个文件夹复制到世界存档的 `datapacks/` 下，进入世界执行 `/reload`。
模块默认在 `(0, 64, 0)` 自动建造；详细说明见模块 README。
