# GOSH 地图工程

《GOSH》是 Minecraft Java 1.20.1 的单人沙漠小镇地图。仓库已有六个数据包：总管、示例、起始小屋、204 安全屋、整备和白盒敌人。章节、检查点、机关、警报和无线电没有独立功能包；章节切换、医疗和正式关卡未接入。以下安装和实测步骤针对现有功能，不代表已完成验收。

## 文档写作与维护规范

以下规则仅适用于 `mc-goshmap`。

- **新建、修改或删除任何项目文档前，必须先征得用户明确同意。** 这条规则也适用于测试报告、临时记录、`PLAN.md`、`PROGRESS.md` 和 `HANDOFF.md`。用户已明确要求的操作无需重复确认。涉及授权范围外的文档时，即使只是修复链接、调整编号或按同步规则更新，也必须先列出涉及的文件和拟做的改动，取得同意后再操作。
- **以独立阅读为准。** 可适当重复读者需要的信息。例如，迁移指南可列出抽查坐标，完整清单链接到[场景 1 点位表](docs/scene1-points.md)。
- **遵循唯一事实源与同步规范。** 所有 AI 协作强制规则与交付前自检清单见 [AGENTS.md](AGENTS.md)。已实现包的接口与参数只以 `packs/<pack>/README.md` 为准；场景坐标只以点位表为准；正式敌人基线只以[第一章敌人大全](docs/08-第一章敌人大全.md)为准；其余文档只写职责并链接回主源。
- **按实际影响更新。** 只修改因本次变更而过时的内容。新增或移除模块，或模块职责、依赖、调用关系、实现状态变化时，同步更新 [GDD 中的模块关系图](docs/03-gdd.md#模块关系图)和功能包清单中受影响的部分。

各关系图中的模块节点须标明「已实现」或「未实现」。仅预留接口的模块标为「未实现」，注明「已预留接口」，接通后再将对应连线从虚线改为实线。

| 文档类型 | 每篇建议正文篇幅 |
|---|---:|
| 点位表附加说明 | 390 字 |
| README、操作指南 | 1,560 字 |
| MVP 验收清单 | 1,950 字 |
| GDD、剧情、行动清单 | 3,900 字 |

数据表、代码、命令和关系图不计入正文。内容确有需要时可超出建议篇幅。

## 选择数据包

| 目录 | 用途 | 联合验收 |
|---|---|---|
| [gosh_core](packs/gosh_core/) · 1.0 | 总管，负责注册、依赖检查和状态汇总 | 必装 |
| [gosh_hub](packs/gosh_hub/README.md) · 1.2 | 极简开局大厅（难度联动、简要说明、进入 204 室）与管理员调试终端 | 装 |
| [gosh_safehouse](packs/gosh_safehouse/README.md) · 2.2 | 第一章开场的 204 室、简报桌、发光挂板展示墙、补给桌和车门 | 装，依赖 TaCZ |
| [gosh_loadout](packs/gosh_loadout/README.md) · 1.1 | 双槽整备、补给难度接口、各档备弹调试和背包结算 | 装，依赖 TaCZ |
| [gosh_enemy](packs/gosh_enemy/README.md) · 1.0 | 白盒录点、站位、分区生成、一次性增援和角色事件 | 敌人联合验收时加装，依赖 gosh_core、TaCZ、TacZ: NPCs |
| [gosh_sample](packs/gosh_sample/README.md) · 1.0 | 建包模板，验证手动启用与双实例隔离 | 仅测模板时装 |

## 客户端兼容补丁与可选资源

- [TacZ: NPCs 计时兼容补丁](compat/tacznpcs-clock/README.md)：用于 TaCZ 1.2.0-hotfix2 与 TacZ: NPCs 2.1.0 的组合，针对重装兵等泵动武器只开一枪的问题。关闭游戏后，把替换版 JAR 放入实例 `mods/`，不要与上游原版同时安装。安装、回退和 MIT 许可见链接。
- [「红沙落日」天空盒](docs/02-style-guide.md#可选天空盒红沙落日)：从 [resourcepacks/gosh_sky/](resourcepacks/gosh_sky/) 安装可选资源包；日月随世界时间移动需要配套的 [KubeJS 客户端脚本](kubejs/client_scripts/gosh_sky.js)。
- **第一章敌人皮肤**：唯一敌人皮肤资源包为 [resourcepacks/gosh_assets/](resourcepacks/gosh_assets/)，当前包含 RS-01～RS-05 五张皮肤（`rs_01_smoke.png`～`rs_05_static.png`）。启用客户端 `file/gosh_assets`，并让实例 `config/tacznpc_loadouts.json` 的 `rs_01_smoke`～`rs_05_static` 五套模板分别指向同名 `gosh:entity/enemy/rs_XX_代号.png`、`slim:false`；后续皮肤按[敌人皮肤规范](docs/08-第一章敌人大全.md#六皮肤规范与统一资源包)的 `rs_XX_代号.png` 规则继续放进同一包。

## 本地安装包与验收记录（`dist/`）

`dist/` 用于存放本地打包和测试生成的文件。[.gitignore](.gitignore) 已忽略该目录，克隆或拉取仓库时不会下载这些文件。没有 `dist/` 也可以直接从 [packs/](packs/) 安装。

- **数据包 ZIP**（如 `gosh_safehouse-2.2.zip`、`gosh_loadout-1.1.zip`）可直接复制到存档的 `datapacks/`，无需解压。修改 `packs/` 中的源码后，已有 ZIP 不会自动更新。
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

启用列表应包含上述四包。总管清单应各登记一次小屋 1.2、安全屋 2.2、整备 1.1，三者均为 `active`。若为 `standby`，用对应包的 `api/enable` 启用。若为 `missing_core`，先检查总管是否已加载。未安装的可选包可以出现在 `optional_missing`。

### 加测敌人包

将 `packs/gosh_enemy/` 复制到测试存档的 `datapacks/`，按上文安装 [TacZ: NPCs 2.1.0 计时兼容替换版](compat/tacznpcs-clock/README.md)，再按[敌人包说明](packs/gosh_enemy/README.md)核对白盒模板并重启客户端。重载后总管应多出一条启用的 `gosh_enemy` 1.0。用独立超平坦副本手搭场地，再用 `/function gosh_enemy:api/debug` 录点。联合验收时检查掉落备弹能和整备包同口径物品堆叠，清场不影响 204 室或地面物品。单独试刷重装兵，确认第一枪后能上膛并再次开火。完整步骤见[敌人模块验收](docs/09-敌人模块设计.md)。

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
| 备弹调试与难度接口 | 执行 `/function gosh_loadout:api/debug_ammo` 与 `/function gosh_loadout:api/set_difficulty/hard` | 面板可按档位微调并重算备弹；难度接口可切换或查询档位，并已与起始小屋 1.2 联动 |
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

在独立建造存档中完成场景，再按[创世神迁移指南](docs/scene1-worldedit.md)导出 `.schem`，预览并粘贴到第一章主地图的规划原点 `(0, 0, -400)`。请勿在主存档执行场景 1 的生成或清场函数，以免覆盖原点附近的 204 室。

[场景 1 点位表](docs/scene1-points.md)并列给出 28 个标记的本地坐标、主地图规划坐标以及敌人／机关／逃生结构的 Agent 接入规格。

### 场景 2 · 荒漠废旧货仓

在独立建造存档 `场景2建造` 中完成场景，再按[创世神迁移指南](docs/scene2-worldedit.md)导出 `.schem`，预览并粘贴到第一章主地图的规划原点 `(400, 0, 0)`。主存档不要安装 `gosh_scene2_build` 或执行其生成／清场函数，以免覆盖原点附近的 204 室。

[场景 2 点位与功能接入表](docs/scene2-points.md)给出 32 个标记的本地与主地图规划坐标、`gosh_enemy` 片区边界与点位清单，以及供 `gosh_interact` 使用的门禁、C4、配电箱、47 组红石灯与 300 个光源方块完整坐标。
