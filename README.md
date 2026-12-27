# GOSH 地图工程

《GOSH》是一张单人枪战地图。第一章《红沙账本》从荒漠公路旁的小屋开始。你要去 204 室选枪，开车到加油站，再从北院车库下到地下。

**第一章已接通到旅馆结算室。** 车库下楼后击杀怀特，在交易厅长桌领卡，走单向出口回肌肉车。到货仓刷卡进门，破门击杀屠夫，带账本上皮卡。车声结束后回到[麦克莱恩镇汽车旅馆的夜班后室](packs/gosh_chapter/README.md#皮卡撤离与旅馆结算)，在柜台前查看战绩。详见[机关流程与重试](packs/gosh_interact/README.md)和[警报规则](packs/gosh_alarm/README.md)。完整的手动通关体验仍待验证。

## 第一次玩

已经装好配套客户端和地图的话，从起始小屋开始就行。

1. 右键北侧的「难度与说明」选难度，再去东侧点「开始第一章」。两边都能看到这次委托的来由。在聊天栏确认后进入 204 室。电视新闻和线人接话会显示在左上角，可以边看边整备。
2. 右键东墙上的枪选装备。想省事就点一个预设。出门前去东南角的补给桌拿备弹和急救包。
3. 右键门口的黑色肌肉车，在车门旁等 3 秒。到加油站后，进北院车库就会自动存点。

**连续 6 秒没受伤，每秒回半颗心，最多恢复到半血。** 想回满，可以按住右键用急救包，或右键车库、主仓入口的「治疗与补给」箱。每处箱子一局只能领一次。详见[回血和补给规则](packs/gosh_checkpoint/README.md#玩法)。

死了想接着打，点「重试检查点」。想从加油站重新打，点「重新开始任务」。想回 204 室换枪，点「返回安全屋」。

## 从仓库安装

用 Minecraft Java 1.20.1、Forge 47.4.29 和 Java 17。先关掉游戏。下面说的「游戏目录」就是启动器里这个版本实际使用的文件夹，打开后能看到 `mods` 和 `saves`。

| 要做什么 | 文件放在哪 |
|---|---|
| 准备地图 | 把 [Gosh_main](saves/Gosh_main/) 整个复制到游戏目录的 `saves/` 下。已有同名存档就给新副本换个文件夹名，别覆盖自己的进度。地图里已装好数据包，也已建好小屋和 204 室 |
| 装模组 | 按[模组清单](docs/modlist.md)装到 `mods/`，包括[死亡菜单](compat/gosh-checkpoint/README.md#安装)和[敌人开火补丁](compat/tacznpcs-rs01/README.md)。同一模组只留一份 |
| 装 NPC 配置 | 将 [compat/tacznpcs-rs01/config/](compat/tacznpcs-rs01/config/) 里的 `tacznpc_loadouts.json` 和 `tacznpc_factions.json` 直接放到游戏目录的 `config/`。已有同名文件先备份，改过其他 NPC 的玩家请看[合并方法](compat/tacznpcs-rs01/README.md#安装-npc-配置) |
| 替换击杀提示模组 | **用 `compat/taczcustomdeath/` 里的[修复版 JAR](compat/taczcustomdeath/taczcustomdeath-1.0.2c.jar) 覆盖 `mods/` 中的同名原版。** 首次安装直接放入修复版即可 |
| 装脚本 | 将 [startup_scripts](kubejs/startup_scripts/)、[server_scripts](kubejs/server_scripts/) 和 [client_scripts](kubejs/client_scripts/) 分别放进游戏目录 `kubejs/` 下的同名文件夹。脱战回血需要服务端的 [gosh_recovery.js](kubejs/server_scripts/gosh_recovery.js)。无线电的服务端和客户端各有一个 `gosh_radio.js`，两份都要装。[脚本清单](kubejs/README.md#安装)里有每个文件的用途 |
| 地图资源 | 单人进入地图会自动加载存档根目录的 [resources.zip](saves/Gosh_main/resources.zip)，包含敌人皮肤、急救包贴图、车辆、高清海报、「红沙落日」和四首[《红沙账本》V2 配乐](docs/02-style-guide.md#4-第一章配乐)。无需手动勾选资源包。装好[无线电包](packs/gosh_radio/README.md)和两端脚本后会自动切歌，实机待验收 |

**从旧版升级时**，退出游戏，移走客户端 `resourcepacks/` 里的旧 GOSH 包和单独安装的第一章音乐包。只更新贴图和音乐时，用仓库的 `resources.zip` 替换目标存档的同名文件即可保留进度。详见[升级说明](saves/README.md#更新地图资源)。

装好后重新启动游戏，进「单人游戏」打开刚复制的世界。下面的命令留给单独测试功能包的人，正常玩可以跳过。

## 选择数据包

只测小屋和 204 室可以装前四个包。第一章游玩还需 Enemy、Chapter、Spawn、Checkpoint、Alarm 和 Interact。要显示无线电字幕和自动切歌，还需 Radio。Sample 用于测试。

| 数据包 | 用途 | 必需依赖 | 可选依赖 |
|---|---|---|---|
| [gosh_core](packs/gosh_core/) · 1.0 | 注册、依赖检查和状态汇总 | — | — |
| [gosh_hub](packs/gosh_hub/README.md) · 1.3 | 起始小屋、难度选择、开章入口和调试终端 | Core | Loadout、Safehouse、Chapter |
| [gosh_safehouse](packs/gosh_safehouse/README.md) · 2.3 | 204 室、简报桌、展示墙、补给桌和车门 | Core | Enemy、Loadout、Chapter、Checkpoint、Radio |
| [gosh_loadout](packs/gosh_loadout/README.md) · 1.3 | 选枪、换配件、发放备弹 | Core | Chapter、Safehouse |
| [gosh_enemy](packs/gosh_enemy/README.md) · 1.3 | 测试刷怪点、生成敌人、管理视野、战斗、难度倍率、增援与[清洁工伏击](packs/gosh_enemy/README.md#清洁工伏击) | Core | Chapter、Alarm、Radio、Loadout |
| [gosh_sample](packs/gosh_sample/README.md) · 1.0 | 手动启用与双实例隔离测试 | Core | Radio |
| [gosh_chapter](packs/gosh_chapter/README.md) · 0.3 **未检验** | 开始任务、出车、保存进度、切换战斗区域和重试 | Core | Hub、Safehouse、Loadout、Enemy、Spawn、Alarm、Checkpoint、Interact、Radio |
| [gosh_spawn](packs/gosh_spawn/README.md) · 0.1 **未检验** | 决定敌人在哪里、什么时候出现 | Core、Enemy | Chapter |
| [gosh_checkpoint](packs/gosh_checkpoint/README.md) · 0.1 | 发急救包、记录补给箱领取次数、重试时补齐物资 | Core、Loadout | Chapter、Safehouse |
| [gosh_alarm](packs/gosh_alarm/README.md) · 0.1 | 目击、枪声和剧情警报，向当前片区请求增援 | Core、Spawn、Enemy、Chapter | 无 |
| [gosh_interact](packs/gosh_interact/README.md) · 0.1 | 门禁卡、供电、C4、账本与关卡车辆 | Core、Chapter | 无 |
| [gosh_radio](packs/gosh_radio/README.md) · 0.1 **未检验** | 四频道无线电 HUD、[开场新闻与片尾通讯](packs/gosh_radio/README.md#开场新闻与片尾通讯)、V2 配乐切换 | Core、Chapter | Alarm、Enemy |

「必需依赖」表示包注册时的启动条件。正式出兵还需要 Chapter 授权，完整剧情需要同时加载机关与警报包。Chapter 和 Spawn 已分段联调，整章自然通关仍标为未检验。Radio 读取章节、警报和敌人状态，缺少它仍可推进剧情。

## 模组补丁、脚本与可选资源

- 名字里都有 Checkpoint 的两个文件分别放在不同地方。存档里的[数据包](packs/gosh_checkpoint/README.md#安装)管急救包和补给，`mods/` 里的 [JAR](compat/gosh-checkpoint/README.md) 管死亡时的三个按钮。
- [敌人补丁](compat/tacznpcs-rs01/README.md)适配 TaCZ 1.2.0-hotfix2 和 TacZ: NPCs 2.1.0，已经包含计时修复。换过 JAR 后要重启游戏。
- 击杀提示补丁修复了反复读取枪械图标造成的内存泄漏。它与原版同名同版本，详见[文件校验和 NPC 击杀提示设置](docs/modlist.md#击杀提示模组)。
- [场景脚本](kubejs/README.md)负责巡逻、广告牌哨兵、玻璃恢复和跳关命令。同一游戏目录下的所有存档共用这些脚本。
- 「红沙落日」随地图加载。要让日月按世界时间移动，可另装[客户端脚本](kubejs/client_scripts/gosh_sky.js)。[车轮渲染补丁](compat/README.md)仍放在 `mods/`。
- 美术维护只改 [gosh_assets](resourcepacks/gosh_assets/)。[资源打包说明](docs/02-style-guide.md#打包与更新)列出生成和核对命令。替换皮肤时查[皮肤编号](docs/第一章/08-第一章敌人大全.md#六皮肤规范与统一资源包)和[模板设置](packs/gosh_enemy/README.md#安装和身份)。

## 本地安装包与验收记录（`dist/`）

`dist/` 用于存放本地打包和测试生成的文件。[.gitignore](.gitignore) 已忽略该目录，克隆或拉取仓库时不会下载这些文件。没有 `dist/` 也可以直接从 [packs/](packs/) 安装。

- **数据包 ZIP**（如 `gosh_safehouse-2.3.zip`、`gosh_loadout-1.3.zip`）可直接复制到存档的 `datapacks/`，无需解压。修改 `packs/` 中的源码后，已有 ZIP 不会自动更新。
- **验收记录**（如 `gosh-204-checks.txt`）用于查阅测试环境、覆盖范围和检查结果，留在本地即可。

## 1. 准备测试存档

**已经复制完整地图的玩家可以跳过这一步。** 如果只想测单个功能，请另开允许使用命令的单人世界，或复制一份现有世界。选枪、补给会改动背包。测试时使用 Java 17、Forge 47.4.29、TaCZ 1.2.0-hotfix2 和默认内容包 `tacz_default_gun`。

退出世界，将表中前四个包分别复制到测试存档的 `datapacks/`。每个包可选用 `packs/` 下的目录或 `dist/` 下对应版本的 ZIP，同一个包只保留一份。使用目录时，检查路径形如 `datapacks/gosh_core/pack.mcmeta`。空白测试世界如需地图外观，再把 [resources.zip](saves/Gosh_main/resources.zip) 放在该世界的 `level.dat` 旁。更新仓库后，需另行替换存档中已安装的副本。

进入世界，在聊天栏逐行执行。等重载完成再查状态。

```mcfunction
/reload
/datapack list enabled
/function gosh_core:api/status
```

启用列表应包含上述四包。总管清单应各登记一次小屋 1.3、安全屋 2.3、整备 1.3，三者均为 `active`。若为 `standby`，用对应包的 `api/enable` 启用。若为 `missing_core`，先检查总管是否已加载。未安装的可选包可以出现在 `optional_missing`。

### 加测敌人包

用最新的 `Gosh_main` 副本时，先检查 `gosh_enemy` 是否已启用。只在使用旧存档或单独更新敌人包时，才需要退出世界，用 [gosh_enemy](packs/gosh_enemy/) 整个替换副本里原来的同名目录。

装好枪械补丁，按 [Enemy 安装说明](packs/gosh_enemy/README.md#安装和身份)核对 NPC 模板。重启后检查总管清单，`gosh_enemy` 1.3 应为 `active`。

- **白盒测试**在独立超平坦副本中用 `/function gosh_enemy:api/debug` 录点，检查生成、首次开火、换弹续射和掉落物堆叠。白盒试刷不分配正式巡逻路线，也不使用正式点位的反应计时。
- **正式点位联调**使用已迁入场景的独立存档副本，加装 Chapter、Spawn 和上述服务端脚本。按 [Spawn 安装与预检](packs/gosh_spawn/README.md#安装与预检)登记正式模板、检查场景，再从起始小屋开章，经 204 室出车。检查巡逻、发现玩家、交火和脱战恢复。
- **调整敌人数值**修改测试存档实际加载的 [enemy_stats.mcfunction](packs/gosh_enemy/data/gosh_enemy/functions/config/enemy_stats.mcfunction)，执行 `/reload` 后用 `/function gosh_enemy:api/stats` 查看生效值和错误。视野、反应时间、RS-06 近身范围、枪械参数和难度倍率见 [Enemy 配置说明](packs/gosh_enemy/README.md#统一调整敌人数值)。面板无法确认配套 JAR 是否已加载。

## 2. 选择一种场景准备方式

### 已有小屋和 204 室

**旧存档才需要检查门牌和展示墙。** 不用重建地图。先到起始小屋旁，执行下面两条命令更新门牌、路牌和终端上方的文字。原位置的方块已被换掉时，命令会跳过这块牌子。

```mcfunction
/function gosh_hub:api/repair_signs
/function gosh_hub:api/settings/repair
```

再靠近 204 室，等待房间区块和锚点加载。旧版房间会自动迁移。执行刷新后稍等片刻再查版本。

```mcfunction
/function gosh_safehouse:api/refresh_rack
/data get storage gosh_safehouse:state schema_version
/function gosh_safehouse:api/tp
```

预期版本为 `4`，门牌居中贴于门上方，讲台档案同步更新，东墙已替换为 5×2 发光挂板（五个展示位），原建筑与容器内容保留。`refresh_rack` 只请求刷新展示，无法补回已迁移房间里被拆掉的挂板。若找不到锚点，先确认位置和区块加载情况。

### 全新空白世界

**以下命令会覆盖地形、修改世界规则和出生点。** 仅在主世界空白超平坦测试区执行（主存档 `saves/Gosh_main` 出生点位于起始小屋 `(-80, 0, 0)`）。小屋的 Y 是地板层，204 室的 Y 是站立层。两处相隔 64 格，在空白世界按下面顺序建造时，最后建造的 204 室会覆盖世界出生点。

```mcfunction
/gamemode spectator @s
/tp @s 32 80 0
```

等待两侧区块加载后逐行执行。确认传送到房间内再切换模式。

```mcfunction
/function gosh_hub:api/install_default
/execute positioned 64 65 0 run function gosh_safehouse:api/install
/function gosh_safehouse:api/tp
/gamemode adventure @s
```

## 3. 验收 204 室与整备

在冒险模式下靠近交互点右键，验证实际点击能打开面板。聊天按钮使用 `/trigger`，普通玩家可用。管理命令仍需要权限。

| 检查点 | 操作 | 通过条件 |
|---|---|---|
| 简报 | 右键北侧简报桌 | 收到三页[《悬赏档案 #01》](packs/gosh_safehouse/README.md#204-室玩法)。第三页列出三档急救包配给，和讲台上的书一致 |
| 备弹调试与难度接口 | 执行 `/function gosh_loadout:api/debug_ammo` 与 `/function gosh_loadout:api/set_difficulty/hard` | 面板可按档位微调并重算备弹；难度接口可切换或查询档位，并已与起始小屋 1.3 联动 |
| 展示墙 | 右键东墙展示位，选择两个不同选项，再选另一槽已有的选项 | 能打开面板，两槽互换且背包无重复发放 |
| 补给 | 连续右键两次东南角补给桌 | 第一次补齐备弹和急救包，第二次不会越领越多。没装检查点包时仍能补备弹 |
| 车门 | 完成整备后右键门口车辆 | 若第一章未启用，车会留在原地并显示提示 |
| 会话 | 打开面板，执行重载，再点击旧按钮 | 旧按钮失效，重新右键可打开，已保存选择保留 |

可在选择前后分别执行以下命令。最后一行读取紧邻的检查结果，期间不要调用其他功能。

```mcfunction
/function gosh_safehouse:api/status
/function gosh_loadout:api/status
/function gosh_loadout:api/check_ready
/data get storage gosh_protocol:call result
```

空白进度预期 `ready:0b` 和 `no_loadout`。选择后背包中有匹配的正式配发物品，预期 `ready:1b` 和 `ok`。已有选择但缺少对应物品时为 `missing_in_inventory`。

## 4. 验收起始小屋与传送

在 204 室内执行。小屋管理员调试菜单使用 `/function`，需要命令权限（1.2 版已取消自动发放手册）。

```mcfunction
/function gosh_hub:api/tp_hub
/function gosh_hub:api/menu
/function gosh_hub:api/tp/back
```

确认门牌为“起始小屋 / START HUB”，分别右键北侧“难度与说明”和东侧“开始第一章”终端，测试 `/trigger gosh_hub` 切难度（同步备弹档位）与进入 204 室；管理员可用 `menu`/`tp/back` 回到刚才位置。

## 5. 验收可选依赖和重载

站在 204 室东墙旁，逐条执行并观察展示。暂停整备包后应切换为五个原版占位物，重新启用后恢复。重载后检查每个功能包只有一条登记，已选槽位和补给难度保留。退出世界再进入，复查一次。

```mcfunction
/function gosh_loadout:api/disable
/function gosh_loadout:api/enable
/reload
/function gosh_core:api/status
/function gosh_loadout:api/status
```

## 设计与验收文档

[项目宪法](docs/01-constitution.md) · [风格](docs/02-style-guide.md) · [GDD](docs/03-gdd.md) · [MVP](docs/04-mvp.md) · [行动清单](docs/05-action-plan.md) · [功能包架构与模板验收](docs/06-功能包架构.md) · [第一章剧情](docs/第一章/07-第一章剧情.md) · [第一章敌人大全](docs/第一章/08-第一章敌人大全.md) · [敌人模块设计](docs/09-敌人模块设计.md) · [敌人调试面板教程](docs/10-敌人调试面板使用教程.md) · [章节模块设计与实施方案](docs/第一章/11-章节模块设计与实施方案.md) · [模组台账](docs/modlist.md)

### 场景 1 · 66 号荒漠加油站

加油站已迁入 `Gosh_main`，原点为 `(0, 0, -400)`，无需重复粘贴。仅在独立副本中按[创世神迁移指南](docs/第一章/scene1-worldedit.md)复现。禁止在主存档执行生成或清场函数，以免覆盖 204 室。

[场景 1 点位表](docs/第一章/scene1-points.md)并列给出 28 个标记的本地坐标、主地图坐标以及敌人／机关／逃生结构的 Agent 接入规格。

### 场景 2 · 荒漠废旧货仓

废旧货仓已迁入 `Gosh_main`，原点为 `(400, 0, 0)`，无需重复粘贴。仅在独立副本中按[创世神迁移指南](docs/第一章/scene2-worldedit.md)复现。禁止在主存档安装 `gosh_scene2_build` 或执行其生成、清场函数。

[场景 2 点位与功能接入表](docs/第一章/scene2-points.md)给出 32 个标记的本地与主地图坐标、片区边界与点位清单，以及供 `gosh_interact` 使用的门禁、C4、配电箱、47 组红石灯与 300 个光源方块完整坐标。

## 文档写作与维护规范

以下规则仅适用于 `mc-goshmap`。

- **新建、修改或删除任何项目文档前，必须先征得用户明确同意。** 这条规则也适用于测试报告、临时记录、`PLAN.md`、`PROGRESS.md` 和 `HANDOFF.md`。用户已明确要求的操作无需重复确认。涉及授权范围外的文档时，即使只是修复链接、调整编号或按同步规则更新，也必须先列出涉及的文件和拟做的改动，取得同意后再操作。
- **以独立阅读为准。** 可适当重复读者需要的信息。例如，迁移指南可列出抽查坐标，完整清单链接到[场景 1 点位表](docs/第一章/scene1-points.md)。
- **遵循唯一事实源与同步规范。** 所有 AI 协作强制规则与交付前自检清单见 [AGENTS.md](AGENTS.md)。已实现行为以 `packs/` 下的正式源码为准，接口与参数查对应包 README，总管查[功能包架构](docs/06-功能包架构.md)；场景坐标只以点位表为准；正式敌人基线只以[第一章敌人大全](docs/第一章/08-第一章敌人大全.md)为准；其余文档只写职责并链接回主源。
- **按实际影响更新。** 只修改因本次变更而过时的内容。新增或移除模块，或模块职责、依赖、调用关系、实现状态变化时，同步更新 [GDD 中的模块关系图](docs/03-gdd.md#模块关系图)和功能包清单中受影响的部分。

关系图标明「已实现」「未检验」或「未实现」。已有草稿但尚未通过检验的包标为「未检验」。预留接口单独注明，未接通的连线用虚线，接通后改用实线。

| 文档类型 | 每篇建议正文篇幅 |
|---|---:|
| 点位表附加说明 | 390 字 |
| README、操作指南 | 1,560 字 |
| MVP 验收清单 | 1,950 字 |
| GDD、剧情、行动清单 | 3,900 字 |

数据表、代码、命令和关系图不计入正文。内容确有需要时可超出建议篇幅。
