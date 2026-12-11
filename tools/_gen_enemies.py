# -*- coding: utf-8 -*-
"""一次性生成「敌人拆分为独立模块」所需的文件（生成后请删除本脚本）。"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MOD = ROOT / "module"
SAFE = MOD / "gosh_safehouse"

def w(p: Path, text: str):
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(text, encoding="utf-8", newline="\n")

def j(p: Path, obj):
    w(p, json.dumps(obj, ensure_ascii=False, indent=2) + "\n")

PACK = {"pack": {"pack_format": 15, "description": None}}

TYPES = {
    "sentry": dict(name="放哨兵", cn="放哨兵", color="yellow", health=9, follow=26, ring=36,
                   template="gosh_raider_sentry", loot="raider_sentry",
                   desc="手枪哨兵，索敌 26 格，9 血（爆头一枪死）"),
    "heavy": dict(name="重装保安", cn="重装保安", color="red", health=20, follow=28, ring=38,
                  template="gosh_raider_heavy", loot="raider_heavy",
                  desc="霰弹 + 铁甲，索敌 28 格，20 血（爆头 2~3 发）"),
    "lt": dict(name="货仓小头目", cn="货仓小头目", color="light_purple", health=30, follow=32, ring=42,
               template="gosh_raider_lt", loot="raider_lt",
               desc="AK + 铁盔，索敌 32 格，30 血"),
    "boss": dict(name="西装接头人", cn="西装接头人", color="gold", health=30, follow=24, ring=34,
                 template="gosh_raider_suit_boss", loot="raider_suit_boss",
                 desc="左轮 + 西装，索敌 24 格，30 血"),
}

# ---------------- 每种敌人一个模块 ----------------
for key, t in TYPES.items():
    mid = f"gosh_enemy_{key}"
    base = MOD / mid
    j(base / "pack.mcmeta", {"pack": {"pack_format": 15,
                                      "description": f"[GoshMap] 敌兵模块：{t['name']}"}})
    j(base / "module.json", {
        "id": mid,
        "name": f"敌兵：{t['name']}",
        "version": "0.1.0",
        "pack_format": 15,
        "namespace": mid,
        "entrypoint": f"{mid}:spawn",
        "commands": [f"{mid}:spawn"],
        "anchor": {"type": "none", "tag": ""},
        "requires": {"mods": ["tacznpcs"], "modules": []},
        "contains": [t["desc"], f"模板 {t['template']}", f"掉落表 gosh:loadout/{t['loot']}"],
    })
    w(base / "README.md", f"""# {t['name']}（`{mid}`）

{t['desc']}。

## 命令

| 命令 | 作用 |
|---|---|
| `/function {mid}:spawn` | 在你所在位置生成 **1 名** {t['name']}（给小队引擎/刷怪逻辑调用） |

## 依赖

- mod：TACZ: Npcs（`tacznpcs:npc`）
- 配装模板：`instance\\config\\tacznpc_loadouts.json` 里的 `{t['template']}`
- 掉落表：本模块自带的 `data/gosh/loot_tables/loadout/{t['loot']}.json`

## 数值（改这里前先看 `docs/07-enemy-spawn-logic.md`）

| 项 | 值 |
|---|---|
| 血量 | {t['health']} |
| 索敌 / 跟随距离 | {t['follow']} 格 |
| 潜行判定外生成环 | {t['ring']} 格（= 索敌 + 10） |

> 生成出来的 NPC 带标签 `gosh.hostile`（敌对清场用）、`gosh.squad`（小队引擎统计用）、`gosh.fresh`（本次新生成，供小队打点）。
""")
    w(base / "data" / mid / "functions" / "spawn.mcfunction",
      f"""# {mid}:spawn —— 生成 1 名{t['name']}（{t['follow']} 格索敌 / {t['health']} 血）
