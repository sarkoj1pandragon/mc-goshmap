execute unless data storage gosh_chapter:runtime {info:{state:"active"}} run return 0
execute unless data storage gosh_chapter:state {enabled:1b} run return 0
scoreboard players add #scan gosh.ch.tmp 1
execute if score #scan gosh.ch.tmp matches 5.. run scoreboard players set #scan gosh.ch.tmp 0
scoreboard players set #owner_online gosh.ch.tmp 0
execute as @a at @s run function gosh_chapter:internal/transition/resume
execute if data storage gosh_chapter:state pending{step:"countdown"} if score #owner_online gosh.ch.tmp matches 0 run data remove storage gosh_chapter:state pending
execute if data storage gosh_chapter:state pending{kind:"restart"} run return 0
execute if data storage gosh_chapter:state run{started:1b,settled:0b} unless data storage gosh_chapter:state run{chapter_stage:0} unless data storage gosh_chapter:state {debug:1b} if score #owner_online gosh.ch.tmp matches 1 run function gosh_chapter:internal/transition/elapsed
