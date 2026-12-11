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
| `/function gosh:chapter1/safehouse_kit` | 安全屋（外壳+内部+展示柜） |
| `/function gosh:chapter1/spawn_raider_sentry` | 生成 1 个放哨兵（手枪，26 格索敌，20 血） |
| `/function gosh:chapter1/spawn_raider_heavy` | 重装保安（霰弹枪，28 格，40 血） |
| `/function gosh:chapter1/spawn_raider_lt` | 小头目（AK，32 格，30 血） |
| `/function gosh:chapter1/spawn_raider_suit_boss` | 西装头目（左轮，24 格，30 血） |

> 这些函数内部用 `~ ~ ~` 相对坐标，**在哪儿执行就在哪儿生成**。

---

## 3. 枪械 / 子弹（TaCZ）

### 发枪
```mcfunction
/function gosh:debug/give_test                      # 推荐：AK47 + M700
/give @s tacz:modern_kinetic_gun{GunId:"tacz:ak47",GunCurrentAmmoCount:30,GunFireMode:"AUTO",HasBulletInBarrel:1b}
/give @s tacz:modern_kinetic_gun{GunId:"tacz:glock_17",GunCurrentAmmoCount:17,GunFireMode:"SEMI",HasBulletInBarrel:1b}
/give @s tacz:modern_kinetic_gun{GunId:"tacz:m870",GunCurrentAmmoCount:8,GunFireMode:"SEMI",HasBulletInBarrel:1b}
/give @s tacz:knife
```

### 改开火模式（单发/连发/三连）
```mcfunction
/data modify entity @s SelectedItem.tag set value {GunFireMode:"AUTO"}
# 改完把枪丢出再捡起，客户端才刷新
```
游戏内 **G 键**切换开火模式（`key.tacz.fire_select` → `key.keyboard.g`）。

### 给子弹（必须带命名空间，踩过的坑）
```mcfunction
/give @s tacz:ammo{AmmoId:"tacz:762x39"} 60
/give @s tacz:ammo{AmmoId:"tacz:9mm"} 60
/give @s tacz:ammo{AmmoId:"tacz:308"} 30
/give @s tacz:ammo{AmmoId:"tacz:12g"} 24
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
- 模板名：`gosh_raider_sentry` / `gosh_raider_suit_boss` / `gosh_raider_heavy` / `gosh_raider_lt` / `gosh_civilian_villager` / `gosh_civilian_trader`
- 属性微调：`/attribute @e[type=tacznpcs:npc,limit=1,sort=nearest] minecraft:generic.max_health base set 40`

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
| 掉落概率感觉不对 | 概率本来就是"多次平均"，一次没掉正常；要快速验证就刷 100 个打 |
