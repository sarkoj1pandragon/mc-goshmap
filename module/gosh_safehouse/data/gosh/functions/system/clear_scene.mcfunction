# gosh:system/clear_scene —— 玩家踏进安全屋时清掉场景里已有的敌人
# 由 gosh:tick 在「进门的边沿」调用一次（不是每 tick）。
# 只清 tag=gosh.hostile 的敌对 NPC；守军（tag=gosh.guard）、掉落物、展示框、展示柜都不动。
kill @e[type=tacznpcs:npc,tag=gosh.hostile,tag=!gosh.guard]
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"安全屋已接管：场景里残留的敌人已清空","color":"green"}]
