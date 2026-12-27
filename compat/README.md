# GOSH 兼容补丁与枪械配置

给第一章单人版安装时，先按[模组清单](../docs/modlist.md#发布模组一览)准备 TaCZ 主模组和前置依赖。这里的「游戏目录」指启动器当前实例里同时有 `mods/`、`saves/` 的文件夹。地图和脚本的安装步骤见[从仓库安装](../README.md#从仓库安装)。

**不要把整个 `compat/` 拖进 `mods/`。** 下表列出需要挑选的 JAR。持枪敌人还要将 [NPC 配装和阵营配置](tacznpcs-rs01/config/) 里的两个 JSON 放进游戏目录的 `config/`，详见[安装和合并方法](tacznpcs-rs01/README.md#安装-npc-配置)。枪械数值另装，旧版 NPC 补丁只供开发用。

## 安装模组

完全退出游戏，把要替换的旧 JAR 备份到 `mods/` 之外。点击下表的文件名，取对应子目录里的文件放入 `mods/`。同一模组只留一份。换好后重新启动游戏，`/reload` 无法加载新的 JAR。

| 要用的功能 | 放进 `mods/` 的文件 | 注意事项 |
|---|---|---|
| 持枪敌人 | [tacznpcs-rs01/tacznpcs-2.1.0-1.20.1.jar](tacznpcs-rs01/tacznpcs-2.1.0-1.20.1.jar?raw=true) | **用这份覆盖同名原版或旧补丁。** 已包含计时、首次开火和换弹修复，支持按敌人身份调枪。版本号相同也可能内容不同，可[核对 SHA-256](tacznpcs-rs01/README.md#构建与校验) |
| 击杀提示 | [taczcustomdeath/taczcustomdeath-1.0.2c.jar](taczcustomdeath/taczcustomdeath-1.0.2c.jar?raw=true) | **用这份内存泄漏修复版覆盖原版。** 击杀 NPC 没有横幅时，按[击杀提示设置](../docs/modlist.md#击杀提示模组)检查显示模式 |
| 任务失败菜单 | [gosh-checkpoint/gosh_checkpoint-0.1.0.jar](gosh-checkpoint/gosh_checkpoint-0.1.0.jar?raw=true) | 提供重试、重开和返回安全屋按钮。重生配给由存档中的数据包和实例脚本处理，见[安装与验证](gosh-checkpoint/README.md#安装) |
| County 车轮周围缺面 | [gosh-wheel-faces/gosh_wheel_faces-1.0.0.jar](gosh-wheel-faces/gosh_wheel_faces-1.0.0.jar?raw=true) | 客户端渲染补丁，用于保留车轮周围的路面和车身表面 |

## 调整枪械

- **玩家和 NPC 共用的枪械、配件数值**，按[枪械配置安装与调参](tacz-gun-stats/README.md)将配置合入当前实例的默认枪包。仅更新地图或复制 JAR 不会安装这些数值。
- **只调整敌人**，使用上表的 NPC 补丁，按[敌人枪械战斗参数](../packs/gosh_enemy/README.md#枪械战斗参数)修改敌人包的 `enemy_stats.mcfunction`。改敌人的开火间隔、精准度或伤害倍率不需要重打 JAR。

## 为什么还有一个同名 NPC 模组

[`tacznpcs-clock/`](tacznpcs-clock/README.md) 保存早期计时补丁。[构建脚本](tacznpcs-rs01/BuildRs01.java) 会读取这份 JAR、核对文件指纹，再生成玩家使用的 `tacznpcs-rs01` 版。**保留此目录，正常游玩只装 `tacznpcs-rs01` 版。** 旧版单独用于构建或排查，不能与现用版同时安装。
