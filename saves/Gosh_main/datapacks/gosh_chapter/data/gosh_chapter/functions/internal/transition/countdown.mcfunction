execute unless data storage gosh_chapter:state run{started:1b,chapter_stage:0} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"当前章节阶段无法出车，出车已取消。","color":"gray"}]
execute unless data storage gosh_chapter:state run{started:1b,chapter_stage:0} run function gosh_chapter:internal/transition/cancel_countdown
execute unless data storage gosh_chapter:state run{started:1b,chapter_stage:0} run return 0
function gosh_chapter:internal/scene/s0/door
execute unless score #door_ok gosh.ch.tmp matches 1 run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"请先回到 204 室车门旁，出车已取消。","color":"gray"}]
execute unless score #door_ok gosh.ch.tmp matches 1 run function gosh_chapter:internal/transition/cancel_countdown
execute unless score #door_ok gosh.ch.tmp matches 1 run return 0
execute store result score #elapsed gosh.ch.tmp run data get storage gosh_chapter:state pending.elapsed
scoreboard players remove #elapsed gosh.ch.tmp 1
execute store result storage gosh_chapter:state pending.elapsed int 1 run scoreboard players get #elapsed gosh.ch.tmp
execute if score #elapsed gosh.ch.tmp matches 1.. run return 0
function gosh_chapter:internal/transition/prepare
execute unless data storage gosh_chapter:work {ok:1b} run function gosh_chapter:internal/transition/reject
execute unless data storage gosh_chapter:work {ok:1b} run function gosh_chapter:internal/transition/cancel_countdown
execute unless data storage gosh_chapter:work {ok:1b} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"出车条件已失效，出车已取消。","color":"gray"}]
execute unless data storage gosh_chapter:work {ok:1b} run return 0
data modify storage gosh_chapter:state pending.loadout_used set value 0b
execute if data storage gosh_chapter:work {loadout_active:1b} run data modify storage gosh_chapter:state pending.loadout_used set value 1b
data modify storage gosh_chapter:state pending.base_round set from storage gosh_chapter:work enemy_round
data modify storage gosh_chapter:state pending.target_round set from storage gosh_chapter:work target_round
data modify storage gosh_chapter:state pending.clear_epoch set from storage gosh_chapter:work enemy_clear_epoch
data modify storage gosh_chapter:state pending.target set from storage gosh_chapter:work target
data modify storage gosh_chapter:state pending.step set value "teleport_sent"
function gosh_chapter:internal/scene/s1/tp