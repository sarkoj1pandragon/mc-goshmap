# GOSH Checkpoint

这个模组给单人任务加了一个「任务失败」界面。死后想接着打就点「重试检查点」，想从加油站再打一遍就点「重新开始任务」，想回 204 室换枪就点「返回安全屋」。

模组还负责把玩家的 TaCZ 开火和命中传给章节包。普通玩家可以输入 `/trigger gosh_stats` 查看[本局统计](../../packs/gosh_chapter/README.md#本局统计)。

**看得到按钮，重生却没拿到急救包？** 发物资的是存档里的[检查点数据包](../../packs/gosh_checkpoint/README.md#安装)，还需要急救包脚本和贴图。重生去哪里由[章节包](../../packs/gosh_chapter/README.md#单人任务失败界面)决定。

## 安装

1. 关掉游戏。把 [gosh_checkpoint-0.1.0.jar](gosh_checkpoint-0.1.0.jar) 放进当前版本的 `mods/`，只留一份。原来的 `taczcustomdeath` 管击杀横幅，可以保留。
2. 复制仓库里的 [Gosh_main](../../saves/Gosh_main/) 到独立存档，里面已包含六项统计。沿用旧地图时，先备份，再更新 [Chapter 数据包](../../packs/gosh_chapter/)，按[安装说明](../../README.md#选择数据包)检查其他包是否齐全。只换 JAR 无法给旧版章节包增加统计页面。
3. 完整重启游戏，进单人世界。要开启死亡不掉落（`/gamerule keepInventory true`），关闭立即重生（`/gamerule doImmediateRespawn false`）。换了 JAR 只执行 `/reload` 不会生效。

适用于 Minecraft Java 1.20.1、Forge 47.4.29、Java 17。只支持单人非极限世界。没开任务、还在 204 室、正在转场、模拟调试或已经结案时，看到原版死亡界面是正常的。

## 枪械统计

**升级时需要替换原来的同名 JAR。** 完整退出游戏后再替换。新版包内含 `gosh/checkpoint/GunStats.class`。如果游戏显示「未接入枪械统计」，检查实际启动的实例、JAR 内容和 TaCZ 版本。死亡菜单可以独立工作。

[GunStats.java](GunStats.java) 在服务端按 `GunFireEvent`、弹体加入世界、`GunFirePostEvent` 的顺序处理每一发。开火前后比较弹匣和弹膛合计，适用于地图配发的枪和 SPAS-12。直接从背包扣弹的其他枪型未覆盖。空枪和被取消的开火没有成功回执。检测到直接弹体造成正数伤害时，向 [Chapter 统计接口](../../packs/gosh_chapter/README.md#统计接口)核对受击目标。只有首次获准的命中计入这一发，霰弹多颗、穿透和穿甲分段伤害共享记录。近战和爆炸溅射不单独产生枪械命中。

重启后进新局，输入 `/trigger gosh_stats`。开枪前应显示「命中率 —（未开枪）」和「耗弹 0 发」。独立存档已验证 AK-47 一发打空、一发命中后结算显示 `50.0%（1/2）`、耗弹 2 发。完整流程按[六项统计验收步骤](../../packs/gosh_chapter/README.md#六项统计验收)检查。

## 验证三个按钮

最简单的试法是从 204 室出发，进北院车库存点，再看死后能不能回到车库。刚弹出菜单时按钮会短暂变灰，等一下就能点。

| 选择 | 预期结果 |
| --- | --- |
| 重试检查点 | 回到北院车库，接着原来的时间打。下到楼梯底后，地下的敌人会重新出现。 |
| 重新开始任务 | 二次确认后从 CP-10 加油站开始新局，计时归零，保留配装和难度。 |
| 返回安全屋 | 二次确认后回到 204 室，开启新局并解锁整备。 |

后两个按钮要再确认一次，可以取消。聊天命令 `/goshchapter restart` 会回起始小屋。重试时也要检查弹匣、备弹和急救包是否补齐，当前检查点的箱子是否关闭。机关暂时不会复原。

### 想快速测三个按钮

仅在允许执行命令的独立副本里测试。先在 204 室选好配装，随后以冒险模式执行以下命令。第一条会修改本局进度，第二条会使玩家死亡。

```mcfunction
/function gosh_chapter:api/live/goto_15
/kill @s
```

界面应显示「任务失败」和「CP-15 / 北院车库」。按钮在第 16 个界面刻启用，避免误触。每次重新执行上述步骤，分别验证一项。

## 排查与维护

- **出现原版死亡界面**。检查是否在单人非极限世界、任务已开始且尚未结案。204 室、转场期间、模拟调试或 Chapter 接口不可用时保留原版行为。
- **重生后未到目标点**。查看聊天提示和实例的 `logs/latest.log`，搜索 `RETRY`、`RESTART`、`SAFEHOUSE`。若出现 `stale_death`，核对死亡后是否切换了局号或检查点。
- **修改界面**。布局、按钮确认、检查点名称和 HUD 隐藏由 [FailureScreen.java](FailureScreen.java) 处理。
- **修改重生衔接**。[Checkpoint.java](Checkpoint.java) 在单人客户端与集成服务端之间传递一次选择，通过 `gosh_protocol:call` 调用 [死亡查询](../../packs/gosh_chapter/data/gosh_chapter/functions/api/death_menu.mcfunction)和[重生操作](../../packs/gosh_chapter/data/gosh_chapter/functions/api/death_action.mcfunction)。不支持独立服务器或多人救援。

## 本地构建

[build.py](build.py) 使用 Windows 本机的 JDK 17 和仓库根目录下已有的 `.minecraft/`。先用启动器安装并启动一次 `1.20.1-Forge_47.4.29`，确保 `versions/` 中有对应版本 JSON，`libraries/` 中有 Forge、SRG 客户端、FMLCore 和 JavaFML 依赖。当前实例的 `mods/` 下还需有 `tacz-forge-1.20.1-1.2.0-hotfix2.jar` 供编译引用。脚本不会下载依赖。

在仓库根目录用 PowerShell 执行以下命令。默认使用 HMCL 的 `mojang-java-runtime-gamma`，也可先把环境变量 `GOSH_JDK` 设为包含 `bin/java.exe` 的完整 JDK 17 根目录。

```powershell
python compat/gosh-checkpoint/build.py
Get-FileHash compat/gosh-checkpoint/gosh_checkpoint-0.1.0.jar -Algorithm SHA256
```

脚本会覆盖本目录的同名 JAR，包含 [mods.toml](mods.toml)、`pack.mcmeta` 和编译后的类。构建后按安装步骤更新实例。回退时退出游戏，移出该 JAR 并恢复配套数据包备份。
