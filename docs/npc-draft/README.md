# TACZ: Npcs 阵营与兵种配置草案（GoshMap）

> 适用版本：Minecraft 1.20.1 + Forge 47.4.29 + `tacznpcs-2.1.0-1.20.1.jar`
> 本文所有结论分为 **【确认】**（从 jar 字节码/默认配置文件直接读出）与 **【推测】**（推断，需游戏内验证）两类。凡标【推测】的字段，落地前必须进游戏验证一次。

---

## 1. 文件放在哪里、叫什么名字【确认】

Mod 不会从 jar 里读玩家配置，而是**首次启动时**把内置默认值写到服务端根目录下的 `config/`：

```
<实例目录>/config/tacznpc_factions.json
<实例目录>/config/tacznpc_loadouts.json
<实例目录>/config/tacznpc_structures.json
```

- 本机实际路径：`E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29\config\`
- 文件名注意：是 `tacznpc_`（**没有 s**），不是 GDD 里写的 `tacznpcs_factions.json`。写成 `tacznpcs_*` 不会生效，Mod 会当作"文件不存在"重新生成默认文件。
- 只覆盖 `tacznpc_factions.json` 与 `tacznpc_loadouts.json` 两个；`tacznpc_structures.json` 本草案不动。
- 修改后无需重启游戏：游戏内执行 **`/tacznpcs_reload`**（无参数）即可重载三个文件。首次进世界/重载失败会抛异常（配置 JSON 语法错误会导致加载中断），改前先备份。
- 部署方式：把本目录 `factions.json` → 实例 `config/tacznpc_factions.json`，`loadouts.json` → 实例 `config/tacznpc_loadouts.json`（覆盖前先备份原文件）。

### 读到的证据（jar 内条目）

`tacznpcs-2.1.0-1.20.1.jar`（84,383 字节）里**没有任何默认 factions/loadouts JSON**，只有一个类里的字符串常量。相关条目：

| 条目 | 说明 |
| --- | --- |
| `META-INF/mods.toml` | modId=`tacznpcs`，version=`2.1.0`，displayName=`TacZ: NPCs`，作者 Corrinedev |
| `mod/cdv/tnpc/data/TemplateDataManager.class` | 配置路径、默认值常量、解析逻辑都在这里 |
| `mod/cdv/tnpc/data/NPCTemplate.class` + `NPCTemplate$SkinTemplate.class` | loadout 模板字段 |
| `mod/cdv/tnpc/data/EquipmentTable.class` | equipment.table / dropChances |
| `mod/cdv/tnpc/entity/AutoGunOperator.class` | 索敌、敌对判定、开火节奏（硬编码数值） |
| `mod/cdv/tnpc/entity/goal/FireAtNearestTargetGoal.class` | 首轮延迟公式 |
| `mod/cdv/tnpc/TNPC.class` | `/tacznpcs_reload` 命令注册 |
| `assets/tacznpcs/entity/{default,illager1,illager2,villager1,villager2}.png` | 内置皮肤贴图 |
| `assets/tacznpcs/lang/en_us.json` | 仅一条 `entity.tacznpcs.npc = Gunner NPC` |
| `data/tacznpcs/loot_tables/npc/{illager,villager}.json` | 默认装备表（随机枪 + 随机护甲） |
| `data/tacznpcs/loot_tables/armor/vanilla/{iron,leather}.json` | 护甲掉落表 |
| `pack.mcmeta` | pack_format 15 |

`TemplateDataManager` 里可见的常量/字符串（即默认文件内容的来源）：
`tacznpc_loadouts.json`、`tacznpc_factions.json`、`tacznpc_structures.json`、`npc_loadouts.json reloaded`、`npc_factions.json reloaded`、
`no JsonObject present in tacznpc_factions.json!`、`non-JsonObject found in loadout config!`、`non-JsonArray found in factions config!`、`Invalid EntityType in faction %s! id: %s`。

---

## 2. `factions.json` 的 schema

```json
{
  "<阵营名>": ["<实体类型 id>", "..."]
}
```

| 字段/形态 | 状态 | 说明 |
| --- | --- | --- |
| 顶层是 JSON 对象 | 【确认】 | 否则报 `no JsonObject present in tacznpc_factions.json!` |
| 每个 value 必须是字符串数组 | 【确认】 | 否则报 `non-JsonArray found in factions config!` |
| 数组元素是实体类型 id（`minecraft:zombie` 这种） | 【确认】 | 解析失败报 `Invalid EntityType in faction <名>! id: <id>` |
| 键名可任意取，会被 loadout 的 `aligned`/`opposed` 引用 | 【确认】 | 详见第 4 节判定逻辑 |
| 数组可以为空 | 【确认】 | 空数组不报错（循环体不执行） |

**关键限制【确认】**：本 Mod 所有 NPC 的实体类型都是同一个 `tacznpcs:npc`。
所以 factions 里的类型数组**无法区分兵种**——兵种归属只能靠 loadout 模板里的 `aligned`/`opposed` 字符串。
因此本草案的 `gosh_raiders` / `gosh_civilians` 故意写成空数组：它们只作为"阵营标签"给模板引用，
**千万不要**把 `tacznpcs:npc` 写进这两个数组，否则所有 NPC 都会被算成同一阵营的盟友。

`players`（`minecraft:player`）、`villagers`、`illagers` 三个键来自 Mod 默认文件，必须保留：
原版生物与玩家的阵营归属靠它们，删掉会让"敌对玩家/村民"判定失效。

---

## 3. `loadouts.json` 的 schema

顶层：`{ "<模板id>": { ...字段... } }`，每个 key 就是一个可被 NPC 引用的模板名（`default` 也是普通 key，用于 NBT 里没写 `template` 时兜底）。

| 字段 | 类型 | 状态 | 说明 |
| --- | --- | --- | --- |
| `aligned` | string[] | 【确认】 | 盟友阵营标签；缺省空集 |
| `opposed` | string[] | 【确认】 | 敌对阵营标签；缺省空集 |
| `names` | string[] | 【确认】(字段存在) / 【推测】(语义) | 推测是随机显示名/名牌，中文是否正常显示待验证；留空则无名 |
| `equipment.table` | string（战利品表 id） | 【确认】 | 缺省为空表；写成 `tacznpcs:npc/illager` 会随机发枪+护甲 |
| `equipment.dropChances` | `{槽位: 0~1}` | 【确认】 | 槽位键：`mainhand`/`offhand`/`head`/`chest`/`legs`/`feet`（大小写不敏感）；缺省全 0.1 |
| `helmet` / `chestplate` / `leggings` / `boots` | string | 【确认】 | 直接给护甲物品 id，如 `minecraft:iron_helmet` |
| `primary` / `secondary` | string | 【确认】 | 主/副武器，支持 4 种前缀（见下） |
| `skin` | 数组或单个对象 | 【确认】 | `[{"id": "<贴图 ResourceLocation>", "slim": false}]`；缺省用 Steve |
| `skin[].id` | string | 【确认】 | 相对 `assets/<命名空间>/` 的贴图路径，如 `tacznpcs:entity/illager1.png` |
| `skin[].slim` | bool | 【确认】 | 细手臂模型；缺省 false |
| 生命值 / 伤害倍率 / 命中精度 / 反应延迟 / 索敌距离 | — | 【确认】不存在 | schema 里**没有**这些字段，见第 6 节 |

`primary`/`secondary`/护甲字符串的 4 种前缀【确认，来自 `getItemEntry` 字节码】：

| 写法 | 含义 |
| --- | --- |
| `%tacz:glock_17` | TaCZ 枪械（用 GunItemBuilder 生成，**强制半自动 SEMI**） |
| `$<loot_table_id>` | 原版战利品表（随机物品） |
| `#<tag_id>` | 物品标签，展开成随机一件 |
| `minecraft:iron_helmet` | 普通物品 id（无前缀） |

