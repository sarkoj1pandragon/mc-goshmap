data modify storage gosh_chapter:state run.chapter_stage set value 10
data modify storage gosh_chapter:state run.checkpoint set value 10
data modify storage gosh_chapter:state run.scene set value "s1"
data modify storage gosh_chapter:state run.tier set from storage gosh_chapter:state pending.tier
data modify storage gosh_chapter:state run.visits.s1.visited set value 1b
data modify storage gosh_chapter:state run.visits.s1.round set from storage gosh_chapter:state pending.target_round
data modify storage gosh_chapter:state run.visits.s1.clear_epoch set from storage gosh_chapter:state pending.clear_epoch
data modify storage gosh_chapter:state run.visits.s1.op set from storage gosh_chapter:state pending.op
data modify storage gosh_chapter:state run.spawn set from storage gosh_chapter:state pending.spawn_context
function gosh_chapter:internal/kills/context
data remove storage gosh_chapter:state pending
scoreboard players set #cleanup_wait gosh.ch.tmp 2
tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"已抵达加油站。","color":"gray"}]
