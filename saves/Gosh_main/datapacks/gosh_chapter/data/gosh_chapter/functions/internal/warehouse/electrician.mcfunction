# 每五刻核实一次同轮电工的实际位置，交火、失联或死亡时不能合闸。
execute if data storage gosh_chapter:state run.facts.warehouse{sparky_dead:1b} run data remove storage gosh_chapter:state run.facts.warehouse.reset
execute unless data storage gosh_chapter:state run.facts.warehouse.reset run return 0
execute store result score #switch gosh.ch.tmp run data get storage gosh_chapter:state run.facts.warehouse.reset
execute if score #switch gosh.ch.tmp matches 1.. run scoreboard players remove #switch gosh.ch.tmp 5
execute store result storage gosh_chapter:state run.facts.warehouse.reset int 1 run scoreboard players get #switch gosh.ch.tmp
function gosh_chapter:internal/warehouse/grid
execute if score #switch gosh.ch.tmp matches 1.. run return 0
execute unless data storage gosh_chapter:work grid{ok:1b,ready:1b} run return 0
data modify storage gosh_chapter:work command set value "restore"
function gosh_chapter:internal/warehouse/apply
data remove storage gosh_protocol:call result
execute unless data storage gosh_chapter:work applied{ok:1b} run return 0
data remove storage gosh_chapter:state run.facts.warehouse.reset
data modify storage gosh_chapter:state run.facts.power_cut set value 0b
function gosh_chapter:internal/warehouse/grid
tellraw @s {"text":"电工已合闸，货仓照明和主仓警报系统已恢复。","color":"gold"}
