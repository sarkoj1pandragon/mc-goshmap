# gosh_checkpoint · 战地医疗和配给 0.1

在北院车库和主仓入口，右键「治疗与补给」箱就能回满血，不会消耗急救包。

## 玩法

拿着急救包按住右键约 1.6 秒（32 游戏刻），就能回满血，再多两颗黄心，持续 15 秒。中途松手不扣包。满血、吃饱了也能用。再用一个只会补回两颗黄心并刷新时间，黄心不会越攒越多。

开局和重试时会按难度发急救包。平时去补给点，身上少几个就补几个，副手里的也算。已经够了就不再发，多出来的也会保留。

| 难度 | 简单 | 普通 | 困难 |
|---|---:|---:|---:|
| 战地急救包 | 4 | 2 | 1 |

| 到了哪里 | 能拿到什么 |
|---|---|
| [204 室](../gosh_safehouse/README.md#204-室玩法)东南角的补给桌 | 补足急救包和[备弹](../gosh_loadout/README.md#玩家流程)，可以再来 |
| [车库](../../docs/scene1-points.md)和[主仓入口](../../docs/scene2-points.md)的箱子 | 先回满血，再补足急救包和备弹。不会消耗手里的包，也不会给黄心或刷新黄心时间。枪和弹匣保持原样 |
| 只走进检查点 | 自动存进度。想回血或拿物资，还得自己右键箱子 |

**两个箱子各能用一次。** 只缺血也能开箱，回满血就算用过了。血和物资都满时不扣次数。要是背包装不下，这次就不会治疗或扣次数，腾出位置再点就行。

**重试检查点后**，你会满血复活，保留选好的枪和配件，弹匣装满，备弹和急救包按难度补齐。反复重试不会多拿物资。当前检查点的箱子会关闭，即使之前没用过。另一处的箱子不受影响。重新开始任务后，两处都能再用。

刚开章、返回 204 室或重新开始任务时，也会按已选装备和难度重新发物资。货仓能在哪里换枪，见[货仓整备说明](../gosh_chapter/README.md#真实跳关与调试面板)。

## 安装

用的是仓库里的 [Gosh_main](../../saves/Gosh_main/) 副本，存档里已经有这个数据包。先按[首页](../../README.md#从仓库安装)装好游戏。缺急救包或死亡按钮时，分开检查这几处。

1. **找不到急救包**，检查游戏目录的 `kubejs/startup_scripts/` 里有没有 [gosh_medkit.js](../../kubejs/startup_scripts/gosh_medkit.js)。装好后完全退出并重启游戏。
2. **有物品但贴图不对**，在资源包里启用 [gosh_assets](../../resourcepacks/gosh_assets/)，里面有[急救包贴图](../../resourcepacks/gosh_assets/assets/gosh/textures/item/medkit_field.png)。
3. **死后没有三个按钮**，检查 `mods/` 里的[死亡菜单模组](../../compat/gosh-checkpoint/README.md#安装)。要开启死亡不掉落（`keepInventory true`），关闭立即重生（`doImmediateRespawn false`）。

单独测试时，把本包、[Core](../gosh_core/) 和 [Loadout 1.3](../gosh_loadout/README.md) 放进测试存档的 `datapacks/`。整备包要支持 `reserve_slot`。执行 `/function gosh_checkpoint:api/status`，看到 `active` 就是已启用。看到 `blocked` 就按 `missing` 里列出的缺项检查整备包和物品脚本。跑完整流程还要装 [Chapter](../gosh_chapter/README.md)、安全屋、Spawn、Enemy、Hub 和配套模组，见[功能包清单](../../README.md#选择数据包)。

## 独立副本验收

1. 从小屋选困难，进 204 室选枪，拿好一个包和全额备弹。出车后带伤走进车库，确认只存进度，没自动回血。
2. 右键箱子，确认红心回满、没有多出黄心、包还在。用掉包再点一次，应该领不到。执行 `/reload` 后也一样。
3. 死后选「重试检查点」，确认满血、物资齐全，车库箱子已经关闭。
4. 想测后半段，用 `/goshchapter goto 30` 换枪、走出整备区再重试。用 `/goshchapter goto 40` 测主仓的箱子。跳关会改写这局进度，主线暂时还走不到主仓。

## 接口和存储

本包版本 `0.1`，用于 Minecraft Java 1.20.1、Forge 47.4.29、数据包格式 15，限单人。急救包的黄心来自伤害吸收 I。它不补饥饿值，也没有持续回血、减伤或抗火效果。原版金苹果保持原样。

`required: ["gosh_core","gosh_loadout"]`，`optional: ["gosh_chapter","gosh_safehouse"]`。通过 `#gosh_core:register`、`resolve`、`publish`、`report` 登记，默认自动启用。管理入口为 `api/enable`、`api/disable` 和 `api/status`。以下调用以玩家执行，参数和回执使用 `storage gosh_protocol:call packet` 和 `result`。

| 入口 | 约定 |
|---|---|
| `api/restore` | Chapter 经 `#gosh_chapter:call/checkpoint/restore` 传入 `{from:"gosh_chapter",mode:"initial"}`（204）或 `mode:"restore"`（战斗）。只结算物资与生命，不改阶段或开轮 |
| `api/safehouse_medkit` | 订阅 `#gosh_safehouse:checkpoint_safehouse_medkit`，由补给桌传入 `{from:"motel_204"}`。独立补足急救包 |
| `api/claim` | 补给箱交互触发。检查主世界、距离、章节、局号、检查点及限领记录。成功返回 `{ok:1b,medkits:数量}`，触发治疗时附带 `healed:1b`。失败返回 `ok:0b` 和 `reason` |

通过 `#gosh_checkpoint:call/chapter/query_stage` 读取已提交的阶段。通过 `#gosh_checkpoint:call/loadout/` 下的 `set_difficulty`、`restore_loadout`、`resupply` 标签查询难度和结算背包。副手计入持有量，可直接补到副手的普通急救包堆。需要新增药品堆时先预留一格。重试时背包装不下，Chapter 暂停刷敌，整理背包后自动重试。只有核验通过才记账。

`gosh_checkpoint:state` 保存 `enabled` 和 `boxes{run_id,garage,warehouse}`，重载不会清空。重试关闭状态由 Chapter 按局保存。停用本包或章节包后撤去补给箱的交互与展示，重新启用保留本局记录。`gosh_checkpoint:runtime` 保存运行状态，`gosh_checkpoint:work` 与 `gosh.cp.tmp` 用于单次结算。脱战回血、机关恢复和任务凭据另行接入。
