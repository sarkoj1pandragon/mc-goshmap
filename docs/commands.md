# 测试与调试命令手册（每轮迭代都翻这一页）

> 世界：`新的世界`（超平坦，地表 y=0）　实例：`E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29`
> 数据包：`E:\自制地图\mc-goshmap\datapacks\gosh_chapter1` → 软链到 `saves\新的世界\datapacks\gosh_chapter1`
> 改完数据包要 `/reload`；只在客户端看到的改动（资源包/模型）要重启游戏。

---

## 0. 每轮开工前（30 秒）

```mcfunction
/gamemode creative          # 先拿创造，方便搭建
/time set day
/weather clear
/reload                     # 改了 .mcfunction / .json 之后必做
```

**改完配置（config/*.json）**：不用重启，`/tacznpcs_reload` 生效；
**改了 Mod 添加的方块/物品注册** 或**换了 jar**：必须重启游戏。

---

## 1. 出生 / 传送

| 目的 | 命令 |
| :--- | :--- |
| 回安全屋（基地，stage 0） | `/function gosh:debug/goto_0` |
| 关卡 1 加油站（stage 10） | `/function gosh:debug/goto_10` |
| 关卡推进到指定节点（stage 20/30/40/50） | `/function gosh:debug/goto_20` … `/goto_50` |
| 纯坐标传送（不带舞台逻辑） | `/tp @s 0 1 -9 0 0`（门外）<br>`/tp @s 0 1 0 0 0`（屋内）<br>`/tp @s 0 0 -400 0 0`（训练场）<br>`/tp @s 400 30 0 -90 60`（观察位） |

---

## 2. 数据包命令（`gosh:` 命名空间，全部来自仓库 `datapacks/gosh_chapter1`）

### 调试类（随时可跑）
| 命令 | 作用 |
| :--- | :--- |
| `/function gosh:debug/spawn_test_range` | 面前生成 4 个兵种（放哨兵/西装头目/重装/小头目）。**站平地、面向空地**；已锁定俯仰角，不会埋进地板 |
| `/function gosh:debug/give_test` | 发 AK47（全自动）+ M700（栓动），验证枪械资源 |
| `/function gosh:debug/build_safehouse` | 重建安全屋内部并把你放到门外 |
| `/function gosh:debug/repair_table` | 原位修复安全屋的枪械工作台（床式双块结构，单块会消失）；修完右键**靠南那一格**(z=3) |
| `/kill @e[tag=gosh.hostile]` | 清掉所有敌人 NPC |
| `/kill @e[type=tacznpcs:npc]` | 清掉全部 NPC（含平民，慎用） |
| `/kill @e[type=item]` | 清掉地上的掉落物（测掉落前先清场） |

### 章节 1 内容（会真实改变世界/存档，慎用）
| 命令 | 作用 |
| :--- | :--- |
| `/function gosh:chapter1/safehouse_kit` | 安全屋（外壳+内部+3 个枪柜+挂板+工作台+补给箱）。**会先清场再重建**，站远点执行 |
| `/function gosh:chapter1/give_kit` | **1.3 验收用**：一次发齐 5 把枪（M700+倍镜 / M9A4+消音 / MP5A5+消音 / M870 / AK47+倍镜）+ 4 类备弹 + 4 个备用配件 |
| `/function gosh:chapter1/spawn_raider_sentry` | 生成 1 个放哨兵（手枪，26 格索敌，**9 血**：普通兵爆头一枪死） |
| `/function gosh:chapter1/spawn_raider_heavy` | 重装保安（霰弹枪，28 格，**20 血**：爆头 2~3 发） |
| `/function gosh:chapter1/spawn_raider_lt` | 小头目（AK，32 格，30 血） |
| `/function gosh:chapter1/spawn_raider_suit_boss` | 西装头目（左轮，24 格，30 血） |

> 这些函数内部用 `~ ~ ~` 相对坐标，**在哪儿执行就在哪儿生成**。

### 改完脚本后怎么生效（重要）
| 改动内容 | 生效方式 |
| :--- | :--- |
| 数据包里的 `.mcfunction` / `.json` | `/reload`（或 `/datapack enable`） |
| `kubejs/startup_scripts/*.js` | **必须完全退出游戏再启动**（`/reload` 不重跑 startup） |
| `kubejs/server_scripts/*.js` | `/reload` |
| `config/*.toml`、`tacznpc_*.json` | 退出游戏重开 |

排错看 `logs/latest.log`，搜这几句：
- `Failed to load function` → mcfunction 有语法错（B-010 / B-014）
- `Whilst parsing command on line N:` → 第 N 行写错，通常后面就是真原因
- `[gosh]` → KubeJS 脚本的自检输出（`npc_balance.js registered` 才算挂上）

> **容器发弹有单格上限**：`item replace ... with tacz:ammo{AmmoId:"..."} <数量>` 的数量不能超过
> 该弹药 `stack_size`（30_06=36 / 9mm=60 / 12g=36 / 762x39=60），超了不是少给几发，
> 而是整条命令解析失败、**整个函数不加载**（B-014）。`/give` 不受此限（会自动拆栈）。
>
> **展示柜/挂板默认是锁的**：潜行 + 空手右键切换锁定；解锁后空手右键取下枪。


---

## 3. 枪械 / 子弹（TaCZ）

### 发枪
```mcfunction
/function gosh:chapter1/give_kit                    # 推荐：5 把枪 + 配件 + 备弹（1.3 验收用）
/function gosh:debug/give_test                      # AK47 + M700
/give @s tacz:modern_kinetic_gun{GunId:"tacz:ak47",GunCurrentAmmoCount:30,GunFireMode:"AUTO",HasBulletInBarrel:1b}
/give @s tacz:modern_kinetic_gun{GunId:"tacz:glock_17",GunCurrentAmmoCount:17,GunFireMode:"SEMI",HasBulletInBarrel:1b}
/give @s tacz:modern_kinetic_gun{GunId:"tacz:m870",GunCurrentAmmoCount:5,GunFireMode:"SEMI",HasBulletInBarrel:1b}
/give @s tacz:knife
```

### 带配件的枪（NBT 结构，反编译确认）
```mcfunction
/give @s tacz:modern_kinetic_gun{GunId:"tacz:m700",GunCurrentAmmoCount:5,GunFireMode:"SEMI",HasBulletInBarrel:1b,AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_mk5hd"}}}
```
- 配件槽键名 = `Attachment` + 类型大写：`SCOPE` / `MUZZLE` / `GRIP` / `EXTENDED_MAG` / `STOCK` / `LASER`。
- 能装什么由枪数据 `allow_attachment_types` 决定（例：M700 = `extended_mag,scope,muzzle`；M9A4 = `muzzle,scope,extended_mag,laser`）。

### 改开火模式（单发/连发/三连）
```mcfunction
/data modify entity @s SelectedItem.tag set value {GunFireMode:"AUTO"}
# 改完把枪丢出再捡起，客户端才刷新
```
游戏内 **G 键**切换开火模式（`key.tacz.fire_select` → `key.keyboard.g`）。

### 给子弹（必须带命名空间，踩过的坑）
```mcfunction
/give @s tacz:ammo{AmmoId:"tacz:762x39"} 60      # AK47
/give @s tacz:ammo{AmmoId:"tacz:9mm"} 60         # M9A4 / MP5A5
/give @s tacz:ammo{AmmoId:"tacz:30_06"} 30       # M700（不是 308！见 bugs.md B-010）
/give @s tacz:ammo{AmmoId:"tacz:12g"} 24         # M870
```
> ❌ 错：`AmmoId:"762x39"` → 地上显示紫黑方块（找不到贴图）或 GUI 空图标。
> ✅ 对：`AmmoId:"tacz:762x39"`（jar 里官方掉落示例就是这么写的）。

### 测试靶
```mcfunction
/setblock ~ ~ ~1 minecraft:target          # 原版靶心（会出弹孔/粒子）
/give @s tacz:target_minecart              # TaCZ 靶车（放轨道上）
```

---

## 4. NPC（TaCZ NPC）

### 配置生效
```mcfunction
/tacznpcs_reload            # 改完 config/tacznpc_*.json 后
```
> 已有 NPC 不会被重载：模板只在 summon 时读取。改配置后**杀掉重生成**。

### 生成/清理
```mcfunction
/function gosh:debug/spawn_test_range    # 4 兵种（推荐）
/kill @e[tag=gosh.hostile]               # 只清敌人
```

### 单兵种测试
```mcfunction
/summon tacznpcs:npc ~ ~ ~1 {template:"gosh_raider_sentry",PersistenceRequired:1b,CustomName:'{"text":"放哨兵","color":"yellow"}',CustomNameVisible:1b}
```

### 属性微调
- 模板名：`gosh_raider_sentry` / `gosh_raider_suit_boss` / `gosh_raider_heavy` / `gosh_raider_lt` / `gosh_civilian_villager` / `gosh_civilian_trader`
- 属性微调：`/attribute @e[type=tacznpcs:npc,limit=1,sort=nearest] minecraft:generic.max_health base set 9`
  - 只改 `max_health` 不改 `Health` 的话，当前血量还停在旧上限，得补一条 `data merge entity <目标> {Health:9.0f}`。

### 1.4 伤害降维（NPC 打玩家 ×0.4）
脚本：`kubejs/startup_scripts/npc_balance.js`（常量 `GOSH_NPC_BULLET_DAMAGE_SCALE = 0.4`）。
- **改了必须重启游戏**（KubeJS startup 脚本不热重载），重启后日志里应出现 `[gosh] npc_balance.js loaded`。
- 若日志是 `ForgeEvents 不可用`，说明脚本没绑上，伤害会恢复 TaCZ 原值 → 回来改脚本，别改血量硬凑。

### 看 NPC 当前数据
```mcfunction
/data get entity @e[type=tacznpcs:npc,limit=1,sort=nearest]
```

---

## 5. 联机测试（4 人）

1. 主机进游戏后 `Esc → 对局域网开放`（作弊开、模式自选）。
2. 其他人 `多人游戏 → 直接连接`，输 `192.168.x.x:端口`。
3. 上线后 `/gamemode survival`，在安全屋集合。
4. 重点观察：4 人能否同时看到同一批 NPC、子弹命中/击杀是否同步、警报是否对每个人触发、掉落物归属。

---

## 6. 掉落/经济测试（1.4 当前设定）

```mcfunction
/kill @e[type=item]                # 清场
/function gosh:debug/spawn_test_range
# 打死它们，看掉落
```
当前设定（调低后）：**枪 0.5%、重装/小头目 0.4%、护甲 0.2%**；子弹 **2~5 发**（按兵种 1~5）、火药 0~2。

---

## 7. 常见问题速查

| 现象 | 先查 |
| :--- | :--- |
| 命令报"未知函数/未知物品" | 数据包是否在 `saves/新的世界/datapacks/gosh_chapter1`；`/reload` 了吗 |
| 枪不能连发 | G 键切模式；或看 NBT `GunFireMode` |
| 子弹掉落是紫黑方块/空图标 | `AmmoId` 少了 `tacz:` 命名空间 |
| NPC 名字乱码 | 旧 NPC 的 NBT 是旧模板，杀掉重生成；配置里别用 `names` |
| NPC 生成到地下 | 用 `spawn_test_range`（内部 `rotated ~ 0`），别手动低头 summon |
| 改了 config 没反应 | 实例 `config\` 与仓库是硬链接：`fsutil hardlink list 文件` 看 links 是否 =2 |
| NPC 一枪把玩家打死 / 改 `npc_balance.js` 没生效 | startup 脚本改了要**重启游戏**；日志搜 `[gosh] npc_balance.js` 看是 loaded 还是 ForgeEvents 不可用 |
| 展示柜里没有枪 / 柜子朝向反了 | `tacz:gun_display_case[facing=...]` 的 facing 是「正面朝向」；贴东墙要 `facing=west`。柜内是 BE 的 `Items` 列表，`data merge block <x y z> {Items:[...]}` 可改 |
| 掉落概率感觉不对 | 概率本来就是"多次平均"，一次没掉正常；要快速验证就刷 100 个打 |
## 8. 验收前须知（2026-12-11 复查实例 `config/` 得出）

- **创造模式也会扣子弹**：`config/tacz-common.toml` 里 `CreativePlayerConsumeAmmo = true`。
  验收 1.3 时如果一直开枪，弹药会真的减少；嫌麻烦可以先跑 `/function gosh:chapter1/give_kit` 补弹，
  或者把这项改 `false`（改完要重启游戏）。
- **单人正常死亡，联机/LAN 会进入流血倒地**：`config/playerrevive.json` 里
  `bleedInSingleplayer = false`，但双人 LAN 测试时被打倒会进入 `bleedTime: 1200`（20 秒）的倒地状态，
  需要队友救。双人验收前先知道这一点，别以为卡死了。
- **玩家之间会误伤**：`tacz-common.toml` 的 `IgnoreTeamFriendlyFire = false`，双人同屋开枪可能打到队友；
  需要关掉的话把这项改 `true`。
## 9. 枪械工作台「做不出东西」怎么查（2026-12-11 反编译确认）

工作台（`tacz:gun_smith_table`）的制造逻辑在 `GunSmithTableMenu.doCraft`，三个关键事实：

1. **材料从背包直接扣**，不需要往界面里放东西；**材料不够时点了完全没反应**（代码里是 `return`，不报错、不提示）——
   这是最容易误判成"工作台坏了"的情况。
2. **创造模式跳过扣材料**（`if (!player.isCreative())`），所以创造模式下随便点都能造出来。
3. **成品掉在脚下地上**（`ItemEntity`），不是直接进背包——造完低头捡。

排查顺序：

| 现象 | 先查什么 | 命令 |
| :--- | :--- | :--- |
| 点了配方没反应 | 是不是生存模式且材料不够 | `/gamemode creative` 再点一次；或 `/function gosh:debug/give_materials` |
| 界面里根本没有配方列表 | 工作台方块 id 丢了 | 站在工作台前 `/data get block <x> <y> <z> BlockId`，应为 `"tacz:gun_smith_table"` |
| 有配方但按钮灰 | 该配方的结果物品不存在 | 看 `logs/latest.log` 搜 `recipe`；重跑 `/reload` |
| 造出来了但找不到 | 成品掉在脚下 | 低头看/`/kill @e[type=item]` 前的掉落物 |

材料参考（实读 `data/tacz/recipes/gun/*.json`）：M700 = 45 铁 + 4 金 + 1 钻；AK47 = 38 铁 + 6 青金石 + 10 原木；MP5A5 = 36 铁 + 4 青金石；M870 = 25 铁 + 12 原木；M9A4 = 16 铁。
## 10. 1.5 警报 / 1.6 团灭重置 / 安全屋自动生成（2026-12-11）

### 10.1 警报（1.5）

| 命令 | 作用 |
| :--- | :--- |
| `/function gosh:chapter1/alarm_on` | 按下图手动拉警报（幂等，已响则无效果） |
| `/function gosh:chapter1/alarm_reset` | 手动复位警报（灯恢复、`alarm=0`） |
| `/scoreboard players get gosh_alarm gosh.alarm` | 查当前警报等级（0/1） |
| `/scoreboard players get <玩家> gosh.fired` | 查该玩家本 tick 是否开过枪（调试用） |

- 自动触发条件：主手枪 `GunCurrentAmmoCount` 变小（开过枪）+ `AttachmentMUZZLE` 不是消音器白名单 + 48 格内有 `tag=gosh.hostile` 的 NPC + `alarm==0`。
- 消音器白名单共 9 款，换了枪包版本要同步改 `alarm_tick.mcfunction` 里的 `if data entity` 行。
- 触发后 20 秒自动复位；`schedule` 同名会覆盖，连开 30 枪也只会刷 3 个增援。

### 10.2 团灭重置（1.6）

| 命令 | 作用 |
| :--- | :--- |
| `/function gosh:system/reset_checkpoint` | 全队回检查点、清怪、清掉落、警报复位、按 stage 重刷敌军 |
| `/data get storage gosh:state` | 看当前 `stage`（0 = 安全屋） |

- 防重入：`gosh_state` 的 `resetting` 分为 1 时再调用只提示；2 秒后 `reset_done` 解锁。
- **已知缺口**：PlayerRevive 2.0.31 没有命令、也没有对外「强制拉起」接口，`force revive` 这一步做不到；
  倒地玩家只能等队友拉起或自行放弃。要补的话得写一个小 KubeJS/Forge 插件直接操作 `IBleeding`。

### 10.3 安全屋生成脚本（随玩家手改自动同步）

安全屋现在**不再手写**，而是从存档快照生成：

```powershell
# 在仓库根目录跑（游戏可以开着，改完 /reload 生效）
C:\Users\xuaid\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\python\python.exe tools\snapshot_safehouse.py
# 只看统计不写文件：
... tools\snapshot_safehouse.py --dry-run
```

- 脚本读 `saves/新的世界/region/*.mca`，解 `sections.block_states`（palette + packed long）与 `block_entities`，
  默认范围 `x -8..8, y 0..8, z -8..7`（覆盖屋子外一圈，`--box` 可改）。
- 生成物 = `datapacks/gosh_chapter1/data/gosh/functions/chapter1/safehouse_kit.mcfunction`：
  53 个 `fill`/`setblock` + 14 条 `data merge block`（箱子里的枪、展示柜、告示牌、工作台 `BlockId` 全部保留）。
- **手改安全屋后重新跑一次**，`/reload` + `/function gosh:debug/build_safehouse` 就能把你改的形态复现出来。
- 注意：脚本会把「快照范围外 2 格」也清成空气（`fill ... air`），别在屋子正上方/正下方堆重要东西。

### 10.4 阶段1交付校验（交付前/改完跑一次）

```powershell
C:\Users\xuaid\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\python\python.exe tools\phase1_audit.py
```

- 19 项检查：pack_format、load/tick 标签 → 函数存在、28 个 mcfunction 的括号与函数引用、
  枪/配件/弹药/方块 id 是否在枪包里、4 张配装战利品表的 id、7 个 NPC 模板 → 战利品表、
  模板里的势力名 → `tacznpc_factions.json`、KubeJS 语法（`node --check`）、实例 mods 数量、
  `config/` 与实例是否逐字节一致。
- 退出码 0 = 可交付；1 = 有 FAIL，输出里会写清哪个文件哪一条。

### 10.5 把数据包挂到某个存档（新建世界后必做）

```powershell
# 目录链接（开发机推荐，改仓库即改世界）
powershell -ExecutionPolicy Bypass -File tools\attach_datapack.ps1 -World "新的世界"
# 复制一份（给同伴打包用）
powershell -ExecutionPolicy Bypass -File tools\attach_datapack.ps1 -World "同伴的世界" -Copy
```

- 脚本会确认 `saves/<世界>/level.dat` 存在，再建 `datapacks\gosh_chapter1`；已存在且是链接时直接跳过。
- 进游戏后 `/reload`，聊天栏出现 `[gosh] 第一章数据包已加载` 才算挂上。

---

## 11. 发布打包（发给别人玩）

`powershell
# 1) 先退出游戏（session.lock 会被占用；脚本已容错，但建议退出）
# 2) 确认开发世界里已经执行过一次 build_safehouse，并且房子/枪柜/箱子都在
# 3) 打包
python tools\release_datapack.py …   # 一般不用单独跑，build_release 会调用
python tools\build_release.py --world "新的世界" --version 1.0.0
# 4) 自检
python tools\check_release.py 1.0.0
`

产出在 `dist/`：

| 文件 | 给谁 | 内容 |
|---|---|---|
| `GoshMap-1.0.0.mrpack` | PCL2 / Modrinth App / Prism | `modrinth.index.json`（14 个 mod 的下载链接 + sha1/sha512/size，**不含 jar**）+ `overrides/`（世界/config/kubejs/tacz/resourcepacks） |
| `GoshMap-1.0.0.zip` | 手动装 / 老启动器 | 整份实例目录 + `mods.json` + `fetch-mods.ps1` + `安装说明.txt` |

- 发布版数据包会自动去掉 `data/gosh/functions/debug/` 和 `chapter1/give_kit.mcfunction`，玩家开作弊也拿不到跳关/发枪命令。
- `init.mcfunction` 不再写死出生点；出生点由 `gosh:module/place` 按锚点设置（见下节）。

## 模块化：安全屋 + 敌人当拼图用

| 命令 | 作用 |
|---|---|
| `/function gosh:module/place` | 站在哪里就拼在哪里：打锚点（marker, tag=`gosh.anchor`）→ 造房 → 设出生点 → 把你放到北门外 |
| `/function gosh:module/install` | `place` + `garrison` + `give_kit` + 打印验收步骤（新世界最快上手） |
| `/function gosh:module/garrison` | 只在锚点周围放 3 名守卫（2 放哨兵 + 1 重装） |
| `/function gosh:module/status` | 查有没有锚点、守卫数 |
| `/function gosh:module/remove` | 停用模块：清锚点/守卫/掉落物，方块保留 |
| `/function gosh:debug/build_safehouse` | 旧别名，等于 `module/place` |

装进任意世界：

```powershell
.\tools\install_module.ps1 -World "新的世界"        # 复制；-Link 用 junction
```

进游戏后 `/reload` →（未启用时）`/datapack enable "file/gosh_chapter1"` → `/function gosh:module/install`。
细节见 `docs/module/README.md`。

坐标约定：`safehouse_kit.mcfunction` 里所有坐标都是 `~`，相对锚点；锚点 = 地板层。
`safehouse_kit` 由快照工具生成后，用 `python tools/make_module.py --fix` 转成相对坐标。
`tools/phase1_audit.py` 会拦截任何写死绝对坐标的函数（`debug/goto_10..50` 除外，它们是整张地图的关卡跳点）。
- mod 版本在打包时按 Modrinth API 实时解析（当前 14 个，见 `modrinth.index.json`）；要锁版本就改 `dist/GoshMap-1.0.0/modrinth.index.json` 后重新压缩。