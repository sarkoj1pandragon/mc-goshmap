# 沿用安全屋传送标记，保留 204 室的入口朝向。
scoreboard players set #s0_spawn gosh.ch.tmp 0
execute in minecraft:overworld at @e[type=minecraft:marker,tag=gosh.safehouse.spawn,limit=1] store success score #s0_spawn gosh.ch.tmp run spawnpoint @s ~ ~ ~ 180
execute if score #s0_spawn gosh.ch.tmp matches 1 run data modify storage gosh_chapter:state run.respawn set value "safehouse"
