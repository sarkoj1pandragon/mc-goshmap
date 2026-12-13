scoreboard players set #mode gosh.lo.tmp 2
scoreboard players set #change gosh.lo.tmp 0
execute if score #slot gosh.lo.tmp matches 1 unless data storage gosh_loadout:work target.s1{id:0} unless data storage gosh_loadout:work target.s1{id:4} run scoreboard players set #change gosh.lo.tmp 1
execute if score #slot gosh.lo.tmp matches 1 unless data storage gosh_loadout:work target.s1{id:0} unless data storage gosh_loadout:work target.s1{id:4} run scoreboard players set #replace1 gosh.lo.tmp 1
execute if score #slot gosh.lo.tmp matches 1 unless data storage gosh_loadout:work target.s1{id:0} unless data storage gosh_loadout:work target.s1{id:4} run execute store result score #value gosh.lo.tmp run data get storage gosh_loadout:work target.s1.scope
execute if score #slot gosh.lo.tmp matches 1 unless data storage gosh_loadout:work target.s1{id:0} unless data storage gosh_loadout:work target.s1{id:4} run scoreboard players add #value gosh.lo.tmp 1
execute if score #slot gosh.lo.tmp matches 1 unless data storage gosh_loadout:work target.s1{id:0} unless data storage gosh_loadout:work target.s1{id:4} run scoreboard players set #mod gosh.lo.tmp 2
execute if score #slot gosh.lo.tmp matches 1 unless data storage gosh_loadout:work target.s1{id:0} unless data storage gosh_loadout:work target.s1{id:4} unless data storage gosh_loadout:work target.s1{id:2} run scoreboard players set #mod gosh.lo.tmp 3
execute if score #slot gosh.lo.tmp matches 1 if data storage gosh_loadout:work target.s1{id:5} run scoreboard players set #mod gosh.lo.tmp 4
execute if score #slot gosh.lo.tmp matches 1 unless data storage gosh_loadout:work target.s1{id:0} unless data storage gosh_loadout:work target.s1{id:4} run scoreboard players operation #value gosh.lo.tmp %= #mod gosh.lo.tmp
execute if score #slot gosh.lo.tmp matches 1 unless data storage gosh_loadout:work target.s1{id:0} unless data storage gosh_loadout:work target.s1{id:4} run execute store result storage gosh_loadout:work target.s1.scope int 1 run scoreboard players get #value gosh.lo.tmp
execute if score #slot gosh.lo.tmp matches 2 unless data storage gosh_loadout:work target.s2{id:0} unless data storage gosh_loadout:work target.s2{id:4} run scoreboard players set #change gosh.lo.tmp 1
execute if score #slot gosh.lo.tmp matches 2 unless data storage gosh_loadout:work target.s2{id:0} unless data storage gosh_loadout:work target.s2{id:4} run scoreboard players set #replace2 gosh.lo.tmp 1
execute if score #slot gosh.lo.tmp matches 2 unless data storage gosh_loadout:work target.s2{id:0} unless data storage gosh_loadout:work target.s2{id:4} run execute store result score #value gosh.lo.tmp run data get storage gosh_loadout:work target.s2.scope
execute if score #slot gosh.lo.tmp matches 2 unless data storage gosh_loadout:work target.s2{id:0} unless data storage gosh_loadout:work target.s2{id:4} run scoreboard players add #value gosh.lo.tmp 1
execute if score #slot gosh.lo.tmp matches 2 unless data storage gosh_loadout:work target.s2{id:0} unless data storage gosh_loadout:work target.s2{id:4} run scoreboard players set #mod gosh.lo.tmp 2
execute if score #slot gosh.lo.tmp matches 2 unless data storage gosh_loadout:work target.s2{id:0} unless data storage gosh_loadout:work target.s2{id:4} unless data storage gosh_loadout:work target.s2{id:2} run scoreboard players set #mod gosh.lo.tmp 3
execute if score #slot gosh.lo.tmp matches 2 if data storage gosh_loadout:work target.s2{id:5} run scoreboard players set #mod gosh.lo.tmp 4
execute if score #slot gosh.lo.tmp matches 2 unless data storage gosh_loadout:work target.s2{id:0} unless data storage gosh_loadout:work target.s2{id:4} run scoreboard players operation #value gosh.lo.tmp %= #mod gosh.lo.tmp
execute if score #slot gosh.lo.tmp matches 2 unless data storage gosh_loadout:work target.s2{id:0} unless data storage gosh_loadout:work target.s2{id:4} run execute store result storage gosh_loadout:work target.s2.scope int 1 run scoreboard players get #value gosh.lo.tmp
execute if score #change gosh.lo.tmp matches 0 run tellraw @s {"text":"当前槽位不支持此操作。","color":"yellow"}
execute if score #change gosh.lo.tmp matches 1 run function gosh_loadout:internal/settle/run
