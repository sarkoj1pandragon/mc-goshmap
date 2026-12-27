# 单独消费原版死亡增量，不能清掉手册和车辆正在比对的 gosh.ch.death。
execute as @a[scores={gosh.ch.falls=1..}] run function gosh_chapter:internal/stats/death
# 退出、结案或停用后，仅撤销本章发放的饱和。停用时也要处理重新上线的玩家。
execute as @a[tag=gosh.ch.saturation] unless data storage gosh_chapter:state {enabled:1b,debug:0b,run:{started:1b,settled:0b}} run function gosh_chapter:internal/saturation/clear
execute if data storage gosh_chapter:runtime drive run function gosh_chapter:internal/travel/tick
execute if data storage gosh_chapter:state bleach_active unless data storage gosh_chapter:state {enabled:1b,debug:0b,run:{started:1b,scene:"s2",settled:0b}} run function gosh_chapter:internal/warehouse/bleach_stop
execute unless data storage gosh_chapter:runtime {info:{state:"active"}} run return 0
execute unless data storage gosh_chapter:state {enabled:1b} run return 0
execute if score #cleanup_wait gosh.ch.tmp matches 1.. run function gosh_chapter:internal/jump/post_cleanup
scoreboard players add #scan gosh.ch.tmp 1
execute if score #scan gosh.ch.tmp matches 5.. run scoreboard players set #scan gosh.ch.tmp 0
execute as @a[limit=1] at @s run function gosh_chapter:internal/transition/resume
execute if score #scan gosh.ch.tmp matches 0 if data storage gosh_chapter:state {debug:0b,run:{started:1b,scene:"s2",settled:0b}} unless data storage gosh_chapter:state pending in minecraft:overworld as @a[limit=1,gamemode=!spectator,nbt=!{Health:0f}] at @s run function gosh_chapter:internal/warehouse/bleach
execute if data storage gosh_chapter:state pending{step:"countdown"} unless entity @a run data remove storage gosh_chapter:state pending
execute if data storage gosh_chapter:state pending{kind:"restart"} run return 0
execute if data storage gosh_chapter:state run{started:1b,settled:0b} unless data storage gosh_chapter:state run{chapter_stage:0} unless data storage gosh_chapter:state {debug:1b} if entity @a run function gosh_chapter:internal/transition/elapsed
