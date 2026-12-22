data modify storage gosh_protocol:call packet set value {scene:"s1"}
function gosh_chapter:internal/call/spawn/prepare_scene
execute if data storage gosh_chapter:work res{ok:1b,scene:"s1"} if data storage gosh_chapter:work res.round if data storage gosh_chapter:work res.clear_epoch run data modify storage gosh_chapter:work validate_ok set value 1b
execute unless data storage gosh_chapter:work validate_ok run data modify storage gosh_chapter:work config_error set from storage gosh_chapter:work res
execute unless data storage gosh_chapter:work validate_ok run return 0
data modify storage gosh_chapter:work enemy_round set from storage gosh_chapter:work res.round
data modify storage gosh_chapter:work enemy_clear_epoch set from storage gosh_chapter:work res.clear_epoch