注意：`%` 会强制半自动，所以 `ak47`/`m16a1` 这类全自动枪做成 NPC 武器时只会点射，手感与射速需实测。

---

## 4. 敌对/盟友判定逻辑【确认，来自字节码】

- NPC 的索敌目标由 `NearestAttackableTargetGoal` 提供，判定谓词即"我是否 oppose 目标"。
- 目标也是 NPC：遍历自己的 `opposed`，若**目标的 `aligned` 含有该字符串** → 敌对。
  → 所以 `gosh_raiders` 要打 `gosh_civilians`，必须"劫匪 opposed 含 gosh_civilians" **且** "平民 aligned 含 gosh_civilians"，两边都要写。
- 目标不是 NPC：`opposed` 里的字符串先按 **MobCategory** 解析（`monster`/`creature`/`ambient`/`axolotls`/`underground_water_creature`/`water_creature`/`water_ambient`/`misc`），
  不是类别名才去 `factions.json` 里查该阵营的实体类型集合是否包含目标类型。
  → `opposed: ["players"]` 能对玩家生效，前提是 factions 里 `players` = `["minecraft:player"]`。
- 索敌范围 = 实体 `FOLLOW_RANGE` 属性【确认：`createAttributes` 里写死 48.0；原版 `NearestAttackableTargetGoal` 以该属性为半径，属原版机制【推测】】。
  48 格远大于 GDD 要的 24~32，必须靠 `/attribute ... follow_range base set 26~32` 压下来（见第 6 节）。

