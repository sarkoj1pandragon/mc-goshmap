# gosh_checkpoint · 战地医疗和配给 0.1

在北院车库和主仓入口，右键「治疗与补给」箱就能回满血，不会消耗急救包。

## 玩法

拿着急救包按住右键约 1.6 秒（32 游戏刻），就能回满血，再多两颗黄心，持续 15 秒。中途松手不扣包。满血、吃饱了也能用。再用一个只会补回两颗黄心并刷新时间，黄心不会越攒越多。

开章和重试时按难度发急救包。坐肌肉车抵达场景二时，会按下表补齐一次。副手里的也计入总数，超过配给的部分可以带进货仓。

| 难度 | 简单 | 普通 | 困难 |
|---|---:|---:|---:|
| 战地急救包 | 4 | 2 | 1 |

| 到了哪里 | 能拿到什么 |
|---|---|
| [204 室](../gosh_safehouse/README.md#204-室玩法)东南角的补给桌 | 补足急救包和[备弹](../gosh_loadout/README.md#玩家流程)，可以再来 |
| [车库](../../docs/第一章/scene1-points.md)和[主仓入口](../../docs/第一章/scene2-points.md)的箱子 | 先回满血，再补足急救包和备弹。不会消耗手里的包，也不会给黄心或刷新黄心时间。枪和弹匣保持原样 |
| 坐车抵达货仓 CP-30 | 按当前难度补齐一次急救包和已选配装的备弹。各弹种只补不足，保留超额子弹和其他口径。没有配装时只补急救包。由章节包在到站时回满生命，保留枪和弹匣，不消耗补给箱次数。放不下时暂停刷敌，整理背包后自动补发 |
| `/goshchapter goto` 跳关 | 补足急救包和已选配装的备弹。跳到 CP-30 时由章节包回满生命，其他普通跳关保留生命值。保留现有武器、弹匣与超额物资，没选配装就只补急救包 |
| 走进车库或主仓入口 | 自动存进度。想回血或领物资，右键对应的补给箱 |

**两个箱子各能用一次。** 只缺血也能开箱，回满血就算用过了。血和物资都满时不扣次数。要是背包装不下，这次就不会治疗或扣次数，腾出位置再点就行。

**重试检查点后**，你会满血复活，保留选好的枪和配件，弹匣装满，急救包按难度补齐。[备弹按弹种分别补差](../gosh_loadout/README.md#游戏内备弹额度默认表支持在线调试)，捡到的超额子弹和当前用不上的口径都保留。反复重试不会叠加备弹。当前检查点的箱子会关闭，即使之前没用过。再点会提示「重试后已补充物资，这箱不能再领了。」另一处的箱子不受影响。重新开始任务后，两处都能再用。

**调试跳关例外。** 成功执行 `/goshchapter goto 10` 或 `15` 可重新使用车库箱，`30` 或 `40` 可重新使用主仓入口箱。只重置对应箱的关闭和领取记录。比如跳到 30 后仍要刷卡进仓，保存 CP-40 后才能右键补给。重载不会刷新已领取次数。

重试 CP-40 时，[清洁工的状态](../gosh_chapter/README.md#清洁工与检查点)由章节包按进仓瞬间的记录恢复，和补给箱是否已领取无关。

刚开章、返回 204 室或重新开始任务时，也会按已选装备和难度重新发物资。货仓能在哪里换枪，见[货仓整备说明](../gosh_chapter/README.md#真实跳关与调试面板)。

在独立副本验收时，先领取主仓箱，再重试 CP-40，确认箱子关闭。执行 `/goshchapter goto 30` 后从任一门进入主仓，带伤领一次，第二次应显示已领取。车库箱的记录应保持原样。

### 脱战回血

**连续 6 秒没受伤，先回半颗红心，以后每秒再回半颗，最多回到生命上限的一半。** 满血十颗心时，剩两颗心就躲好，第 6 秒回到两颗半，第 11 秒回到五颗。已经超过一半的血量会保留。

只看受伤时间。自己开枪、警报还在响、敌人仍在找你，都不会打断恢复。再挨一下就从头等 6 秒。回血只加红心，黄心不计入上限，也不消耗急救包或补给箱次数。

[服务端脚本](../../kubejs/server_scripts/gosh_recovery.js)按游戏刻计时（等待 120 刻，之后每 20 刻恢复 1 点生命）。仅对单人主世界中正在进行第一章的生存或冒险玩家生效。Chapter 和 Checkpoint 都要启用。未开章、转场、等待补发配给和结算时不回血。死亡、换局、退出或重载脚本后重新计时。

## 安装

用的是仓库里的 [Gosh_main](../../saves/Gosh_main/) 副本，存档里已经有这个数据包。先按[首页](../../README.md#从仓库安装)装好游戏。缺急救包或死亡按钮时，分开检查这几处。

1. **找不到急救包**，检查游戏目录的 `kubejs/startup_scripts/` 里有没有 [gosh_medkit.js](../../kubejs/startup_scripts/gosh_medkit.js)。装好后完全退出并重启游戏。
2. **有物品但贴图不对**，检查存档根目录的 `resources.zip` 是否与 `level.dat` 同级，并核对 ZIP 中是否有 `assets/gosh/textures/item/medkit_field.png`。可按[升级说明](../../saves/README.md#更新地图资源)单独更新资源。
3. **死后没有三个按钮**，检查 `mods/` 里的[死亡菜单模组](../../compat/gosh-checkpoint/README.md#安装)。要开启死亡不掉落（`keepInventory true`），关闭立即重生（`doImmediateRespawn false`）。
4. **半血以下一直不恢复**，核对游戏目录 `kubejs/server_scripts/` 下的 [gosh_recovery.js](../../kubejs/server_scripts/gosh_recovery.js) 和两个包的启用状态。只更新这份服务端脚本后执行 `/reload` 即可。

单独测试时，把本包、[Core](../gosh_core/) 和 [Loadout 1.3](../gosh_loadout/README.md) 放进测试存档的 `datapacks/`。整备包要支持 `reserve_slot`。执行 `/function gosh_checkpoint:api/status`，看到 `active` 就是已启用。看到 `blocked` 就按 `missing` 里列出的缺项检查整备包和物品脚本。跑完整流程还要装 [Chapter](../gosh_chapter/README.md)、安全屋、Spawn、Enemy、Hub 和配套模组，见[功能包清单](../../README.md#选择数据包)。

## 独立副本验收

1. 从小屋选困难，进 204 室选枪，拿好一个包和全额备弹。出车后带伤走进车库，确认存点时不会立刻回满血。低于半血时躲 6 秒，检查第一跳和半血上限。中途再受伤应重新计时。
2. 右键箱子，确认红心回满、没有多出黄心、包还在。用掉包再点一次，应该领不到。执行 `/reload` 后也一样。
3. 死后选「重试检查点」，确认满血、物资齐全，车库箱子已经关闭。
4. 在加油站消耗急救包和一种备弹，另一种备弹留到超过额度。带伤、弹匣未满时坐车到 CP-30。确认生命回满，只补不足的弹种和急救包，弹匣和多捡的子弹保持原样。满包时先回血，腾出空位后只补物资。再消耗物资，换枪、重载或折返均不会再次触发到站配给。
5. 在独立副本带伤、用掉部分备弹后执行 `/goshchapter goto 30`。检查备弹、急救包和[阶段道具](../gosh_chapter/README.md#真实跳关与调试面板)，确认回满生命、不补枪、不换弹。带伤跳到 CP-40 时应保留原血量。背包满时腾出空间，核对仍只补差额。再重试 CP-30，应恢复完整配给。

## 接口和存储

本包版本 `0.1`，用于 Minecraft Java 1.20.1、Forge 47.4.29、数据包格式 15，限单人。急救包的黄心来自伤害吸收 I。它不补饥饿值，也没有持续回血、减伤或抗火效果。原版金苹果保持原样。

`required: ["gosh_core","gosh_loadout"]`，`optional: ["gosh_chapter","gosh_safehouse"]`。通过 `#gosh_core:register`、`resolve`、`publish`、`report` 登记，默认自动启用。管理入口为 `api/enable`、`api/disable` 和 `api/status`。以下调用以玩家执行，参数和回执使用 `storage gosh_protocol:call packet` 和 `result`。

| 入口 | 约定 |
|---|---|
| `api/restore` | Chapter 经 `#gosh_chapter:call/checkpoint/restore` 传入 `from:"gosh_chapter"`。`mode:"initial"` 发初始物资，`mode:"restore"` 恢复战斗配给和生命。同局重试的 `keep_surplus:1b` 转交 `restore_loadout`，新局省略。`mode:"warehouse"`（坐车到站）与 `mode:"jump"`（调试跳关）都调用 `resupply` 按弹种补差，并为急救包预留空间。带 `no_loadout:1b` 时与 `mode:"medkits"` 一样只补急救包。成功返回 `ok:1b` 和持有总数 `medkits`，背包不足返回 `ok:0b,reason:"no_space"` |
| [`api/reset_box`](data/gosh_checkpoint/functions/api/reset_box.mcfunction) | Chapter 通过 `#gosh_chapter:call/checkpoint/reset_box` 传入 `from:"gosh_chapter"`、`run_id` 和 `box`（`garage` 或 `warehouse`）。仅删除局号相同的指定箱领取记录，不发物资。有效请求返回 `{ok:1b}`，无同局记录时不改动。无效请求返回 `invalid_request`。 |
| `api/safehouse_medkit` | 订阅 `#gosh_safehouse:checkpoint_safehouse_medkit`，由补给桌传入 `{from:"motel_204"}`。独立补足急救包 |
| `api/claim` | 补给箱交互触发。检查主世界、距离、章节、局号、检查点及限领记录。成功返回 `{ok:1b,medkits:数量}`，触发治疗时附带 `healed:1b`。失败返回 `ok:0b` 和 `reason` |

通过 `#gosh_checkpoint:call/chapter/query_stage` 读取已提交的阶段。通过 `#gosh_checkpoint:call/loadout/` 下的 `set_difficulty`、`restore_loadout`、`resupply` 标签查询难度和结算背包。副手计入持有量，可直接补到副手的普通急救包堆。需要新增药品堆时先预留一格。重试时背包装不下，Chapter 暂停刷敌，整理背包后自动重试。只有核验通过才记账。

`gosh_checkpoint:state` 保存 `enabled` 和 `boxes{run_id,garage,warehouse}`，重载不会清空。重试关闭状态由 Chapter 按局保存。停用本包或章节包后撤去补给箱的交互与展示，重新启用保留本局记录。`gosh_checkpoint:runtime` 保存运行状态，`gosh_checkpoint:work` 与 `gosh.cp.tmp` 用于单次结算。机关恢复和任务凭据由[机关包](../gosh_interact/README.md)与章节包管理。
