# 模组台账（Mod List）

> 锁定基准：**Minecraft Java 1.20.1 · Forge 47.4.29 · Java 17**（更新日期：2026-12-27）
> 配套文档：[项目宪法](01-constitution.md) · [风格清单](02-style-guide.md) · [GDD](03-gdd.md) · [行动清单](05-action-plan.md)
>
> **红线统计**：当前开发环境共 **24 个 jar**；正式打包发布时移出开发期建造工具（2 个）与单人第一章暂缓项（2 个）后为 **20 个**，严格低于 [01-constitution.md](01-constitution.md) 规定的 **25 个上限**。以后每次增删模组必须同步更新本表。

---

## 一、发布态模组清单（20 个）

TacZ: NPCs 使用[枪械参数与首次开火补丁](../compat/tacznpcs-rs01/README.md)，已包含计时修复。各版 JAR 同名，安装前按补丁说明核对 SHA-256，实例 `mods/` 只保留这一版。单独的计时版只供构建和旧版排查。

首次安装还需将[配装和阵营两份 JSON](../compat/tacznpcs-rs01/config/) 放到游戏实例的 `config/`，再启动游戏。已有自定义 NPC 时请先备份，按[配置说明](../compat/tacznpcs-rs01/README.md#安装-npc-配置)合并。

### 击杀提示模组

[TACZ Advanced DeathInfo](https://modrinth.com/mod/tacz-advanced-deathinfo) **必须使用本仓库的内存泄漏修复版。** 完全退出游戏后，把 `compat/taczcustomdeath/` 里的 [`taczcustomdeath-1.0.2c.jar`](../compat/taczcustomdeath/taczcustomdeath-1.0.2c.jar) 复制到游戏目录的 `mods/`，覆盖同名原版。首次安装直接用修复版。同一目录只保留一份，替换后重新启动游戏。

修复版和原版的文件名、版本号相同。修复版的 SHA-256 为 `a51eece3d7224684339038bedcb1d0c821d88a154dbbd89aaf56dcc2ca02e438`。

单机只需安装在客户端。联机时客户端和服务端都要安装修复版。要显示击杀 NPC 的横幅，请在 `config/taczcustomdeath-common.toml` 中设置 `displayMode = "ALL_GUN"`。默认值 `PLAYERS_GUN` 只显示击杀玩家的横幅。

### 发布模组一览

| 用途 | Mod 名（`modId`） | jar 文件名 | 版本 | 下载页 | 依赖 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 核心枪械 | Timeless & Classics Guns: Zero（`tacz`） | `tacz-forge-1.20.1-1.2.0-hotfix2.jar` | `1.2.0-hotfix2` | CurseForge / Modrinth | `playeranimator`、`cloth_config`（推荐配套） |
| 枪械前置 | Player Animator（`playeranimator`） | `player-animation-lib-forge-1.0.2-rc1+1.20.jar` | `1.0.2-rc1+1.20` | CurseForge / Modrinth | 无 |
| 枪械配置前置 | Cloth Config API（`cloth_config`） | `cloth-config-11.1.136-forge.jar` | `11.1.136` | https://www.curseforge.com/minecraft/mc-mods/cloth-config-forge/ | 无 |
| 敌方 NPC | TacZ: NPCs（`tacznpcs`），使用[枪械参数与首次开火版](../compat/tacznpcs-rs01/README.md) | `tacznpcs-2.1.0-1.20.1.jar` | `2.1.0` | [本仓库：下载、校验、回退](../compat/tacznpcs-rs01/README.md) | `tacz`、`geckolib`、`smartbrainlib` |
| NPC 动画前置 | GeckoLib 4（`geckolib`） | `geckolib-forge-1.20.1-4.8.6.jar` | `4.8.6` | http://geckolib.com/ | 无 |
| NPC AI 前置 | SmartBrainLib（`smartbrainlib`） | `SmartBrainLib-forge-1.20.1-1.15.jar` | `1.15` | CurseForge / Modrinth | 无 |
| 单人任务失败界面 | GOSH Checkpoint（`gosh_checkpoint`） | [gosh_checkpoint-0.1.0.jar](../compat/gosh-checkpoint/gosh_checkpoint-0.1.0.jar) | `0.1.0` | [本地构建脚本](../compat/gosh-checkpoint/build.py) | [Chapter 死亡接口](../packs/gosh_chapter/README.md#单人任务失败界面) |
| 击杀信息横幅（客户端+服务端） | TACZ Advanced DeathInfo (Kill Banners)（`taczcustomdeath`） | `taczcustomdeath-1.0.2c.jar` | `1.0.2c` 修复版 | [下载修复版](../compat/taczcustomdeath/taczcustomdeath-1.0.2c.jar) · [覆盖与校验](#击杀提示模组) | `tacz` |
| 物品注册、事件转接、巡逻、场景恢复、章节命令与日月时间联动 | KubeJS（`kubejs`） | `kubejs-forge-2001.6.5-build.26.jar` | `2001.6.5-build.26` | CurseForge / Modrinth | `rhino`、`architectury` |
| KubeJS 前置 | Rhino（`rhino`） | `rhino-forge-2001.2.3-build.10.jar` | `2001.2.3-build.10` | CurseForge / Modrinth | 无 |
| KubeJS 前置 | Architectury（`architectury`） | `architectury-9.2.14-forge.jar` | `9.2.14` | CurseForge / Modrinth | 无 |
| 异形建筑 / 静态车 | FramedBlocks（`framedblocks`） | `[框架方块] FramedBlocks-9.4.3.jar` | `9.4.3` | https://www.curseforge.com/minecraft/mc-mods/framedblocks | 无 |
| 现代室内家具 | MrCrayfish's Furniture Mod: Refurbished（`refurbished_furniture`） | `[MrCrayfish 的家具：重制] refurbished_furniture-forge-1.20.1-1.0.20.jar` | `1.0.20` | https://mrcrayfish.com/mods/furniture_refurbished | `framework`（`>=0.7.15`） |
| 家具前置 | Framework（`framework`） | `framework-forge-1.20.1-0.8.0.jar` | `0.8.0` | https://mrcrayfish.com/mods?id=framework | 无 |
| 屋顶装饰 | Macaw's Roofs（`mcwroofs`） | `[Macaw的屋顶] mcw-roofs-2.3.2-mc1.20.1forge.jar` | `2.3.2` | https://www.curseforge.com/minecraft/mc-mods/macaws-roofs | 无 |
| 围栏 / 铁丝网 | Macaw's Fences and Walls（`mcwfences`） | `[Macaw的栅栏与墙] mcw-mcwfences-1.2.1-mc1.20.1forge.jar` | `1.2.1` | https://www.curseforge.com/minecraft/mc-mods/macaws-fences-and-walls | 无 |
| 渲染性能优化 | Embeddium（`embeddium`） | `embeddium-0.3.31+mc1.20.1.jar` | `0.3.31+mc1.20.1` | Modrinth / CurseForge | 无 |
| 加载与内存优化 | ModernFix（`modernfix`） | `modernfix-forge-5.28.9+mc1.20.1.jar` | `5.28.9+mc1.20.1` | https://modrinth.com/mod/modernfix | 无 |
| 内存占用优化 | FerriteCore（`ferritecore`） | `ferritecore-6.0.1-forge.jar` | `6.0.1` | CurseForge / Modrinth | 无 |
| 输入法修复（客户端） | IMBlocker（`imblocker`） | `[输入法冲突修复] IMBlocker-5.6.3-forge-1.17-1.20.4.jar` | `5.6.3` | https://github.com/reserveword/IMBlocker | 无 |


**配套文件**　[GOSH Checkpoint 模组](../compat/gosh-checkpoint/README.md)提供死亡菜单，同名[功能包](06-功能包架构.md#医疗与配给的版本要求)负责医疗与配给。安装功能包时还需注册急救包物品。数据包、[KubeJS 脚本](../kubejs/README.md)和[存档内置资源包](../saves/README.md#更新地图资源)均不计入 JAR 数量。车辆模型随存档加载，[车轮渲染补丁](../compat/README.md)仍需单独放在客户端 `mods/`。


## 二、仅开发期 / 暂缓项（发布打包前移出，4 个）

| 用途 | Mod 名（`modId`） | jar 文件名 | 版本 | 下载页 | 依赖 | 处理方式 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 开发期建造 | WorldEdit（`worldedit`） | `[创世神] worldedit-mod-7.2.15.jar` | `7.2.15+6463-5ca4dff` | https://enginehub.org/worldedit/ | 无 | **发布前移出** |
| 开发期选区可视化 | WorldEditCUI（`worldeditcui`） | `WorldEditCUI-1.20+01.jar` | `1.20+01` | https://github.com/EngineHub/WorldEditCUI | `worldedit`（配合使用） | **发布前移出** |
| 暂缓（联机倒地拉起） | PlayerRevive（`playerrevive`） | `PlayerRevive_FORGE_v2.0.31_mc1.20.1.jar` | `2.0.31` | https://modrinth.com/mod/playerrevive | `creativecore` | 第一章单人版不用，**发布前移出** |
| PlayerRevive 前置 | CreativeCore（`creativecore`） | `CreativeCore_FORGE_v2.12.42_mc1.20.1.jar` | `2.12.42` | https://modrinth.com/mod/creativecore | 无 | 随 `PlayerRevive` 一并**发布前移出** |

---

## 三、已确认暂不引入的候选项

以下文档早期候选模组已确认第一章暂不引入（公路、车辆、门窗与墙体均以 1.20.1 原版方块 + 上述已锁定的 4 个装饰 Mod 实现，禁止在脚本或建筑中引用）：
- `Saros's Road Blocks`、`Chipped`（及其双前置 `Resourceful Lib` + `Athena`）、`Macaw's Doors`、`Macaw's Windows`、`Leo's Abandoned Cars`、`Easy NPC`、`Accelerated Rendering`、`Effortless Building`。
