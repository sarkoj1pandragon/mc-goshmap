# config/ — 需要随仓库分发的配置

只放**必须多人一致**的配置文件。

## 当前已纳管（硬链接到实例，改一边即两边生效）

| 文件 | 为什么改 | 对应阶段 |
| :--- | :--- | :--- |
| `tacz-common.toml` | `ExplosiveAmmoDestroysBlock = false`：爆炸弹不拆方块（枪械破坏方块只保留玻璃） | P1.3 |
| `tacz-client.toml` | TaCZ 客户端设置随包统一（准星/开镜方式等） | P1.3 |
| `tacznpc_factions.json` | 阵营表：原版 players/villagers/illagers + 自定义 `gosh_raiders` / `gosh_civilians` | P1.4 |
| `tacznpc_loadouts.json` | 兵种模板：4 个战斗兵种 + 2 个平民（武器/护甲/皮肤） | P1.4 |
| `tacznpc_structures.json` | Mod 默认结构刷怪表，暂未改动 | P1.4 |

## 注意

- **文件名没有 s**：是 `tacznpc_*.json`，不是 `tacznpcs_*.json`（写错会被当作不存在而重新生成默认文件）。
- 改完 NPC 配置后，游戏内执行 `/tacznpcs_reload` 即时生效，**不用重启**。
- `tacz-common.toml` 属于 Forge 普通配置，**必须重启客户端**才生效。
- 不要放 `options.txt`、`sodium-options.json` 这类纯客户端设置。
- 每个文件在提交信息里写清「为什么改」，三个月后你会感谢自己。
