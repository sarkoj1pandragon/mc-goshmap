execute positioned 382.5 0 36.5 if entity @s[distance=..8] run return 0
data modify storage gosh_protocol:call packet set value {}
function gosh_chapter:internal/call/loadout/close_session
execute unless data storage gosh_chapter:work res{ok:1b} run return 0
data modify storage gosh_chapter:state run.safe set value 0b
tellraw @s {"text":"[章节] 已离开整备区，配装锁定。","color":"gold"}
