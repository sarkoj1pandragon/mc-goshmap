# 从 gosh_loadout:work q 读取当前补给档位五把枪的动态额度，按两槽求和（允许 0 备弹，负数按 0 处理）。
scoreboard players set #qadd gosh.lo.tmp 0
execute store result score #qadd gosh.lo.tmp run data get storage gosh_loadout:work q.m700
execute if score #qadd gosh.lo.tmp matches 1.. if data storage gosh_loadout:work target.s1{id:1} run scoreboard players operation #q30_06 gosh.lo.tmp += #qadd gosh.lo.tmp
execute if score #qadd gosh.lo.tmp matches 1.. if data storage gosh_loadout:work target.s2{id:1} run scoreboard players operation #q30_06 gosh.lo.tmp += #qadd gosh.lo.tmp
scoreboard players set #qadd gosh.lo.tmp 0
execute store result score #qadd gosh.lo.tmp run data get storage gosh_loadout:work q.m9a4
execute if score #qadd gosh.lo.tmp matches 1.. if data storage gosh_loadout:work target.s1{id:2} run scoreboard players operation #q9mm gosh.lo.tmp += #qadd gosh.lo.tmp
execute if score #qadd gosh.lo.tmp matches 1.. if data storage gosh_loadout:work target.s2{id:2} run scoreboard players operation #q9mm gosh.lo.tmp += #qadd gosh.lo.tmp
scoreboard players set #qadd gosh.lo.tmp 0
execute store result score #qadd gosh.lo.tmp run data get storage gosh_loadout:work q.mp5a5
execute if score #qadd gosh.lo.tmp matches 1.. if data storage gosh_loadout:work target.s1{id:3} run scoreboard players operation #q9mm gosh.lo.tmp += #qadd gosh.lo.tmp
execute if score #qadd gosh.lo.tmp matches 1.. if data storage gosh_loadout:work target.s2{id:3} run scoreboard players operation #q9mm gosh.lo.tmp += #qadd gosh.lo.tmp
scoreboard players set #qadd gosh.lo.tmp 0
execute store result score #qadd gosh.lo.tmp run data get storage gosh_loadout:work q.m870
execute if score #qadd gosh.lo.tmp matches 1.. if data storage gosh_loadout:work target.s1{id:4} run scoreboard players operation #q12g gosh.lo.tmp += #qadd gosh.lo.tmp
execute if score #qadd gosh.lo.tmp matches 1.. if data storage gosh_loadout:work target.s2{id:4} run scoreboard players operation #q12g gosh.lo.tmp += #qadd gosh.lo.tmp
scoreboard players set #qadd gosh.lo.tmp 0
execute store result score #qadd gosh.lo.tmp run data get storage gosh_loadout:work q.ak47
execute if score #qadd gosh.lo.tmp matches 1.. if data storage gosh_loadout:work target.s1{id:5} run scoreboard players operation #q762x39 gosh.lo.tmp += #qadd gosh.lo.tmp
execute if score #qadd gosh.lo.tmp matches 1.. if data storage gosh_loadout:work target.s2{id:5} run scoreboard players operation #q762x39 gosh.lo.tmp += #qadd gosh.lo.tmp
