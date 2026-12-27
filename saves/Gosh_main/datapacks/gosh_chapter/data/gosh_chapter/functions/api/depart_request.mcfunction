data modify storage gosh_chapter:work packet set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_source"}
execute unless entity @s[type=minecraft:player] run return 0
execute unless data storage gosh_chapter:work packet{from:"motel_204"} run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"inactive"}
execute unless data storage gosh_chapter:runtime {info:{state:"active"}} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"第一章未启用，暂时不能出发。","color":"gray"}]
execute unless data storage gosh_chapter:runtime {info:{state:"active"}} run return 0
execute unless data storage gosh_chapter:state {enabled:1b} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"第一章未启用，暂时不能出发。","color":"gray"}]
execute unless data storage gosh_chapter:state {enabled:1b} run return 0
execute unless data storage gosh_chapter:state run{started:1b} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"先回起始小屋，选「开始第一章」。","color":"gray"}]
execute unless data storage gosh_chapter:state run{started:1b} run data modify storage gosh_protocol:call result set value {ok:0b,reason:"not_started"}
execute unless data storage gosh_chapter:state run{started:1b} run return 0
execute unless data storage gosh_chapter:state run{started:1b,chapter_stage:0} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"现在不能从旅馆出发。","color":"gray"}]
execute unless data storage gosh_chapter:state run{started:1b,chapter_stage:0} run data modify storage gosh_protocol:call result set value {ok:0b,reason:"wrong_stage"}
execute unless data storage gosh_chapter:state run{started:1b,chapter_stage:0} run return 0
execute if data storage gosh_chapter:state pending run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"正在发车，别离开车门。","color":"gray"}]
execute if data storage gosh_chapter:state pending run data modify storage gosh_protocol:call result set value {ok:0b,reason:"busy"}
execute if data storage gosh_chapter:state pending run return 0
function gosh_chapter:internal/scene/s0/door
execute unless score #door_ok gosh.ch.tmp matches 1 run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"回到 204 室门口的黑车旁再试。","color":"gray"}]
execute unless score #door_ok gosh.ch.tmp matches 1 run data modify storage gosh_protocol:call result set value {ok:0b,reason:"not_at_door"}
execute unless score #door_ok gosh.ch.tmp matches 1 run return 0
function gosh_chapter:internal/transition/prepare
execute unless data storage gosh_chapter:work {ok:1b} run function gosh_chapter:internal/transition/reject
execute unless data storage gosh_chapter:work {ok:1b} run return 0
data modify storage gosh_chapter:state pending set value {kind:"depart",from:"motel_204",to:"s1",scene:"s1",step:"countdown",elapsed:60,death:0,op:0,run_id:0,base_round:0,target_round:0,clear_epoch:0,target:{},loadout_used:0b,receipts:{begin_round:0b,lock_difficulty:0b,safehouse_closed:0b,loadout_closed:0b},warned:0b}
data modify storage gosh_chapter:state pending.op set from storage gosh_chapter:state next_op
data modify storage gosh_chapter:state pending.run_id set from storage gosh_chapter:state run.id
data modify storage gosh_chapter:state pending.base_round set from storage gosh_chapter:work enemy_round
data modify storage gosh_chapter:state pending.target_round set from storage gosh_chapter:work target_round
data modify storage gosh_chapter:state pending.clear_epoch set from storage gosh_chapter:work enemy_clear_epoch
data modify storage gosh_chapter:state pending.target set from storage gosh_chapter:work target
execute if data storage gosh_chapter:work {loadout_active:1b} run data modify storage gosh_chapter:state pending.loadout_used set value 1b
scoreboard players add @s gosh.ch.death 0
execute store result storage gosh_chapter:state pending.death int 1 run scoreboard players get @s gosh.ch.death
execute store result score #op gosh.ch.tmp run data get storage gosh_chapter:state next_op
scoreboard players add #op gosh.ch.tmp 1
execute store result storage gosh_chapter:state next_op int 1 run scoreboard players get #op gosh.ch.tmp
execute at @s run playsound gosh:car_start block @s ~ ~ ~ 0.92 1
tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"发动机已启动，3 秒后出发。","color":"gray"}]
data modify storage gosh_protocol:call result set value {ok:1b,accepted:1b,stage:0,seconds:3}
