scoreboard objectives add gosh.ch.tmp dummy
scoreboard objectives add gosh.ch.death deathCount
scoreboard objectives add gosh_restart trigger
scoreboard players reset * gosh_restart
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
execute if data storage gosh_chapter:state run{started:1b} unless data storage gosh_chapter:state run.settled run data modify storage gosh_chapter:state run.settled set value 0b
execute if data storage gosh_chapter:state pending{step:"countdown"} run data remove storage gosh_chapter:state pending

data remove storage gosh_chapter:runtime restart
data remove storage gosh_chapter:work authorization
scoreboard players set #scan gosh.ch.tmp 0
scoreboard objectives add gosh.ch.leave minecraft.custom:minecraft.leave_game
execute if data storage gosh_chapter:runtime drive run function gosh_chapter:internal/travel/clear
