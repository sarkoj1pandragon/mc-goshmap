# 仅 Chapter 同步授权的本人。脚下方块判片区，精确脚底位置算半径。
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute if entity @s[gamemode=spectator] run return 0
execute if entity @s[nbt={Health:0f}] run return 0
execute if data storage gosh_spawn:runtime pending unless data storage gosh_spawn:runtime pending[0] run return 0
function gosh_spawn:internal/scene
function gosh_spawn:internal/zone
execute unless data storage gosh_spawn:work z.bounds[0] run return 0
execute store result score #p0 gosh.sp.tmp run data get entity @s Pos[0]
execute store result score #p1 gosh.sp.tmp run data get entity @s Pos[1]
execute store result score #p2 gosh.sp.tmp run data get entity @s Pos[2]
scoreboard players set #hit gosh.sp.tmp 0
data modify storage gosh_spawn:work boxes set from storage gosh_spawn:work z.bounds
function gosh_spawn:internal/spatial/box
execute unless score #hit gosh.sp.tmp matches 1 run return 0
execute if data storage gosh_spawn:work z.gate[0] unless data storage gosh_spawn:work scene{passed:1b} run function gosh_spawn:internal/spatial/gate
execute if data storage gosh_spawn:work z.gate[0] unless data storage gosh_spawn:work scene{passed:1b} run return 0
execute unless data storage gosh_spawn:runtime pending run function gosh_spawn:internal/queue/build
execute unless data storage gosh_spawn:runtime pending[0] run return 0
data modify storage gosh_spawn:work remaining set value []
data modify storage gosh_spawn:work queue set from storage gosh_spawn:runtime pending
data modify storage gosh_spawn:work report set value {spawned:0,errors:[]}
scoreboard players set #made gosh.sp.tmp 0
function gosh_spawn:internal/queue/next
data modify storage gosh_spawn:runtime pending set from storage gosh_spawn:work remaining
execute store result storage gosh_spawn:work report.spawned int 1 run scoreboard players get #made gosh.sp.tmp
execute store result storage gosh_spawn:work report.remaining int 1 run data get storage gosh_spawn:runtime pending
data modify storage gosh_spawn:state last_scan set from storage gosh_spawn:work report
data modify storage gosh_spawn:work out.scan set from storage gosh_spawn:work report
