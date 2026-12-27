scoreboard objectives add gosh.ch.tmp dummy
scoreboard objectives add gosh.ch.death deathCount
scoreboard objectives add gosh.ch.falls deathCount
scoreboard objectives add gosh_stats trigger
scoreboard players reset * gosh_stats
data remove storage gosh_chapter:runtime gun_stats
scoreboard objectives add gosh_restart trigger
scoreboard players reset * gosh_restart
scoreboard objectives add gosh_kills trigger
scoreboard players reset * gosh_kills
data remove storage gosh_chapter:runtime book_checked
execute unless data storage gosh_chapter:state next_run run data modify storage gosh_chapter:state next_run set value 1
execute unless data storage gosh_chapter:state enabled run data modify storage gosh_chapter:state enabled set value 1b
execute if data storage gosh_chapter:state run.started unless data storage gosh_chapter:state next_op run data modify storage gosh_chapter:state next_op set value 1
execute if data storage gosh_chapter:state run.started unless data storage gosh_chapter:state debug run data modify storage gosh_chapter:state debug set value 0b
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.id run data modify storage gosh_chapter:state run.id set value 1
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.visits run data modify storage gosh_chapter:state run.visits set value {s1:{visited:0b},s2:{visited:0b}}
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.visits.s1.visited run data modify storage gosh_chapter:state run.visits.s1.visited set value 0b
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.visits.s2.visited run data modify storage gosh_chapter:state run.visits.s2.visited set value 0b
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.facts run data modify storage gosh_chapter:state run.facts set value {}
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.elapsed run data modify storage gosh_chapter:state run.elapsed set value 0
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.kills run data modify storage gosh_chapter:state run.kills set value 0
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.deaths run data modify storage gosh_chapter:state run.deaths set value 0
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.shots run data modify storage gosh_chapter:state run.shots set value 0
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.hits run data modify storage gosh_chapter:state run.hits set value 0
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.ammo_used run data modify storage gosh_chapter:state run.ammo_used set value 0
function gosh_chapter:internal/kills/context
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.settled run data modify storage gosh_chapter:state run.settled set value 0b
execute if data storage gosh_chapter:state pending{step:"countdown"} run function gosh_chapter:internal/transition/cancel_countdown

# 旧版 goto 30/40 会沿用上一次重试的关闭标记。调试发卡号等于本次访问号才可解锁。
# 真正重试会换访问号并保留原发卡号。这里只修旧标记，不重置已领取记录。
data remove storage gosh_chapter:work box_source
scoreboard players set #old_box gosh.ch.tmp 1
execute if data storage gosh_chapter:state run{started:1b,settled:0b,scene:"s2",closed_40:1b,facts:{warehouse_test:1b}} if data storage gosh_chapter:state run.facts.card_source if data storage gosh_chapter:state run.visits.s2.op run data modify storage gosh_chapter:work box_source set from storage gosh_chapter:state run.facts.card_source
execute if data storage gosh_chapter:work box_source store success score #old_box gosh.ch.tmp run data modify storage gosh_chapter:work box_source set from storage gosh_chapter:state run.visits.s2.op
execute if score #old_box gosh.ch.tmp matches 0 run data remove storage gosh_chapter:state run.closed_40
data remove storage gosh_chapter:work box_source

data remove storage gosh_chapter:runtime restart
data remove storage gosh_chapter:work authorization
scoreboard players set #scan gosh.ch.tmp 0
scoreboard objectives add gosh.ch.leave minecraft.custom:minecraft.leave_game
execute if data storage gosh_chapter:runtime drive run function gosh_chapter:internal/travel/clear
