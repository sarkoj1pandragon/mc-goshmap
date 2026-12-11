# 重装保安（`gosh_enemy_heavy`）

霰弹 + 铁甲，索敌 28 格，20 血（爆头 2~3 发）。

## 命令

| 命令 | 作用 |
|---|---|
| `/function gosh_enemy_heavy:spawn` | 在你所在位置生成 **1 名** 重装保安（给小队引擎/刷怪逻辑调用） |

## 依赖

- mod：TACZ: Npcs（`tacznpcs:npc`）
- 配装模板：`instance\config\tacznpc_loadouts.json` 里的 `gosh_raider_heavy`
- 掉落表：本模块自带的 `data/gosh/loot_tables/loadout/raider_heavy.json`

## 数值（改这里前先看 `docs/07-enemy-spawn-logic.md`）

| 项 | 值 |
|---|---|
| 血量 | 20 |
| 索敌 / 跟随距离 | 28 格 |
| 潜行判定外生成环 | 38 格（= 索敌 + 10） |

> 生成出来的 NPC 带标签 `gosh.hostile`（敌对清场用）、`gosh.squad`（小队引擎统计用）、`gosh.fresh`（本次新生成，供小队打点）。
