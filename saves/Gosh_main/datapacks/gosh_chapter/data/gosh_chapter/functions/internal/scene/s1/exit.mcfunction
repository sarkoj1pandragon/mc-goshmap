# 玩家必须先经过井内踏板或铁门，再在门外落地。只从公路经过不能存档。
execute unless data storage gosh_chapter:state run.facts{card_verified:1b,passage_open:1b} run return 0
execute if entity @s[x=-44,y=2,z=-419,dx=0,dy=1,dz=1] if block -44 2 -419 minecraft:stone_pressure_plate if block -44 2 -418 minecraft:iron_door[open=true] run data modify storage gosh_chapter:state run.facts.exit_armed set value 1b
execute unless data storage gosh_chapter:state run.facts{exit_armed:1b} run return 0
execute unless entity @s[x=-49,y=-1,z=-421,dx=10,dy=7,dz=11] run data remove storage gosh_chapter:state run.facts.exit_armed
execute unless entity @s[x=-48,y=0,z=-417,dx=8,dy=0,dz=7,nbt={OnGround:1b}] run return 0
execute store result score #landY gosh.ch.tmp run data get entity @s Pos[1]
execute unless score #landY gosh.ch.tmp matches 0 run return 0
function gosh_chapter:internal/scene/s1/escaped
