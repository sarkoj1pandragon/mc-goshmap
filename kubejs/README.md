# kubejs/ — 脚本目录

本目录在开发机上用 **junction** 链接到整合包实例的 `kubejs/`，所以仓库里的改动会直接生效，不需要来回复制。

| 子目录 | 用途 | 何时执行 |
| :--- | :--- | :--- |
| `startup_scripts/` | 注册自定义物品/方块（门禁卡、C4、急救包、账本）、注册音效事件 | 启动时，改完需重启 |
| `server_scripts/` | 发枪、警报判定、互动、检查点、刷怪 | `/reload` 即可 |
| `client_scripts/` | 客户端 HUD / 提示（尽量少用） | `/reload` 即可 |
| `assets/` | 本资源包内的音效与贴图（也可放 resourcepacks，二选一） | 重进 |

约定：
- 一个模块一个文件：`loadout.js` / `radio.js` / `stealth_alarm.js` / `interactables.js` / `checkpoint.js` / `spawner.js`。
- 所有 `ItemEvents` / 计分板操作必须**幂等**，避免 `/reload` 后效果翻倍。
