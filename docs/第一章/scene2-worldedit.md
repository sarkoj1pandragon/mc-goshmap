# 场景 2 · 用创世神把废旧货仓移入第一章主地图

[第一章目录](README.md) · [货仓点位表](scene2-points.md) · [加油站迁移](scene1-worldedit.md)

> **建筑迁移已完成。** 废旧货仓已移入 `Gosh_main`，无需重复粘贴。以下步骤仅供在独立副本中复现，机关和玩法另行验收。

在独立建造存档 `场景2建造` 中导出整座场景，仅在 `Gosh_main` 的独立测试副本中粘贴。以下命令采用[行动清单 · 世界与坐标规划](../05-action-plan.md#21-世界与坐标规划第-6-天先定死再动手)的原点，保留朝向，整座场景向东平移 400 格。

| 核对项 | 独立建造存档（`场景2建造`） | 主地图坐标（已迁移） |
|---|---|---|
| 场景原点，按玩家脚下所在格计算 | `(0, 0, 0)` | `(400, 0, 0)` |
| 西北角最底层 | `(-72, -4, -140)` | `(328, -4, -140)` |
| 东南角最顶层 | `(72, 26, 52)` | `(472, 26, 52)` |
| 地表方块 / 地面站立高度 | `Y=-1 / 0` | `Y=-1 / 0` |

`144×192` 是 X、Z 两轴的端点差；WorldEdit 两端都算，长方体尺寸按 **X × Y × Z 为 145 × 31 × 193，共 867,535 格**。原点偏南且位于外围中庭南段，不能用选区中心或西北角代替；建造存档内位于 `(100, 8, 0)` 的磁石建造锚点不在 `X=-72..72` 选区内，不会被带入主地图。

## 1. 导出前

1. 退出世界，备份 `Gosh_main`，另建独立测试副本。粘贴前，在测试副本中确认 `(328, -4, -140)` 至 `(472, 26, 52)` 范围内没有要保留的建筑或地下设施（与位于 `(-80, 0, 0)` 的起始小屋及 `(0, 0, 0)` 附近的 204 室互不重叠）。粘贴会覆盖整个长方体，包括空气与隐形光源方块。
2. 优先用同一套 Forge 1.20.1 实例打开两个存档。项目使用 [WorldEdit 7.2.15](../modlist.md)，两边均需加载场景用到的 **`refurbished_furniture`**、**`mcwfences`**、**`mcwroofs`** 及其前置依赖；若手工加过其他模组方块，也要保持一致。
3. 进入建造存档 `场景2建造`，确认 2A 外围院落（含西翼配电房与屏蔽掩体）、2B 双层主仓（含二楼架空天桥与监控室）、区域 3 防爆前室／装甲账本室／撤离谷及对应版本的点位牌都在。原建筑有 32 个标记，含后续 8 个编辑器点的版本共 40 个。直接复制当前成品即可。**不要为导出而盲目重建**，以免丢失手工修改。若在建造存档重新运行过 `/function gosh_scene2:build`，建议等 5 tick 后确认高处 `y=10` 红石灯已复亮再导出。

> **主存档 `Gosh_main` 不要安装 `gosh_scene2_build`，也不要执行 `/function gosh_scene2:build` 或 `/function gosh_scene2:clear`**。生成器使用独立建造存档的固定坐标 `(-72..72)`，即使人站在 `(400, 0, 0)` 也不会改变施工范围，执行会直接覆盖 `(0, 0, 0)` 附近的汽车旅馆 204 室。迁移只需 `.schem` 建筑文件。

## 2. 在建造存档导出

逐行执行。用 [WorldEdit 长方体选区](https://worldedit.enginehub.org/en/7.2.20/usage/regions/selections/)一次框入地下砂岩基座、围墙、主仓挑空屋顶、四周红沙断崖与全部隐形光源方块。

```text
//sel cuboid
//pos1 -72,-4,-140
//pos2 72,26,52
//size
```

核对尺寸为 `867,535` 格（`145 × 31 × 193`）后传送到原点。F3 的 Block 应为 `0 0 0`。保持站位执行复制，等复制成功后再保存。指令中的 `0.5` 让玩家站在方块中心。

```text
/tp @s 0.5 0 0.5
//copy
//schem save gosh_scene2_v1
```

WorldEdit 会将复制时的站位偏移保存在 `.schem` 中。Forge 默认保存为实例目录下的 `config/worldedit/schematics/gosh_scene2_v1.schem`。同实例切换存档时可直接加载；换实例时将文件复制到目标实例的对应目录。后续修改后可用 `gosh_scene2_v2` 另存，加载时同步改名。[剪贴板与文件保存说明](https://worldedit.enginehub.org/en/7.2.20/usage/clipboard/)

## 3. 在主存档副本预览，再粘贴

进入 `Gosh_main` 测试副本的主世界。先加载文件，再传送到场景原点。F3 的 Block 应为 `400 0 0`。

```text
//schem load gosh_scene2_v1
/tp @s 400.5 0 0.5
//paste -n
//size
```

`-n` 只选中即将粘贴的区域。核对选区两角与上表**主地图坐标**一列一致，特别是西界 `X=328`、东界 `X=472`、北界 `Z=-140` 与南界 `Z=52`。若范围错位，先核对复制与粘贴时的脚下坐标、是否切换过 `/toggleplace` 的放置基准，以及剪贴板是否被旋转或翻转。

确认位置和覆盖范围无误后，站在同一格执行下面这一条。若预览后移动过，先重新传送并预览。

```text
//paste -s
```

- `-s` 会保留粘贴后的选区。**不要加 `-a`**，跳过空气会把主地图原有沙漠沙层与砂岩留在 2B 主仓、防爆前室和装甲账本室内。**不要加 `-o`**，它会按建造存档原坐标 `(0, 0, 0)` 粘贴并直接损毁 204 室。参见 [WorldEdit 7.2 命令参数](https://worldedit.enginehub.org/en/7.2.20/commands/)。若本机小版本参数有差异，先用 `/we help paste` 核对。
- 等待操作完成再检查。若贴错且上一步仍是本次粘贴，可立即执行 `//undo`。若历史丢失、操作中断或撤销不完整，回到备份，避免反复叠贴。

## 4. 在测试副本中验收

先抽查下列羊毛点位、常亮红石灯与隐形光源方块。每条命令仅在目标方块状态匹配时显示对应的 `OK` 提示；若某项没有提示，先确认对应区块已加载，再检查位置与状态。

```mcfunction
/execute if block 382 -1 36 minecraft:green_wool run say spawn OK
/execute if block 365 -1 -2 minecraft:yellow_wool run say breaker OK
/execute if block 382 -1 -24 minecraft:green_wool run say 2B checkpoint OK
/execute if block 400 -1 -87 minecraft:yellow_wool run say C4 door OK
/execute if block 400 -1 -101 minecraft:yellow_wool run say ledger OK
/execute if block 401 -1 -124 minecraft:blue_wool run say pickup OK
/execute if block 400 6 -26 minecraft:redstone_lamp[lit=true] run say 1F lamp OK
/execute if block 384 10 -28 minecraft:redstone_lamp[lit=true] run say 2F lamp OK
/execute if block 404 3 -22 minecraft:light[level=15] run say 1F light OK
/execute if block 400 13 -47 minecraft:light[level=15] run say attic light OK
```

> **粘贴后照明复检说明**：场景 2 的室内主照明采用 **47 组**无红石块直置的 `minecraft:redstone_lamp[lit=true]` 与 **300 个** `minecraft:light[level=15]`（确保全室内任意空气格亮度 `>= 7`，零蝙蝠刷新）。若 WorldEdit 粘贴过程中因局部邻接方块更新导致少数红石灯熄灭，按[场景 2 点位与功能接入表](scene2-points.md)中的 47 组主地图坐标（及配电箱指示灯 `365 2 -2`）重新置为 `minecraft:redstone_lamp[lit=true]` 即可，且不要再在其六邻域放置或改动方块。

- [ ] 对照[货仓点位表](scene2-points.md)检查标牌文字、羊毛颜色、高度与朝向。核对 `mcwroofs` 雨棚、`mcwfences` 带刺铁丝网与拒马、`refurbished_furniture` 家具与箱子，以及 2B 西侧 `(374, 0..5, -29)`、东侧 `(426, 0..5, -39)` 两处二楼爬梯。
- [ ] **走通 2A 潜行与强攻动线**：从南侧土路 `(382, 0, 36)` 出发，分别检查西南观测沙坡 `(360, 5, 23)`、西侧围网破口 `(354..355, 0..1, 18)`、西翼集装箱屏蔽带、配电箱交互位 `(366, 0, -2)`、西北夹道通往西侧门刷卡器 `(371, 0, -24)`，以及正面龙门框强攻线和东高架装卸月台 `(432, 1, -24)`。
- [ ] **走通 2B 与区域 3 撤离动线**：检查西过渡间补给／检查点 `(380..382, 0, -24)` → 二楼西高廊与跨仓天桥 `(400, 6, -48)` → 东监控室 `(422, 6, -54)` → 东装卸口铁双门 `(428, 0..1, -33..-32)` → 防爆前室 `(405, 0, -83)` → C4 防爆铁门 `(400, 0, -87)`；确认未破门前无法从北侧红沙断崖或外围绕进账本室 `(400, 0, -98)` 与撤离谷 `(401, 0, -124)`。保存并重进副本复查全部灯具保持常亮。
- [ ] 在测试副本中记录验收结果，保留原始备份和带标记的 `.schem`。不要在主存档重复粘贴或用测试副本覆盖主存档。

**逻辑单独接入。** 本流程复制建筑、方块实体和隐形 `light`，不带 `-e`，不会搬运普通实体。Chapter、Spawn、Checkpoint 和脚本的绝对坐标不会随建筑平移。请使用[场景 2 点位与功能接入表](scene2-points.md)的主地图列。保留 `#25` 黄羊毛和标牌，检查点包会在附近玩家进入范围后叠加木桶展示与交互。当前可在副本测试跳关、外围整备、室内刷怪和补给。

**玩法验收另行记录。** 按[清标与机关还原](scene2-points.md#清标与机关还原)核对地面、警报柱与配电箱。清理 `#28` 时将 `(400,0,-101)` 还原为 `refurbished_furniture:dark_oak_desk[facing=south,left=true,right=true]`。旧建造版东装卸口的门扇在 `Y=0..1`，[机关包](../../packs/gosh_interact/data/gosh_interact/functions/internal/warehouse/door/east.mcfunction)会抬到 `Y=1..2`，与月台齐平。该门仅供清洁工通过。按[副本验收](scene2-points.md#副本验收)验证西门和正门刷卡进仓、断电、回档与皮卡撤离。

如果在测试副本中改用其他原点 `(Ox, Oy, Oz)`，每个本地点位、红石灯、光源方块与选区两角均按 `(Ox + x, Oy + y, Oz + z)` 换算，已换算坐标切勿重复加偏移；旋转或镜像后需另行重算朝向、门体与点位坐标。