---

## 5. 本草案的阵营关系与兵种设计

### 阵营关系

| | players | gosh_civilians | gosh_raiders |
| --- | --- | --- | --- |
| **gosh_raiders** | 敌对 | 敌对 | 盟友（同 aligned） |
| **gosh_civilians** | 中立 | 盟友 | 敌对（仅自卫，且无枪） |
| 原版 villagers | 中立 | 中立 | 敌对（劫匪会抢村民） |

### 兵种（4 个战斗模板 + 2 个平民模板）

| 模板 id | 定位 | 武器 | 护甲 | 皮肤 | 理论首轮延迟* |
| --- | --- | --- | --- | --- | --- |
| `gosh_raider_sentry` | 放哨兵/帮派枪手 | `%tacz:glock_17`（手枪） | 无 | illager1 | 0.50~0.75 s |
| `gosh_raider_suit_boss` | 西装接头头目 | `%tacz:rhino357`（左轮） | 无 | Steve（暂用） | 0.50~0.75 s |
| `gosh_raider_heavy` | 重装防弹保安 | `%tacz:m870`（霰弹） | 铁头盔+铁胸甲 | illager2 | 0.60~0.85 s |
| `gosh_raider_lt` | 货仓小头目 | `%tacz:ak47`（步枪） | 铁头盔 | illager1 | 0.45~0.70 s |
| `gosh_civilian_villager` | 平民 | 无 | 无 | villager1 | — |
| `gosh_civilian_trader` | 商贩/路人 | 无 | 无 | villager2 | — |

\* 理论值 = `getStateRangedCooldown()`（手枪 3 / 步枪 2 / 霰弹 5 tick）+ 固定 5 tick + `min(距离/12, 8)` tick + 0~5 tick 随机，按 24 格交战距离折算；
**不含**发现目标与转身瞄准的时间，实际"发现→开火"会更长，以实测为准。

`gosh_raider_heavy` / `gosh_raider_lt` 的血量在 JSON 里改不了（默认 20 HP），
需要生成后执行 `/attribute` 改 `max_health`（见 6.3）。**2026-12-11 起已改由生成函数统一设置：
放哨兵 9 血、重装 20 血、小头目 30 血、西装头目 30 血**，直接跑
`/function gosh:chapter1/spawn_raider_*` 即可，不用再手工补。

---

## 6. 实测校准步骤

### 6.1 部署与验证能否加载