# 由小队引擎或场景脚本在「当前执行位置」调用；坐标由调用方用 ~ 给，不要写死。
summon tacznpcs:npc ~ ~ ~ {{template:"{t['template']}",PersistenceRequired:1b,CustomName:'{{"text":"{t['cn']}","color":"{t['color']}"}}',CustomNameVisible:1b,Tags:["gosh.hostile","gosh.squad","gosh.fresh","gosh.new"]}}
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.follow_range base set {t['follow']}
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.max_health base set {t['health']}
data merge entity @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] {{Health:{t['health']}.0f}}
tag @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] remove gosh.new
""")

# 掉落表迁移：safehouse -> 各类型模块（路径保持 gosh:loadout/*，instance 模板仍引用）
for key, t in TYPES.items():
    src = SAFE / "data/gosh/loot_tables/loadout" / f"{t['loot']}.json"
    dst = MOD / f"gosh_enemy_{key}" / "data/gosh/loot_tables/loadout" / f"{t['loot']}.json"
    if src.exists():
        w(dst, src.read_text(encoding="utf-8"))

# npc 掉落 -> 引擎模块（所有敌兵共用）
src = SAFE / "data/tacznpcs/loot_tables/entities/npc.json"
if src.exists():
    w(MOD / "gosh_enemy_core" / "data/tacznpcs/loot_tables/entities/npc.json",
      src.read_text(encoding="utf-8"))

# ---------------- 小队引擎 ----------------
core = MOD / "gosh_enemy_core"
j(core / "pack.mcmeta", {"pack": {"pack_format": 15,
                                  "description": "[GoshMap] 敌人小队引擎（生成点 / 潜行外10格 / 4人小队）"}})
j(core / "module.json", {
    "id": "gosh_enemy_core",
    "name": "敌人小队引擎",
    "version": "0.1.0",
    "pack_format": 15,
    "namespace": "gosh_enemy_core",
    "entrypoint": "gosh_enemy_core:install",
    "commands": ["gosh_enemy_core:install", "gosh_enemy_core:reset", "gosh_enemy_core:status",
                 "gosh_enemy_core:debug/place_test_spawns", "gosh_enemy_core:debug/clear"],
    "anchor": {"type": "minecraft:marker", "tag": "gosh.spawnpoint"},
    "requires": {"mods": ["tacznpcs"],
                 "modules": ["gosh_enemy_sentry", "gosh_enemy_heavy", "gosh_enemy_lt", "gosh_enemy_boss"]},
    "contains": ["生成点扫描（每 1 秒）", "玩家进入「索敌半径 + 10」环才刷怪",
                 "4 人小队编成：sentry / heavy / lt / boss / mixed", "清场与状态查询",
                 "测试用生成点与就地刷队"],
})
w(core / "data/minecraft/tags/functions/load.json", json.dumps(
    {"values": ["gosh_enemy_core:load"]}, ensure_ascii=False, indent=2) + "\n")

w(core / "data/gosh_enemy_core/functions/load.mcfunction", """# gosh_enemy_core:load —— 世界加载 / /reload 时补一次引擎调度
# schedule 是易失的（存档重开、/reload 都会清掉），所以每次 load 都重挂。
schedule clear gosh_enemy_core:engine
schedule function gosh_enemy_core:engine 1s
""")

w(core / "data/gosh_enemy_core/functions/install.mcfunction", """# gosh_enemy_core:install —— 初始化小队引擎
# 用法：/function gosh_enemy_core:install
scoreboard objectives add gosh.enemy dummy "敌人小队"
scoreboard players set gosh_enemy_engine gosh.enemy 1
function gosh_enemy_core:load
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"敌人小队引擎已启动：每 1 秒扫一次生成点","color":"green"}]
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"测试：/function gosh_enemy_core:debug/place_test_spawns → 在你周围放 5 个生成点","color":"yellow"}]
""")

# 引擎：8 个点位 × 4 种环宽
lines = ["# gosh_enemy_core:engine —— 每 1 秒执行一次（schedule 循环）",
         "#",
         "# 规则（见 docs/07-enemy-spawn-logic.md）：",
         "#   - 生成点 = marker，标签 gosh.spawnpoint / gosh.ptN / gosh.team_<队伍> / gosh.ring<半径>",
         "#   - 只有「该点位当前没有存活小队」且「有玩家进入 半径..半径+4 的环」才刷",
         "#   - 半径 = 该队伍里索敌最远者的 follow_range + 10（保证刷出来时玩家还看不见它）",
         ""]
for n in range(1, 9):
    for ring in (34, 36, 38, 42):
        lines.append(
            f'execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt{n},tag=gosh.ring{ring},limit=1] '
            f'unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt{n}] '
            f'if entity @a[distance={ring}..{ring+4}] run function gosh_enemy_core:spawn_pt{n}')
lines.append("")
lines.append("schedule function gosh_enemy_core:engine 1s replace")
w(core / "data/gosh_enemy_core/functions/engine.mcfunction", "\n".join(lines) + "\n")

TEAMS = ["sentry", "heavy", "lt", "boss", "mixed"]
for n in range(1, 9):
    body = [f"# gosh_enemy_core:spawn_pt{n} —— 生成点 {n} 刷一队（由 engine 调用，执行位置=该 marker）"]
    for team in TEAMS:
        body.append(
            f'execute if entity @e[type=minecraft:marker,tag=gosh.pt{n},tag=gosh.team_{team},limit=1,distance=..2] '
            f'run function gosh_enemy_core:squad_{team}')
    body.append("")
    body.append(f"# 给本队成员打上点位标签，用于「本点位是否还有活人」判断")
    body.append(f'tag @e[type=tacznpcs:npc,tag=gosh.fresh,distance=..10,limit=4] add gosh.squad_pt{n}')
    body.append("tag @e[type=tacznpcs:npc,tag=gosh.fresh] remove gosh.fresh")
    w(core / "data/gosh_enemy_core/functions" / f"spawn_pt{n}.mcfunction", "\n".join(body) + "\n")

SQUADS = {
    "sentry": [("gosh_enemy_sentry:spawn", -2, -3), ("gosh_enemy_sentry:spawn", 2, -3),
               ("gosh_enemy_sentry:spawn", -2, 2), ("gosh_enemy_sentry:spawn", 2, 2)],
    "heavy": [("gosh_enemy_heavy:spawn", -2, -3), ("gosh_enemy_heavy:spawn", 2, -3),
              ("gosh_enemy_heavy:spawn", -2, 2), ("gosh_enemy_heavy:spawn", 2, 2)],
    "lt": [("gosh_enemy_lt:spawn", -2, -3), ("gosh_enemy_lt:spawn", 2, -3),
           ("gosh_enemy_sentry:spawn", -2, 2), ("gosh_enemy_sentry:spawn", 2, 2)],
    "boss": [("gosh_enemy_boss:spawn", 0, -3), ("gosh_enemy_sentry:spawn", -2, 2),
             ("gosh_enemy_sentry:spawn", 0, 3), ("gosh_enemy_sentry:spawn", 2, 2)],
    "mixed": [("gosh_enemy_sentry:spawn", -2, -3), ("gosh_enemy_sentry:spawn", 2, -3),
              ("gosh_enemy_heavy:spawn", -2, 2), ("gosh_enemy_lt:spawn", 2, 2)],
}
SQUAD_CN = {"sentry": "4 名放哨兵", "heavy": "4 名重装保安", "lt": "2 小头目 + 2 放哨兵",
            "boss": "1 西装接头人 + 3 放哨兵", "mixed": "2 放哨兵 + 1 重装 + 1 小头目"}
RING_OF = {"sentry": 36, "heavy": 38, "lt": 42, "boss": 34, "mixed": 42}
for team, members in SQUADS.items():
    body = [f"# gosh_enemy_core:squad_{team} —— {SQUAD_CN[team]}（4 人一队，执行位置 = 队伍中心）",
            f"# 潜行生成环 = {RING_OF[team]} 格（队内最远索敌 + 10）"]
    for fn, dx, dz in members:
        body.append(f"execute positioned ~{dx} ~ ~{dz} run function {fn}")
    body.append("")
    body.append("# 队内所有人打上小队标签（清场/重置/统计用）")
    body.append("tag @e[type=tacznpcs:npc,tag=gosh.fresh,distance=..10,limit=4] add gosh.squad")
    body.append("")
    w(core / "data/gosh_enemy_core/functions" / f"squad_{team}.mcfunction", "\n".join(body) + "\n")

w(core / "data/gosh_enemy_core/functions/reset.mcfunction", """# gosh_enemy_core:reset —— 清掉所有小队（测试 / 重开用），生成点保留
kill @e[type=tacznpcs:npc,tag=gosh.squad]
tag @e[type=tacznpcs:npc,tag=gosh.fresh] remove gosh.fresh
tellraw @s [{"text":"[gosh] 小队已清空（生成点保留）","color":"yellow"}]
""")

w(core / "data/gosh_enemy_core/functions/status.mcfunction", """# gosh_enemy_core:status —— 看一眼引擎状态
tellraw @s [{"text":"[gosh] 生成点：","color":"gray"},{"selector":"@e[type=minecraft:marker,tag=gosh.spawnpoint]","color":"white"}]
tellraw @s [{"text":"[gosh] 存活敌人：","color":"gray"},{"selector":"@e[type=tacznpcs:npc,tag=gosh.squad]","color":"white"}]
tellraw @s [{"text":"[gosh] 提示：/function gosh_enemy_core:debug/place_test_spawns 放 5 个测试生成点","color":"gray"}]
""")

w(core / "data/gosh_enemy_core/functions/debug/place_test_spawns.mcfunction", """# gosh_enemy_core:debug/place_test_spawns —— 在玩家四周放 5 个测试生成点
# 距离就取「环宽下限」，所以放完立刻会刷（方便看效果）；正式布点请用地形坐标。
execute at @s run summon minecraft:marker ~36 ~ ~-2 {Tags:["gosh.spawnpoint","gosh.pt1","gosh.team_sentry","gosh.ring36"]}
execute at @s run summon minecraft:marker ~-36 ~ ~2 {Tags:["gosh.spawnpoint","gosh.pt2","gosh.team_heavy","gosh.ring38"]}
execute at @s run summon minecraft:marker ~42 ~1 ~-2 {Tags:["gosh.spawnpoint","gosh.pt3","gosh.team_lt","gosh.ring42"]}
execute at @s run summon minecraft:marker ~-34 ~ ~2 {Tags:["gosh.spawnpoint","gosh.pt4","gosh.team_boss","gosh.ring34"]}
execute at @s run summon minecraft:marker ~ ~ ~42 {Tags:["gosh.spawnpoint","gosh.pt5","gosh.team_mixed","gosh.ring42"]}
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"5 个测试生成点已放置（1 秒内各刷一队 4 人）","color":"green"}]
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"清场：/function gosh_enemy_core:debug/clear；看状态：/function gosh_enemy_core:status","color":"yellow"}]
""")

w(core / "data/gosh_enemy_core/functions/debug/clear.mcfunction", """# gosh_enemy_core:debug/clear —— 清掉所有小队与所有生成点（回到干净状态）
kill @e[type=tacznpcs:npc,tag=gosh.squad]
kill @e[type=tacznpcs:npc,tag=gosh.hostile]
kill @e[type=minecraft:marker,tag=gosh.spawnpoint]
tag @e[type=tacznpcs:npc,tag=gosh.fresh] remove gosh.fresh
tellraw @s [{"text":"[gosh] 小队与生成点已全部清空","color":"yellow"}]
""")

for team in TEAMS:
    w(core / "data/gosh_enemy_core/functions/debug" / f"here_{team}.mcfunction",
      f"""# gosh_enemy_core:debug/here_{team} —— 在玩家所在位置直接刷一队（{SQUAD_CN[team]}）
