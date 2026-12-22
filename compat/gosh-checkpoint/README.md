# GOSH Checkpoint

单人任务失败界面。玩家真实死亡后，菜单显示最近的检查点，玩家选择操作并完成原版重生，再由 [Chapter](../../packs/gosh_chapter/README.md#单人任务失败界面) 恢复关卡。适用于 Minecraft Java 1.20.1、Forge 47.4.29、Java 17。

## 安装

1. 关闭游戏。把 [gosh_checkpoint-0.1.0.jar](gosh_checkpoint-0.1.0.jar) 放进当前 Forge 实例的 `mods/`，同一模组只保留一份。原有的 `taczcustomdeath` 负责击杀横幅，可以保留。
2. 在独立测试存档的 `datapacks/` 中使用同一版 [Chapter](../../packs/gosh_chapter/)，并按[项目安装说明](../../README.md#选择数据包)配齐 Core、Spawn、Enemy、Loadout 和安全屋等配套包。旧存档若缺少死亡接口，单独替换 JAR 无法启用菜单。
3. 完整重启游戏，进入测试世界。保持 `/gamerule keepInventory true` 和 `/gamerule doImmediateRespawn false`。替换 JAR 后只执行 `/reload` 不会加载新代码。

## 验证三个按钮

仅在允许执行命令的独立副本里测试。先在 204 室选好配装，随后以冒险模式执行以下命令。第一条会修改本局进度，第二条会使玩家死亡。

```mcfunction
/function gosh_chapter:api/live/goto_15
/kill @s
```

界面应显示「任务失败」和「CP-15 / 北院车库」。按钮在第 16 个界面刻启用，避免误触。每次重新执行上述步骤，分别验证一项。

| 选择 | 预期结果 |
| --- | --- |
| 重试检查点 | 回到北院车库，保留局号和计时，地下片区重新开轮。下到楼梯底后再检查刷敌。 |
| 重新开始任务 | 二次确认后从 CP-10 加油站开始新局，计时归零，保留配装和难度。 |
| 返回安全屋 | 二次确认后回到 204 室，开启新局并解锁整备。 |

后两项可以取消。菜单中的「重新开始任务」与调试命令 `/goshchapter restart` 的去向不同，后者回到大厅。固定物资配给、医疗、补给箱和机关恢复仍待实现。

## 本地构建

[build.py](build.py) 使用 Windows 本机的 JDK 17 和仓库根目录下已有的 `.minecraft/`。先用启动器安装并启动一次 `1.20.1-Forge_47.4.29`，确保 `versions/` 中有对应版本 JSON，`libraries/` 中有 Forge、SRG 客户端和 JavaFML 依赖。脚本不会下载依赖。

在仓库根目录用 PowerShell 执行以下命令。默认使用 HMCL 的 `mojang-java-runtime-gamma`，也可先把环境变量 `GOSH_JDK` 设为包含 `bin/java.exe` 的完整 JDK 17 根目录。

```powershell
python compat/gosh-checkpoint/build.py
Get-FileHash compat/gosh-checkpoint/gosh_checkpoint-0.1.0.jar -Algorithm SHA256
```

脚本会覆盖本目录的同名 JAR，包含 [mods.toml](mods.toml)、`pack.mcmeta` 和编译后的类。构建后按安装步骤更新实例。回退时退出游戏，移出该 JAR 并恢复配套数据包备份。

## 排查与维护

- **出现原版死亡界面**。检查是否在单人非极限世界、任务已开始且尚未结案。204 室、转场期间、模拟调试或 Chapter 接口不可用时保留原版行为。
- **重生后未到目标点**。查看聊天提示和实例的 `logs/latest.log`，搜索 `RETRY`、`RESTART`、`SAFEHOUSE`。若出现 `stale_death`，核对死亡后是否切换了局号或检查点。
- **修改界面**。布局、按钮确认、检查点名称和 HUD 隐藏由 [FailureScreen.java](FailureScreen.java) 处理。
- **修改重生衔接**。[Checkpoint.java](Checkpoint.java) 在单人客户端与集成服务端之间传递一次选择，通过 `gosh_protocol:call` 调用 [死亡查询](../../packs/gosh_chapter/data/gosh_chapter/functions/api/death_menu.mcfunction)和[重生操作](../../packs/gosh_chapter/data/gosh_chapter/functions/api/death_action.mcfunction)。不支持独立服务器或多人救援。
