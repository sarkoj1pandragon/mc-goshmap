execute store result score #fuse gosh.ch.tmp run data get storage gosh_chapter:state run.facts.warehouse.fuse
execute if score #fuse gosh.ch.tmp matches 100 run title @s actionbar {"text":"C4 · 5 秒","color":"red","bold":true}
execute if score #fuse gosh.ch.tmp matches 80 run title @s actionbar {"text":"C4 · 4 秒","color":"red","bold":true}
execute if score #fuse gosh.ch.tmp matches 60 run title @s actionbar {"text":"C4 · 3 秒","color":"red","bold":true}
execute if score #fuse gosh.ch.tmp matches 40 run title @s actionbar {"text":"C4 · 2 秒","color":"red","bold":true}
execute if score #fuse gosh.ch.tmp matches 20 run title @s actionbar {"text":"C4 · 1 秒","color":"red","bold":true}
execute if score #fuse gosh.ch.tmp matches 1.. run scoreboard players remove #fuse gosh.ch.tmp 1
execute store result storage gosh_chapter:state run.facts.warehouse.fuse int 1 run scoreboard players get #fuse gosh.ch.tmp
execute if score #fuse gosh.ch.tmp matches 1.. run return 0
data modify storage gosh_chapter:work command set value "blast"
function gosh_chapter:internal/warehouse/apply
data remove storage gosh_protocol:call result
execute unless data storage gosh_chapter:work applied{ok:1b} run return 0
data remove storage gosh_chapter:state run.facts.warehouse.fuse
data modify storage gosh_chapter:state run.facts.warehouse.breached set value 1b
function gosh_chapter:internal/warehouse/bleach
data modify storage gosh_chapter:state run.facts.warehouse.final_alarm set value 1b
tellraw @s {"text":"防爆门已破。解决屠夫，再到长桌拿账本。","color":"gold"}
