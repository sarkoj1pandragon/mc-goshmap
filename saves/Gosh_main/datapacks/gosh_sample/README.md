# gosh_sample — GOSH 功能包最小示例（v1.0）

接入 `gosh_core` 功能包架构的最小示例数据包（Minecraft Java **1.20.1** 原版数据包，`pack_format: 15`，版本 `v1.0`，不依赖任何 Mod）。
用于验证总管注册、依赖检查、手动启用与双实例隔离，同时可作为后续复制新建 `gosh_<功能>` 包的参考模板。

## 依赖与启用

- **必选依赖**：`packs/gosh_core`（缺少总管包时自动进入 `missing_core` 状态并提示，不自行启用）
- **可选依赖**：`gosh_radio`（未安装时仅在状态 `optional_missing` 中记录，不阻塞本包启用）
- **启用模式**：`manual`（手动启用型；首次加载后停留在 `standby` 待命状态，不会改动世界或自动创建实例）

安装与验证步骤：
1. 将 `packs/gosh_core` 和 `packs/gosh_sample` 放入世界存档的 `datapacks/` 目录。
2. 进入世界执行 `/reload`，执行 `/function gosh_core:api/status` 确认 `gosh_sample` 状态为 `standby`。
3. 执行 `/function gosh_sample:api/enable` 手动启用（持久化写入 `enabled:1b` 并变为 `active`）。
4. 可依次调用 `create_a`、`create_b`、`reset_a`、`instances` 验证双实例互相隔离，且 `/reload` 不清空已保存的实例数据。

## 公开命令（`gosh_sample:api/*`）

### 手动操作入口

| 命令 | 说明 |
| :--- | :--- |
| `/function gosh_sample:api/enable` | 将本包从 `standby` 启用为 `active`（持久化保存并通知总管刷新） |
| `/function gosh_sample:api/status` | 查询本包当前运行状态（`id`、`state`、`missing`、`optional_missing`） |
| `/function gosh_sample:api/create_a` | 在 `active` 状态下创建实例 `a`（若尚不存在，初始值 `{value:1}`） |
| `/function gosh_sample:api/create_b` | 在 `active` 状态下创建实例 `b`（若尚不存在，初始值 `{value:1}`） |
| `/function gosh_sample:api/reset_a` | 将实例 `a` 重置为 `{value:0}`（不影响实例 `b`） |
| `/function gosh_sample:api/reset_b` | 将实例 `b` 重置为 `{value:0}`（不影响实例 `a`） |
| `/function gosh_sample:api/instances` | 查看 `storage gosh_sample:state` 中的 `instances` 当前内容 |

### 总管协议回调（由 `gosh_core` 标签自动调用）

以下四个入口通过 `data/gosh_core/tags/functions/` 挂载到总管生命周期，无需手动执行：
- `gosh_sample:api/register` — 向总管登记标识、版本、依赖与启用模式
- `gosh_sample:api/resolve` — 依赖检查通过后进入 `standby` 并向总管报备就绪
- `gosh_sample:api/publish` — 记录可选依赖缺失状态，并按持久化 `enabled` 决定是否启动
- `gosh_sample:api/report` — 向总管汇总上报本包最终状态

另挂载两项探测与加载入口：`#minecraft:load -> gosh_sample:internal/probe`、`#gosh_sample:probe -> gosh_core:api/ping`（`required: false`），用于检查总管包是否在线。

## 存储与新建参考

- **运行态**：`storage gosh_sample:runtime`（每次 `/reload` 重建）
- **持久态**：`storage gosh_sample:state`（保存 `enabled` 与 `instances`，重载保留）
- **作为模板新建功能包**：复制整个 `packs/gosh_sample/` 目录，将命名空间与文件路径中的 `gosh_sample` 替换为新的 `gosh_<名称>`，并同步修改 `register`、`resolve` 的必选依赖校验与 `publish` 的可选依赖和启用默认值。示例包只提供 `enable`，不提供公开 `disable`；新包需要停用时应另实现入口。
