# Gosh_main 主世界

使用 Minecraft Java 1.20.1、Forge 47.4.29 和项目的[模组配置](../docs/modlist.md)。退出世界后，将整个 `Gosh_main` 文件夹复制到实例的 `saves/` 下。若已有同名存档，请先另存，避免混合两个版本的区块。

## 更新地图资源

完整复制主存档时，请保留和 `level.dat` 同级的 [resources.zip](Gosh_main/resources.zip)。进入单人世界会自动加载贴图和《红沙账本》V2 四首配乐。旧存档或测试副本也可以单独更新这些资源。

1. 退出游戏，备份目标存档原有的 `resources.zip`。只替换这个文件，无需解压，也不用替换区块、玩家数据或 `datapacks/`。
2. 如果以前手动安装过 GOSH 包，从游戏目录的 `resourcepacks/` 移走 `gosh_assets/`、`gosh_sky/`、`gosh_assets.rar`、`GOSH_County_Wheels.zip`、`GOSH_Muscle_Trim.zip` 和 `GOSH_Panhandle_Posters_16x.zip`、`GOSH_Panhandle_Posters_64x.zip`。如有自改贴图先另存。保留其他资源包。
3. 如果单独装过第一章音乐包，也移走 `GOSH-第一章音乐资源包.zip` 或 `GOSH-第一章音乐资源包-V2.zip`，避免多份包定义同名声音。无需把 `music/` 复制到游戏目录。
4. 重新进入世界，检查敌人皮肤、急救包、海报、车辆和天空。缺图时，先确认 ZIP 顶层能看到 `pack.mcmeta` 和 `assets/`，再核对[实例脚本](../kubejs/README.md)和 [NPC 模板](../packs/gosh_enemy/README.md#安装和身份)。需要单独检查音乐资源时，在测试副本里用[试听命令](../docs/02-style-guide.md#4-第一章配乐)。

**旧档升级无线电和自动配乐**还需退出世界，备份后更新 `datapacks/` 中的 `gosh_radio`、`gosh_chapter`、`gosh_safehouse`、`gosh_alarm` 和 `gosh_enemy`，并按[安装步骤](../packs/gosh_radio/README.md#安装)放好服务端和客户端两份同名脚本。只换 ZIP 能更新曲目，无法启用自动切歌。

**升级章末转场**时，保留本局进度的融合档需同步更新 `datapacks/gosh_chapter/`、`datapacks/gosh_radio/` 和 `resources.zip`。车声结束后，玩家会回到[旅馆结算室](../docs/第一章/scene2-points.md#旅馆结算室)。旧地图缺少这间屋子时仍可在皮卡旁完成结算。想体验完整场景，请使用含麦克莱恩镇的主存档。

**升级开场新闻和片尾通讯**时，同步替换存档的 `datapacks/gosh_radio/` 和实例的 [kubejs/client_scripts/gosh_radio.js](../kubejs/client_scripts/gosh_radio.js)。旧客户端最多容纳三句，会漏掉后续台词。保留现有服务端桥接脚本。详见[播放规则](../packs/gosh_radio/README.md#开场新闻与片尾通讯)。

维护源码和添加音乐见[打包与更新](../docs/02-style-guide.md#打包与更新)。

## 主世界坐标

坐标按 X、Y、Z 排列。起始小屋和安全屋优先使用包内传送命令。两个场景的原点用于定位建筑，标记羊毛位于站立面下一格。

| 地点 | 坐标或方块位置 | 游戏内命令 |
|---|---|---|
| 起始小屋 · 世界出生点 | `-80 0 0` | `/function gosh_hub:api/tp_hub` |
| 汽车旅馆 204 室 · 建筑原点 | `0 0 0`，进屋锚点 `0 0 -1` | `/function gosh_safehouse:api/tp` |
| 场景 1 · 加油站原点 | `0 0 -400` | `/tp @s 0.5 0 -399.5` |
| 场景 2 · 废旧货仓原点 | `400 0 0` | `/tp @s 400.5 0 0.5` |

两屋之间的公路沿 X 轴延伸，黄色中线从 `(-106,-1,14)` 到 `(16,-1,14)`。存档保留了玩家上次退出的位置，进入后可用上表命令返回起始小屋。

## 场景点位核对

| 点位表 | 本地羊毛坐标 | 主世界羊毛坐标 |
|---|---|---|
| [场景 1](../docs/第一章/scene1-points.md) · RS-03 Coyote（点位表旧标牌 RS-02 Coyote） | `0 -1 -18` | `0 -1 -418` |
| [场景 2](../docs/第一章/scene2-points.md) · 2A 触发线 | `0 -1 18` | `400 -1 18` |

场景 1 的本地 Z 减 400，场景 2 的本地 X 加 400。点位表中的主地图坐标已经换算，可直接使用。

存档已建好起始小屋、204 室和公路，并自带[项目数据包](../README.md#选择数据包)。功能源码在 [packs/](../packs/)，更新 `resources.zip` 只会改变资源。若要更新玩法，还需同步对应的 `datapacks/` 和[实例脚本](../kubejs/README.md)。实机测试请使用独立存档副本。
