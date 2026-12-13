# TacZ: NPCs 计时兼容补丁

适用组合：**Minecraft Java 1.20.1、Forge 47.4.29、TaCZ 1.2.0-hotfix2、TacZ: NPCs 2.1.0（Forge 1.20.1 版）**。这是 mc-goshmap 的非官方兼容替换包，不是额外模组。

[下载替换版 JAR](tacznpcs-2.1.0-1.20.1.jar?raw=true) · [上游原版下载页](https://www.curseforge.com/minecraft/mc-mods/tacz-npcs) · [MIT 许可与版权声明](LICENSE)

## 修复内容

原版 NPC 在 `AutoGunOperator.shoot` 用系统墙钟记录射击，而当前 TaCZ 用自己的 `GunTime` 时钟计算冷却。混用时，泵动武器可能第一枪正常，但开火后迟迟不能重新上膛。补丁只把该方法的一次取时调用改成 `GunTime.nowMillis()`，不改变武器参数、AI、天空盒或存档。

## 安装和回退

1. 关闭 Minecraft。在实例 `mods/` 找到原版 `tacznpcs-2.1.0-1.20.1.jar`，复制备份**到 mods 之外**。
2. 将下载的 JAR 放入 `mods/` 替换原文件。不要同时放入两个 `tacznpcs`，也不要再装一份补丁。
3. 重启。用 `Test` 存档新刷一只重装兵，确认第一枪后能泵动上膛、打出后续射击。

回退：关闭游戏，把原版 JAR 复制回 `mods/` 覆盖替换版，再重启。更新任一上游版本时先恢复原版，不把此补丁跨版本混用。

## 校验与来源

| 文件 | SHA-256 |
| :--- | :--- |
| 发布替换版 JAR | `32ef9854e976ea93ed58282e08aaf84a6e6ac3268534e11717322e7d51d843e9` |
| 上游原版 JAR | `2593aa66cd56c08538a91ed3d274c054b043f0c6a4c0ff51a37de310d60734ee` |

字节码核对只改一处调用；发布包相较本机验证的补丁额外内嵌许可证，其余条目一致。已通过 ZIP 完整性和内容校验；不把这等同于游戏内连续开火验收。

上游 [Corrinedev/tacz-npcs](https://github.com/Corrinedev/tacz-npcs)，依据[原仓库 MIT 许可](https://github.com/Corrinedev/tacz-npcs/blob/master/LICENSE)分发，版权声明保留在相邻 `LICENSE` 和 JAR 的 `META-INF/LICENSE-TACZNPCS` 中。本目录不重新分发 TaCZ 核心模组。
