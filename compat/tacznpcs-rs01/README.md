# TacZ: NPCs · 敌人首次开火与 RS-01 烟哨换弹补丁

适用于 Minecraft Java 1.20.1、Forge 47.4.29、TaCZ 1.2.0-hotfix2 和 TacZ: NPCs 2.1.0。

[下载替换版 JAR](tacznpcs-2.1.0-1.20.1.jar?raw=true) · [构建源码](BuildRs01.java) · [MIT 许可证](LICENSE)

**这个版本已包含[计时补丁](../tacznpcs-clock/README.md)。实例的 `mods` 目录只保留一个 TacZ: NPCs 版本。** 各版本使用相同的文件名，可通过下方的 SHA-256 区分。

## 修复范围

### 敌人首次开火

`FireAtNearestTargetGoal` 默认从空枪状态开始，导致已经装弹的敌人也会先换弹。补丁在首次执行射击逻辑时检查带有 `gosh.en.owned` 标签的敌人。只要主手枪膛有弹或弹匣余量大于零，AI 就进入 `LOADED` 状态，按原有瞄准、点射和视线规则攻击。普通点、增援和白盒测试敌人均适用。

补丁不修改弹量。初始空枪、射击返回 `NO_AMMO` 和未带上述标签的 NPC 仍走原有换弹流程。

### RS-01 换弹躲避

NPC 换弹时会尝试躲避并清除攻击目标。固定站岗的烟哨无法走完躲避路径，可能因此停止攻击。补丁让符合以下两个条件的 NPC 跳过换弹躲避，保留正常的换弹和射击逻辑。

- 带有 `gosh.en.smoke` 标签。
- 同时带有 `gosh.en.guard` 或 `gosh.en.hold` 中的至少一个。

[敌人包初始化函数](../../packs/gosh_enemy/data/gosh_enemy/functions/internal/spawn/init.mcfunction)负责添加这些标签。条件不满足时沿用计时版的躲避逻辑。

## 安装与回退

1. 完全退出游戏。使用独立服务端时也要先停服。
2. 将实例 `mods` 中现有的 `tacznpcs-2.1.0-1.20.1.jar` 备份到 `mods` 目录之外。
3. 将本目录的同名 JAR 复制到实例 `mods`，确认没有其他 TacZ: NPCs 副本，再启动游戏。仅执行 `/reload` 无法加载新 JAR。
4. 回退时先退出游戏，用备份替换该文件。换回[计时版 JAR](../tacznpcs-clock/tacznpcs-2.1.0-1.20.1.jar?raw=true)会同时撤销首次开火和烟哨换弹躲避两项改动。

## 构建与校验

使用 JDK 17 和 ASM 9.9.1。在仓库根目录用 PowerShell 执行以下命令。若 ASM 位于其他目录，请替换类路径。构建会校验计时版的 SHA-256，并覆盖本目录的 JAR，不会自动安装到实例。

```powershell
java -cp ".minecraft/libraries/org/ow2/asm/asm/9.9.1/asm-9.9.1.jar" compat/tacznpcs-rs01/BuildRs01.java
Get-FileHash -Algorithm SHA256 -LiteralPath "compat/tacznpcs-rs01/tacznpcs-2.1.0-1.20.1.jar"
```

| 仓库文件 | SHA-256 |
| --- | --- |
| 首次开火与 RS-01 版 | `c20a8c3ba583f6cf3c3588370823f1b63b515ef6039593dfbe1d6ccab25895c3` |
| 旧 RS-01 版（仅修复计时和换弹躲避） | `47b650b0e5e0e71cf5ee13e68892e3b1f99c4536872c07dbb62f3d6e64ba9e5e` |
| 计时版（构建输入） | `32ef9854e976ea93ed58282e08aaf84a6e6ac3268534e11717322e7d51d843e9` |

构建脚本在计时版上修改 `FireAtNearestTargetGoal.class` 和 `AutoGunOperator$AvoidWhileReloadingGoal.class`。

## 游戏内验收（待实测）

1. 在独立测试存档新刷固定烟哨和游走敌人。以生存模式进入无遮挡的射程，观察两者首次射击前是否跳过换弹。
2. 保持目标可见，观察打空后是否正常换弹并续射。固定烟哨应留在原地，可移动敌人仍可躲避。
3. 在掩体后等待，确认敌人不会隔着遮挡开火。再观察一名未带 `gosh.en.owned` 的 NPC 是否保留原有行为。

## 来源与许可

本补丁基于 [Corrinedev/tacz-npcs](https://github.com/Corrinedev/tacz-npcs) 的非官方计时兼容版制作。上游 MIT 许可证及版权声明（Copyright (c) 2024 Corrinedev）保留在本目录的 [LICENSE](LICENSE) 和 JAR 内的 `META-INF/LICENSE-TACZNPCS` 中。
