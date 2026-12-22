# GOSH 地图工程

《GOSH》是 Minecraft Java 1.20.1 的单人沙漠小镇地图。[功能包源码](packs/)包含六个正式包，另有 Chapter 和 Spawn 两个**未检验**的联调包。起始小屋、204 室、加油站和货仓已迁入地图。章节出车、[真实跳关面板](packs/gosh_chapter/README.md#真实跳关与调试面板)和片区刷敌已有代码，完整流程仍待验收。[单人死亡菜单](packs/gosh_chapter/README.md#单人任务失败界面)已接入章节跳转。固定配给恢复、机关、警报和无线电尚未实现。

## 文档写作与维护规范

以下规则仅适用于 `mc-goshmap`。

- **新建、修改或删除任何项目文档前，必须先征得用户明确同意。** 这条规则也适用于测试报告、临时记录、`PLAN.md`、`PROGRESS.md` 和 `HANDOFF.md`。用户已明确要求的操作无需重复确认。涉及授权范围外的文档时，即使只是修复链接、调整编号或按同步规则更新，也必须先列出涉及的文件和拟做的改动，取得同意后再操作。
- **以独立阅读为准。** 可适当重复读者需要的信息。例如，迁移指南可列出抽查坐标，完整清单链接到[场景 1 点位表](docs/scene1-points.md)。
- **遵循唯一事实源与同步规范。** 所有 AI 协作强制规则与交付前自检清单见 [AGENTS.md](AGENTS.md)。已实现行为以 `packs/` 下的正式源码为准，接口与参数查对应包 README，总管查[功能包架构](docs/06-功能包架构.md)；场景坐标只以点位表为准；正式敌人基线只以[第一章敌人大全](docs/08-第一章敌人大全.md)为准；其余文档只写职责并链接回主源。
- **按实际影响更新。** 只修改因本次变更而过时的内容。新增或移除模块，或模块职责、依赖、调用关系、实现状态变化时，同步更新 [GDD 中的模块关系图](docs/03-gdd.md#模块关系图)和功能包清单中受影响的部分。

关系图标明「已实现」「未检验」或「未实现」。已有草稿但尚未通过检验的包标为「未检验」。预留接口单独注明，未接通的连线用虚线，接通后改用实线。

| 文档类型 | 每篇建议正文篇幅 |
|---|---:|
| 点位表附加说明 | 390 字 |
| README、操作指南 | 1,560 字 |
| MVP 验收清单 | 1,950 字 |
| GDD、剧情、行动清单 | 3,900 字 |

数据表、代码、命令和关系图不计入正文。内容确有需要时可超出建议篇幅。

## 选择数据包

基础验收安装前四包。白盒测试加装 Enemy，正式点位联调再加 Chapter 和 Spawn。Sample 只用于测试模板。

| 数据包 | 用途 | 必需依赖 | 可选依赖 |
|---|---|---|---|
| [gosh_core](packs/gosh_core/) · 1.0 | 注册、依赖检查和状态汇总 | — | — |
| [gosh_hub](packs/gosh_hub/README.md) · 1.3 | 起始小屋、难度选择、开章入口和调试终端 | Core | Loadout、Safehouse、Chapter |
| [gosh_safehouse](packs/gosh_safehouse/README.md) · 2.3 | 204 室、简报桌、展示墙、补给桌和车门 | Core | Enemy、Loadout、Chapter、Checkpoint |
| [gosh_loadout](packs/gosh_loadout/README.md) · 1.2 | 双槽整备、备弹调试和背包结算 | Core | Chapter、Safehouse |
| [gosh_enemy](packs/gosh_enemy/README.md) · 1.2 | 白盒录点、NPC 生成、视野与战斗参数、增援和角色事件 | Core | Chapter、Alarm、Radio |
| [gosh_sample](packs/gosh_sample/README.md) · 1.0 | 手动启用与双实例隔离测试 | Core | Radio |
| [gosh_chapter](packs/gosh_chapter/README.md) · 0.2 **未检验** | 开章、出车、阶段管理、真实跳关、片区授权和任务重开 | Core | Hub、Safehouse、Loadout、Enemy、Spawn、Alarm、Checkpoint、Interact、Radio |
| [gosh_spawn](packs/gosh_spawn/README.md) · 0.1 **未检验** | 管理片区、点位和触发条件，调用 Enemy 生成敌人 | Core、Enemy | Chapter |

依赖列对应数据包登记信息。Spawn 可单独配合 Core 和 Enemy 做预检，正式出兵还需要 Chapter 授权。未实现模块列在可选依赖中时仅表示预留接口。

## 模组补丁、脚本与可选资源

- **敌人模组**使用 [TacZ: NPCs 枪械参数与首次开火补丁](compat/tacznpcs-rs01/README.md)，适配 TaCZ 1.2.0-hotfix2 和 TacZ: NPCs 2.1.0，已包含计时修复。关闭游戏后替换实例 `mods/` 中的 JAR，只保留这一版，再完整启动游戏。
- **场景脚本**按 [KubeJS 安装说明](kubejs/README.md)部署普通巡逻、广告牌哨兵和玻璃恢复脚本。它们放在实例的 `kubejs/server_scripts/`，由该实例的存档共用。
- [「红沙落日」天空盒](docs/02-style-guide.md#可选天空盒红沙落日)：从 [resourcepacks/gosh_sky/](resourcepacks/gosh_sky/) 安装可选资源包；日月随世界时间移动需要配套的 [KubeJS 客户端脚本](kubejs/client_scripts/gosh_sky.js)。
- **第一章敌人皮肤**：RS-01～RS-15 的 15 张皮肤已全部收入唯一敌人皮肤资源包 [resourcepacks/gosh_assets/](resourcepacks/gosh_assets/)。皮肤 ID 见[敌人皮肤规范](docs/08-第一章敌人大全.md#六皮肤规范与统一资源包)，实例模板绑定、重启与登记按[敌人包说明](packs/gosh_enemy/README.md)操作。

## 本地安装包与验收记录（`dist/`）

`dist/` 用于存放本地打包和测试生成的文件。[.gitignore](.gitignore) 已忽略该目录，克隆或拉取仓库时不会下载这些文件。没有 `dist/` 也可以直接从 [packs/](packs/) 安装。

- **数据包 ZIP**（如 `gosh_safehouse-2.3.zip`、`gosh_loadout-1.2.zip`）可直接复制到存档的 `datapacks/`，无需解压。修改 `packs/` 中的源码后，已有 ZIP 不会自动更新。
- **验收记录**（如 `gosh-204-checks.txt`）用于查阅测试环境、覆盖范围和检查结果，留在本地即可。

## 1. 准备测试存档

使用允许命令的单人测试世界或**存档副本**。联合验收环境为 Java 17、Forge 47.4.29、TaCZ 1.2.0-hotfix2 和默认内容包 `tacz_default_gun`。整备操作会改变背包，请用测试物品。

退出世界，将表中前四个包分别复制到测试存档的 `datapacks/`。每个包可选用 `packs/` 下的目录或 `dist/` 下对应版本的 ZIP，同一个包只保留一份。使用目录时，检查路径形如 `datapacks/gosh_core/pack.mcmeta`。更新仓库后，需另行替换存档中已安装的副本。

进入世界，在聊天栏逐行执行。等重载完成再查状态。

```mcfunction
/reload
/datapack list enabled
/function gosh_core:api/status
```

启用列表应包含上述四包。总管清单应各登记一次小屋 1.3、安全屋 2.3、整备 1.2，三者均为 `active`。若为 `standby`，用对应包的 `api/enable` 启用。若为 `missing_core`，先检查总管是否已加载。未安装的可选包可以出现在 `optional_missing`。

### 加测敌人包

**从仓库的 `saves/Gosh_main` 复制测试世界时，先在副本中替换旧版 Enemy 目录。** 使用 [packs/gosh_enemy/](packs/gosh_enemy/) 的完整内容，避免旧函数残留。保留原存档不动。

将 `packs/gosh_enemy/` 复制到测试存档的 `datapacks/`，安装上面的枪械参数补丁，按 [Enemy 安装说明](packs/gosh_enemy/README.md#安装和身份)核对 NPC 模板。重启后检查总管清单，`gosh_enemy` 1.2 应为 `active`。

- **白盒测试**在独立超平坦副本中用 `/function gosh_enemy:api/debug` 录点，检查生成、首次开火、换弹续射和掉落物堆叠。白盒试刷不分配正式巡逻路线，也不使用正式点位的反应计时。
- **正式点位联调**使用已迁入场景的独立存档副本，加装 Chapter、Spawn 和上述服务端脚本。按 [Spawn 安装与预检](packs/gosh_spawn/README.md#安装与预检)登记正式模板、检查场景，再从起始小屋开章，经 204 室出车。检查巡逻、发现玩家、交火和脱战恢复。
- **调整敌人数值**修改测试存档实际加载的 [enemy_stats.mcfunction](packs/gosh_enemy/data/gosh_enemy/functions/config/enemy_stats.mcfunction)，执行 `/reload` 后用 `/function gosh_enemy:api/stats` 查看生效值和错误。视野、反应时间、RS-06 近身范围和枪械参数见 [Enemy 配置说明](packs/gosh_enemy/README.md#统一调整敌人数值)。面板无法确认配套 JAR 是否已加载。

## 2. 选择一种场景准备方式

### 已有小屋和 204 室

**跳过建造和重建。** 先靠近小屋，执行以下命令更新门牌、路牌和开局大厅终端浮空字。原位置材质不符的牌子会跳过。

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
| 简报 | 右键北侧简报桌 | 收到三页《悬赏档案 #01》，安全屋不再弹出补给难度按钮 |
| 备弹调试与难度接口 | 执行 `/function gosh_loadout:api/debug_ammo` 与 `/function gosh_loadout:api/set_difficulty/hard` | 面板可按档位微调并重算备弹；难度接口可切换或查询档位，并已与起始小屋 1.3 联动 |
| 展示墙 | 右键东墙展示位，选择两个不同选项，再选另一槽已有的选项 | 能打开面板，两槽互换且背包无重复发放 |
| 补给 | 连续右键两次东南角补给桌 | 整备包只补备弹差额；现有版本提示医疗模块未激活，不发急救包 |
| 车门 | 完成整备后右键门口车辆 | 未装章节包时提示暂不出车，不切关 |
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

[项目宪法](docs/01-constitution.md) · [风格](docs/02-style-guide.md) · [GDD](docs/03-gdd.md) · [MVP](docs/04-mvp.md) · [行动清单](docs/05-action-plan.md) · [功能包架构与模板验收](docs/06-功能包架构.md) · [第一章剧情](docs/07-第一章剧情.md) · [第一章敌人大全](docs/08-第一章敌人大全.md) · [敌人模块设计](docs/09-敌人模块设计.md) · [敌人调试面板教程](docs/10-敌人调试面板使用教程.md) · [章节模块设计与实施方案](docs/11-章节模块设计与实施方案.md) · [模组台账](docs/modlist.md)

### 场景 1 · 66 号荒漠加油站

加油站已迁入 `Gosh_main`，原点为 `(0, 0, -400)`，无需重复粘贴。仅在独立副本中按[创世神迁移指南](docs/scene1-worldedit.md)复现。禁止在主存档执行生成或清场函数，以免覆盖 204 室。

[场景 1 点位表](docs/scene1-points.md)并列给出 28 个标记的本地坐标、主地图坐标以及敌人／机关／逃生结构的 Agent 接入规格。

### 场景 2 · 荒漠废旧货仓

废旧货仓已迁入 `Gosh_main`，原点为 `(400, 0, 0)`，无需重复粘贴。仅在独立副本中按[创世神迁移指南](docs/scene2-worldedit.md)复现。禁止在主存档安装 `gosh_scene2_build` 或执行其生成、清场函数。

[场景 2 点位与功能接入表](docs/scene2-points.md)给出 32 个标记的本地与主地图坐标、片区边界与点位清单，以及供 `gosh_interact` 使用的门禁、C4、配电箱、47 组红石灯与 300 个光源方块完整坐标。