1. 备份 `config\tacznpc_factions.json`、`config\tacznpc_loadouts.json`。
2. 复制本目录两个 json 过去（保持文件名 `tacznpc_*`）。
3. 进游戏执行 `/tacznpcs_reload`；聊天栏应出现 `npc_loadouts.json reloaded` 与 `npc_factions.json reloaded`。
   - 若报 `no JsonObject present...` / `non-JsonObject found...`：JSON 语法或结构错了，先修 JSON。
   - 若报 `Invalid EntityType in faction ...`：factions 里写了不存在的实体 id。

### 6.2 生成兵种

```mcfunction
/summon tacznpcs:npc ~ ~ ~ {template:"gosh_raider_sentry"}
/summon tacznpcs:npc ~ ~ ~ {template:"gosh_raider_suit_boss"}
/summon tacznpcs:npc ~ ~ ~ {template:"gosh_raider_heavy"}
/summon tacznpcs:npc ~ ~ ~ {template:"gosh_raider_lt"}
/summon tacznpcs:npc ~ ~ ~ {template:"gosh_civilian_villager"}
```

`template` 是字符串 NBT【确认，`AutoGunOperator` 的 `readAdditionalSaveData` 读 `template`】；写错模板名会落回 `default`。
生成后应能看到皮肤、手上武器、护甲；若武器为空 → 检查 `%` 前缀与枪 id 是否在 TaCZ 里存在。

### 6.3 补属性（JSON 做不到的部分）

> 2026-12-11 更新：**推荐直接用章节函数**，它已经把血量和索敌一起设好（含 `Health`）：
> `/function gosh:chapter1/spawn_raider_sentry`（9 血 / 26 格）、`spawn_raider_heavy`（20 血 / 28 格）、
> `spawn_raider_lt`（30 血 / 32 格）、`spawn_raider_suit_boss`（30 血 / 24 格）。
> 下面手工命令只用于临时改单个 NPC。

```mcfunction
# 重装保安：20 血、索敌 28 格
/attribute @e[type=tacznpcs:npc,limit=1,sort=nearest] minecraft:generic.max_health base set 20
/data merge entity @e[type=tacznpcs:npc,limit=1,sort=nearest] {Health:20.0f}
/attribute @e[type=tacznpcs:npc,limit=1,sort=nearest] minecraft:generic.follow_range base set 28
# 小头目：30 血、索敌 32 格
/attribute @e[type=tacznpcs:npc,limit=1,sort=nearest] minecraft:generic.max_health base set 30
/data merge entity @e[type=tacznpcs:npc,limit=1,sort=nearest] {Health:30.0f}
/attribute @e[type=tacznpcs:npc,limit=1,sort=nearest] minecraft:generic.follow_range base set 32
# 普通兵：9 血（爆头一枪死）、索敌 26 格
/attribute @e[type=tacznpcs:npc,limit=1,sort=nearest] minecraft:generic.max_health base set 9
/data merge entity @e[type=tacznpcs:npc,limit=1,sort=nearest] {Health:9.0f}
/attribute @e[type=tacznpcs:npc,limit=1,sort=nearest] minecraft:generic.follow_range base set 26
```

注意用 `sort=nearest` 逐个点选，别一次改到所有 NPC。
`base set` 会写进实体 NBT，重载区块后保留；**重新 summon 出来的新 NPC 仍是默认值**，
所以正式做地图时要靠命令方块/结构保存"已调好属性"的那一只，或用 KubeJS 在生成事件里补属性【推测/待验证】。

### 6.4 固定靶场测"发现→死亡"时间（对应 `docs/05-action-plan.md` §1.4）

