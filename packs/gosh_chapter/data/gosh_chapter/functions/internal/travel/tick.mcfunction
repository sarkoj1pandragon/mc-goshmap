# 玩家退出、死亡、重开或中途离车时放弃本次出发。
scoreboard players set #driving gosh.ch.tmp 0
execute if data storage gosh_chapter:runtime info{state:"active"} if data storage gosh_chapter:state {enabled:1b,debug:0b,run:{started:1b,settled:0b,chapter_stage:20,facts:{escaped:1b}}} unless data storage gosh_chapter:state pending unless data storage gosh_chapter:state run{ration_wait:1b} in minecraft:overworld positioned -16.5 0 -377.5 as @p[distance=..5.5,gamemode=!spectator,nbt=!{Health:0f}] at @s run function gosh_chapter:internal/travel/check
execute if score #driving gosh.ch.tmp matches 0 run title @a actionbar {"text":"已取消出车","color":"gray"}
execute if score #driving gosh.ch.tmp matches 0 run function gosh_chapter:internal/travel/clear
