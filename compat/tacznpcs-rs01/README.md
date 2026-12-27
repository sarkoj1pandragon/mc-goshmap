# TacZ: NPCs · 敌人枪械参数与首次开火补丁

适用于 Minecraft Java 1.20.1、Forge 47.4.29、TaCZ 1.2.0-hotfix2 和 TacZ: NPCs 2.1.0。

[下载替换版 JAR](tacznpcs-2.1.0-1.20.1.jar?raw=true) · [构建源码](BuildRs01.java) · [战斗逻辑](GoshCombat.java) · [MIT 许可证](LICENSE)

**这个版本已包含[计时补丁](../tacznpcs-clock/README.md)。实例的 `mods` 目录只保留一个 TacZ: NPCs 版本。** 各版本使用相同的文件名，可通过下方的 SHA-256 区分。

## 修复范围

### 敌人枪械参数

与新版 [gosh_enemy](../../packs/gosh_enemy/README.md#枪械战斗参数) 配套。只读取带有 `gosh.en.owned` 标签的服务端 NPC 身上的枪械分数。玩家、其他 NPC 及未提供对应参数时沿用原有枪械行为。无需修改 TaCZ 核心 JAR 或枪械内容包。

- `post_reload_delay` 通过 `gosh.en.post` 设置换弹后的等待。默认 5 刻。补丁在服务端结束换弹后计时，0 和 1 均可在下一次 AI 更新时尝试射击。缺少分数或设为 -1 时沿用模组原有随机延迟。上膛、组间停顿和首次发现计时各自独立。
- 射击 AI 按角色设置连射次数和间隔。成功开火后才启动单发冷却，射击方向叠加可配置的随机偏移。
- Forge 实体入场事件把发射时的伤害倍率记录在每颗新子弹上。TaCZ 命中事件在结算前调整基础伤害，飞行中的子弹不跟随后续配置变化。
- 换弹开始时记录速度倍率，服务端按 TaCZ 的 `GunTime` 推进换弹时钟。弹药填入和换弹结束仍由 TaCZ 处理。客户端动画与声音未单独调速。

日常调整只编辑[统一配置文件](../../packs/gosh_enemy/data/gosh_enemy/functions/config/enemy_stats.mcfunction)，保存到存档实际加载的数据包后执行 `/reload`。用 `/function gosh_enemy:api/stats` 查看数据包计算值。当前构建尚未进行游戏内验收。

### 敌人首次开火

`FireAtNearestTargetGoal` 默认从空枪状态开始，导致已经装弹的敌人也会先换弹。补丁在首次执行射击逻辑时检查带有 `gosh.en.owned` 标签的敌人。只要主手枪膛有弹或弹匣余量大于零，AI 就进入 `LOADED` 状态，按原有瞄准、点射和视线规则攻击。普通点、增援和白盒测试敌人均适用。

补丁不修改弹量。初始空枪、射击返回 `NO_AMMO` 和未带上述标签的 NPC 仍走原有换弹流程。

### 烟哨和受限巡逻兵的换弹与上膛躲避

NPC 换弹或上膛时可能尝试躲避并清除攻击目标。移动受限的 NPC 无法走完躲避路径，可能因此停止攻击。补丁让同时满足以下两个条件的 NPC 跳过躲避，保留正常的上膛、换弹和射击逻辑。

- 带有 `gosh.en.smoke` 或 `gosh.en.patrol` 标签。
- 同时带有 `gosh.en.guard` 或 `gosh.en.hold` 中的至少一个。

标签由[敌人初始化](../../packs/gosh_enemy/data/gosh_enemy/functions/internal/spawn/init.mcfunction)和[正式点位分配](../../packs/gosh_enemy/data/gosh_enemy/functions/internal/sight/assign.mcfunction)设置。[解除站岗限制](../../packs/gosh_enemy/data/gosh_enemy/functions/internal/entity/unlock.mcfunction)后，未带 `gosh.en.hold` 的成员恢复原有躲避逻辑。

## 安装 NPC 配置

完全退出游戏，打开启动器中当前版本的游戏目录。找到与 `mods/`、`saves/` 同级的 `config/` 文件夹，把[本目录下的两份配置](config/)直接复制进去。最终路径如下。

| 仓库文件 | 游戏目录中的位置 | 用途 |
|---|---|---|
| [tacznpc_loadouts.json](config/tacznpc_loadouts.json) | `config/tacznpc_loadouts.json` | NPC 配装、皮肤和敌对关系，包含第一章 RS-01 至 RS-15 的全部模板 |
| [tacznpc_factions.json](config/tacznpc_factions.json) | `config/tacznpc_factions.json` | 定义玩家、敌人、平民等阵营，供配装模板引用 |

这两份配置由同一实例的存档共用。已有同名文件先备份，内容相同可以跳过。专用游戏实例可以直接替换这两个文件，保留 `config/` 中的其他文件。

**与其他地图共用实例时**，若要保留自定义 NPC，按 JSON 顶层名称合并。将配装文件中的 `rs_*`、`gosh_*` 模板和阵营文件中的 `gosh_raiders`、`gosh_civilians` 加到原文件，核对 `players`、`villagers` 等共用阵营是否包含仓库列出的实体。遇到同名自定义模板先核对内容，每个名称只保留一个定义。若同名定义互相冲突，建议给地图单独建一个实例。

安装后重启客户端。[仓库主存档](../../saves/Gosh_main/)已登记第一章的 15 套正式模板，正常游玩无需再运行登记命令。自行安装敌人包的测试世界见[安装和身份](../../packs/gosh_enemy/README.md#安装和身份)。

## 安装与回退

1. 完全退出游戏。使用独立服务端时也要先停服。
2. 将实例 `mods` 中现有的 `tacznpcs-2.1.0-1.20.1.jar` 备份到 `mods` 目录之外。
3. 将本目录的同名 JAR 复制到实例 `mods/`，只保留一份 TacZ: NPCs。[装好 NPC 配置](#安装-npc-配置)后再启动游戏。仅执行 `/reload` 无法加载新 JAR。
4. 回退时先退出游戏，用备份还原 JAR 和改过的配置文件。换回[计时版 JAR](../tacznpcs-clock/tacznpcs-2.1.0-1.20.1.jar?raw=true)会撤销枪械调参、首次开火和受限 NPC 躲避改动。

## 构建与校验

使用 JDK 17 和 ASM 9.9.1。在仓库根目录用 PowerShell 执行以下命令。按本机位置修改 `$mc` 和 `$tacz`。构建需要已安装 Forge 47.4.29 的客户端库、对应的 Minecraft SRG JAR 和 TaCZ 1.2.0-hotfix2。构建脚本校验计时版的 SHA-256，编译辅助类并覆盖本目录的 JAR，不会自动安装到实例。

```powershell
$mc = "E:/Games/.minecraft"
$tacz = "$mc/versions/1.20.1-Forge_47.4.29/mods/tacz-forge-1.20.1-1.2.0-hotfix2.jar"
java -cp "$mc/libraries/org/ow2/asm/asm/9.9.1/asm-9.9.1.jar" compat/tacznpcs-rs01/BuildRs01.java $mc $tacz
Get-FileHash -Algorithm SHA256 -LiteralPath "compat/tacznpcs-rs01/tacznpcs-2.1.0-1.20.1.jar"
```

| 仓库文件 | SHA-256 |
| --- | --- |
| 枪械参数版（当前，含换弹后等待） | `eabcb1937827e2bb6e50293677d117e569f8d94985553f3fe7a06f98bffea528` |
| 旧枪械参数版（含受限巡逻兵修复） | `e2e2373e466125fb98041bda19b63dea65661f1ee08043d87d0d1e29c00a1a4d` |
| 旧枪械参数版（仅烟哨跳过躲避） | `995f51ec483df33027f3ba978b3623dc76718deb944c3a645c52a6b441f40ba2` |
| 旧首次开火与 RS-01 版 | `c20a8c3ba583f6cf3c3588370823f1b63b515ef6039593dfbe1d6ccab25895c3` |
| 旧 RS-01 版（仅修复计时和换弹躲避） | `47b650b0e5e0e71cf5ee13e68892e3b1f99c4536872c07dbb62f3d6e64ba9e5e` |
| 计时版（构建输入） | `32ef9854e976ea93ed58282e08aaf84a6e6ac3268534e11717322e7d51d843e9` |

构建脚本在计时版上修改 `AutoGunOperator.class`、`FireAtNearestTargetGoal.class` 和 `AutoGunOperator$AvoidWhileReloadingGoal.class`，加入 `GoshCombat.class`。辅助类通过 Forge 事件订阅处理子弹入场和命中。

## 游戏内验收（待实测）

1. 在独立测试存档新刷固定烟哨和游走敌人。以生存模式进入无遮挡的射程，观察两者首次射击前是否跳过换弹。
2. 保持目标可见，观察打空后是否正常换弹并续射。固定烟哨应留在原地，可移动敌人仍可躲避。
3. 在掩体后等待，确认敌人不会隔着遮挡开火。再观察一名未带 `gosh.en.owned` 的 NPC 是否保留原有行为。
4. 在独立测试副本重开第一章，接近二院门卫 RS-04（`s1a_yard2_gate`）。在其视野内保持无遮挡，确认 M870 第一枪后能重新上膛并继续射击。查看实例 `logs/latest.log` 中该点位的记录，核对 `ammo` 是否继续减少。短暂出现 `IS_BOLTING` 属于正常上膛。若仍停火，保留连续几条包含 `visible`、`target`、`result` 和 `bolt` 的日志。

5. 保持目标可见，让 RS-04 打空并重新装弹。对比 `post_reload_delay` 设为 5 和 40 时的停顿，修改后执行 `/reload` 并用 `/function gosh_enemy:api/stats` 核对「换弹后」。测试结束后恢复原值。

## 来源与许可

本补丁基于 [Corrinedev/tacz-npcs](https://github.com/Corrinedev/tacz-npcs) 的非官方计时兼容版制作。上游 MIT 许可证及版权声明（Copyright (c) 2024 Corrinedev）保留在本目录的 [LICENSE](LICENSE) 和 JAR 内的 `META-INF/LICENSE-TACZNPCS` 中。