1. 造 6×6 封闭靶场，玩家站固定点、不还手、不做任何移动。
2. 每兵种测 5 次，秒表从"NPC 转身面向玩家"记到"玩家死亡"，取中位数。
3. 目标区间：普通兵 0.6~1.2 s 首轮反应；玩家"露头 1 秒不死、站桩 3 秒才危险"。
4. 偏离时的调整顺序（先易后难）：
   - 太快 → 换慢枪（霰弹/狙击类冷却更长）或把 `follow_range` 再降；
   - 太慢 → 换快枪（步枪/冲锋枪冷却更短）；
   - 太准 → 换散布大的枪（精度不可直接配，见 6.5）；
   - 太疼 → **改 `kubejs/startup_scripts/npc_balance.js` 的 `GOSH_NPC_BULLET_DAMAGE_SCALE`**（当前 0.4；改完要重启游戏）；
   - 太肉 → 降生成函数里的 `max_health` 或去掉 `chestplate`。

### 6.5 §1.4 六项指标的可达性对照

| §1.4 目标 | 能否用本 schema 直接配 | 实际手段（2026-12-11 已落地） |
| --- | --- | --- |
| 反应延迟 0.6~1.2 s | 否（无字段） | 选枪种（冷却 2~12 tick 固定表）+ 索敌距离（`follow_range` 影响 `min(距离/12,8)` 项） |
| 命中精度 0.35~0.5 | 否（无字段） | 无逐 NPC 精度参数，只能换散布不同的枪【推测：最终精度≈枪械自身 spread】 |
| 伤害倍率 0.4~0.6 | 否（JSON 无字段） | **已用 KubeJS 事件实现**：`npc_balance.js` 把「NPC 子弹打玩家」×0.4（改完重启生效） |
| 索敌 24~32 格 | 否（默认 48） | 生成函数里 `/attribute ... follow_range base set 24~32`（放哨26/重装28/小头目32/西装24） |
| 普通兵爆头一枪死 | 间接 | 9 血 + 玩家无头盔；M700 爆头 10.5、M9A4 爆头 9.45 |
| 重装 2~3 发爆头 | 间接 | 20 血 + 铁甲：M700 2 发、M9A4 3 发、MP5A5 一梭子 |

---

## 7. 风险点与待游戏内验证清单

1. **【待验证】`names` 字段语义**：只知道类型是 `string[]`，不确定是名牌还是别的用途。若出现乱码/不显示，直接删掉该字段。
2. **【待验证】无武器平民的行为**：`gosh_civilian_*` 没有 `primary`，NPC 仍带枪械 AI。可能出现空手"比划"、原地卡住或每帧尝试开火。若异常，给平民配一把 `%tacz:glock_17` 但把 `opposed` 清空，或改用原版村民实体。
3. **【待验证】西装头目皮肤**：暂用 `minecraft:textures/entity/player/wide/steve.png`（原版贴图，肯定存在）。想要真西装需自制 64×64 皮肤放资源包 `assets/<ns>/textures/entity/xxx.png`，再改 `skin.id`。
4. **【待验证】`%` 强制半自动**：`ak47`/`m16a1` 会变点射，射速低于预期，可能显得"反应慢"。必要时换 `%tacz:type_81` 对比。
5. **【待验证】`equipment` 与显式护甲的覆盖顺序**：本草案故意不写 `equipment`（避免随机枪表覆盖 `primary`），只用显式 `helmet`/`chestplate`。若两者同时写，谁生效未验证。
6. **【待验证】皮肤缺失时的表现**：`skin.id` 指向不存在的贴图可能渲染成 Steve 或紫黑块，不一定报错。
7. **【确认但易踩】文件名没有 s**：`tacznpc_*.json`；写成 `tacznpcs_*` 会被当成不存在而重新生成默认文件，表现为"改了没效果"。
8. **【确认但易踩】JSON 要严格合法**：Gson 解析失败会抛 `RuntimeException`，可能让世界加载/重载中断。改完先用 `ConvertFrom-Json` 或 jsonlint 校验。
9. **【确认】factions 不能按兵种分类**：所有 NPC 同为 `tacznpcs:npc`；不要在 factions 里给 `tacznpcs:npc` 归阵营。
10. **精度是硬缺口，伤害倍率已补上**：schema 无字段，代码里 `shoot(..., 1.0F, 1.0F)` 写死；精度只能靠换枪种近似。伤害倍率已用 KubeJS（`npc_balance.js`，×0.4）实现；反应延迟仍无解，要么改 mod，要么接受当前手感。
11. **【待验证】弹药与换弹**：NPC 有独立的换弹/后撤逻辑，但"是否消耗弹药、弹药是否无限、换弹时会不会卡住"未验证。若出现"只打一枪就不动了"，优先怀疑弹药。
12. **【待验证】枪械 id 拼写**：`%tacz:xxx` 里的 id 必须与 TaCZ 枪包 `tacz:` 命名空间下的枪 id 完全一致。本草案用到的 `glock_17`/`rhino357`/`m870`/`ak47` 均来自本 Mod 自带 loot table 的 `GunId`，可信度较高；写错不会崩，但会拿到空枪或原版物品。
13. **【待验证】重载是否影响已存在实体**：`/tacznpcs_reload` 重建的是模板表；已生成 NPC 是继续用旧模板对象还是按 NBT 里的模板名重新查表，代码里未逐行确认。保守做法：改完配置重新 summon，或重进世界再看。