execute at @s run function gosh_enemy_core:squad_{team}
tag @e[type=tacznpcs:npc,tag=gosh.fresh] remove gosh.fresh
tellraw @s [{{"text":"[gosh] 已刷一队：{SQUAD_CN[team]}","color":"green"}}]
""")

w(core / "README.md", """# 敌人小队引擎（`gosh_enemy_core`）

把关卡敌兵从安全屋里拆出来，按「生成点 + 4 人小队」的规则刷怪。四种敌兵各自是独立模块：

| 模块 | 内容 |
|---|---|
| `gosh_enemy_sentry` | 放哨兵（手枪，26 格索敌，9 血） |
| `gosh_enemy_heavy` | 重装保安（霰弹 + 铁甲，28 格，20 血） |
| `gosh_enemy_lt` | 货仓小头目（AK + 铁盔，32 格，30 血） |
| `gosh_enemy_boss` | 西装接头人（左轮，24 格，30 血） |

## 命令

| 命令 | 作用 |
|---|---|
| `/function gosh_enemy_core:install` | 启动引擎（计分板 + 1 秒扫描循环） |
| `/function gosh_enemy_core:reset` | 清光所有小队，保留生成点 |
| `/function gosh_enemy_core:status` | 看生成点数量与存活敌人 |
| `/function gosh_enemy_core:debug/place_test_spawns` | 在玩家四周放 5 个测试生成点（立刻刷） |
| `/function gosh_enemy_core:debug/here_sentry` 等 | 就地刷一队：`here_sentry/heavy/lt/boss/mixed` |
| `/function gosh_enemy_core:debug/clear` | 清光小队 + 生成点 |

