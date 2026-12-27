execute unless data storage gosh_chapter:state run.facts.warehouse{breached:1b,butcher_dead:1b} run return 0
execute if data storage gosh_chapter:state run.facts{ledger_verified:1b} run return 0
data modify storage gosh_chapter:work command set value "ledger"
function gosh_chapter:internal/warehouse/apply
execute unless data storage gosh_chapter:work applied{ok:1b} run return 0
execute store success score #land gosh.ch.tmp run spawnpoint @s 400 0 -110 180
execute unless score #land gosh.ch.tmp matches 1 run return 0
data modify storage gosh_chapter:state run.facts.ledger_verified set value 1b
data modify storage gosh_chapter:state run merge value {chapter_stage:50,checkpoint:50,respawn:"s2"}
title @s actionbar {"text":"CP-50 · 已取得加密账本","color":"green"}
tellraw @s {"text":"后门已开。小心残敌，带着账本右键皮卡撤离。","color":"aqua"}
data modify storage gosh_protocol:call result set value {ok:1b}