---

## 8. 回滚

把备份的 `tacznpc_factions.json`、`tacznpc_loadouts.json` 覆盖回去，`/tacznpcs_reload` 即可；
或直接删掉这两个文件，Mod 会在下次加载时重新生成默认内容。

---

## 9. 已落地到仓库的实现（2026-12-11 修订）

本节记录与上面"草案"不同的地方，**以本节为准**：

| 项 | 落地内容 | 位置 |
| :--- | :--- | :--- |
| 阵营表 | players/villagers/illagers + 空数组 gosh_raiders / gosh_civilians | config/tacznpc_factions.json（与实例硬链接） |
| 兵种模板 | 4 战斗兵种 + 2 平民；**已删除 
ames 字段** | config/tacznpc_loadouts.json |
| 名字 | 改用原版 CustomName + CustomNameVisible，由生成函数写 NBT（{"text":"放哨兵","color":"yellow"}），不再依赖 Mod 的 
ames 语义（原字段中文会乱码） | 各 spawn_raider_*.mcfunction |
| 装备掉落 | 各模板加 equipment.dropChances：手枪兵 mainhand 0.2、重装/小头目 mainhand 0.15、护甲 0.05。**【待验证】** Mod 是否真的按这个概率掉 | 同上 |
| 死亡掉落 | 新增实体掉落表 	acznpcs:entities/npc：必掉 6~12 发当前口径子弹（762x39/9mm/12g/308 加权），另 50% 掉 1~2 火药 | datapacks/gosh_chapter1/data/tacznpcs/loot_tables/entities/npc.json |
| 生成位置 | spawn_test_range 用 otated ~ 0 锁定俯仰角，避免低头时把 NPC 生成进地板 | debug/spawn_test_range.mcfunction |
| 生成入口 | gosh:chapter1/spawn_raider_sentry / _suit_boss / _heavy / _lt | chapter1/*.mcfunction |

调试入口：/function gosh:debug/spawn_test_range（在平地、面向空地方向执行）。
---

## 10. 2026-12-11 二次修订（按玩家实测反馈）

| 项 | 调整 |
| :--- | :--- |
| 弹药 NBT | 所有 AmmoId 加 	acz: 前缀（否则紫黑方块，见 B-006） |
| 掉落概率 | 枪 mainhand 0.5%（重装/小头目 0.4%）、护甲 0.2%，均 <1% |
| 子弹数量 | 762x39/9mm 2~5 发、12g 2~4 发、308 1~3 发；火药 0~2 |
| 掉落设计 | 枪/甲按稀有度"偶尔掉"，主要产出为子弹与火药 → 材料驱动（买/造/改装） |
| 装备等级/稀有度 | 想法已转入 docs/06-reserve-plan.md RP-1，暂不排期 |
| 命令文档 | 全部测试命令整理为 docs/commands.md |