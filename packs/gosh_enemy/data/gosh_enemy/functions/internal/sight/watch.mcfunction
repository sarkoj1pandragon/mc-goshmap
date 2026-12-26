# 目视、反击和战斗目标分开。战斗免等待，搜索减半，未接敌继续巡逻。
execute unless score @s gosh.en.eyeTick = #eyeNow gosh.en.tmp run function gosh_enemy:internal/sight/sample
scoreboard players set #allow gosh.en.tmp 0
execute on attacker if entity @s[type=minecraft:player,gamemode=!creative,gamemode=!spectator] unless data entity @s {Health:0f} run scoreboard players set #allow gosh.en.tmp 1
execute unless data entity @s {NoAI:1b} on target if entity @s[type=minecraft:player,gamemode=!creative,gamemode=!spectator] unless data entity @s {Health:0f} run scoreboard players set #allow gosh.en.tmp 1
scoreboard players operation #instant gosh.en.tmp = #allow gosh.en.tmp
execute if data storage gosh_enemy:state field.alert{phase:"combat"} run scoreboard players set #instant gosh.en.tmp 1
execute if score @s gosh.en.eye matches 1 run scoreboard players set #allow gosh.en.tmp 1
# 首次看到玩家记为第 0 刻。已进入战斗时不再等待，失去目标后重新计时。
execute if score #allow gosh.en.tmp matches 0 if score @s gosh.en.wait matches 0.. run scoreboard players reset @s gosh.en.wait
execute if score #allow gosh.en.tmp matches 1 if score #instant gosh.en.tmp matches 0 if score @s gosh.en.react matches 1.. if data entity @s {NoAI:1b} run function gosh_enemy:internal/sight/reaction
# 在脱战缓冲前汇总。隔墙目标、刚受击或巡逻暂挂本身都不能续时；常态仍由 Alarm 判断是否报警。
execute if score @s gosh.en.eye matches 1 if score #allow gosh.en.tmp matches 1 run scoreboard players set #contact gosh.en.tmp 1
# 只在真正离开路线时记一次位置。利用已有随行 marker，不创建或传送实体。
execute if score #allow gosh.en.tmp matches 1 if entity @s[tag=gosh.en.walk] run data modify storage gosh_enemy:work departure set from entity @s Pos
execute if score #allow gosh.en.tmp matches 1 if entity @s[tag=gosh.en.walk] on passengers if entity @s[type=minecraft:marker,tag=gosh.en.watch] run data modify entity @s data.departure set from storage gosh_enemy:work departure
execute if score #allow gosh.en.tmp matches 1 if entity @s[tag=gosh.en.patrol] run scoreboard players set @s gosh.en.tmp 20
execute if score #allow gosh.en.tmp matches 0 if entity @s[tag=gosh.en.patrol,tag=!gosh.en.walk] run function gosh_enemy:internal/sight/disengage
execute if score #allow gosh.en.tmp matches 1 if data entity @s {NoAI:1b} run data merge entity @s {NoAI:0b}
execute if score #allow gosh.en.tmp matches 0 unless data entity @s {NoAI:1b} run data merge entity @s {NoAI:1b}
execute if entity @s[tag=gosh.en.patrol,tag=!gosh.en.walk] if score #allow gosh.en.tmp matches 0 run tag @s add gosh.en.walk
execute if entity @s[tag=gosh.en.walk] if score #allow gosh.en.tmp matches 1 run tag @s remove gosh.en.walk