## 规则速查（详见 `docs/07-enemy-spawn-logic.md`）

- **生成点** = `minecraft:marker`，标签：`gosh.spawnpoint` + `gosh.pt1..pt8` + `gosh.team_<队伍>` + `gosh.ring<半径>`。
- **队伍**：`team_sentry` / `team_heavy` / `team_lt` / `team_boss` / `team_mixed`，每队 4 人。
- **潜行生成环**：玩家进入 `半径..半径+4` 才刷，半径 = 队内最远索敌 + 10（34/36/38/42）。刷出来时玩家还在索敌距离外，所以可以继续潜行接近。
- **同点位同一时间只有一队**：队内 4 人全死光（`gosh.squad_ptN` 标签消失）才会再次触发。
- 点位上限 8（`pt1..pt8`）；要加点位就在 `engine.mcfunction` 里加 4 行（每种环宽一行），另加一个 `spawn_ptN.mcfunction`。

## 依赖

- `instance\\config\\tacznpc_loadouts.json` 里的 4 个模板（`gosh_raider_sentry/heavy/lt/suit_boss`）
- 4 个敌兵模块（本模块的 `squad_*` 调它们）
- KubeJS `npc_balance.js`（NPC 打玩家 ×0.4）
""")

# ---------------- 清掉安全屋里的敌兵内容 ----------------
for f in ["data/gosh/functions/chapter1/spawn_raider_sentry.mcfunction",
          "data/gosh/functions/chapter1/spawn_raider_heavy.mcfunction",
          "data/gosh/functions/chapter1/spawn_raider_lt.mcfunction",
          "data/gosh/functions/chapter1/spawn_raider_suit_boss.mcfunction",
          "data/gosh/functions/module/garrison.mcfunction",
          "data/gosh/functions/debug/spawn_test_range.mcfunction"]:
    p = SAFE / f
    if p.exists():
        p.unlink()
for d in ["data/gosh/loot_tables", "data/tacznpcs"]:
    p = SAFE / d
    if p.exists():
        for sub in sorted(p.rglob("*"), reverse=True):
            if sub.is_file():
                sub.unlink()
            elif sub.is_dir():
                sub.rmdir()
        p.rmdir()

print("ok: modules generated")
