data remove storage gosh_chapter:work ok
data remove storage gosh_chapter:work missing_safehouse
data remove storage gosh_chapter:work missing_loadout
data remove storage gosh_chapter:work missing_enemy_s1
data remove storage gosh_chapter:work loadout_active
data remove storage gosh_chapter:work loadout_not_ready
data remove storage gosh_chapter:work loadout_reason
data remove storage gosh_chapter:work enemy_round
data remove storage gosh_chapter:work enemy_clear_epoch
data remove storage gosh_chapter:work target_round
data remove storage gosh_chapter:work query_ok
data remove storage gosh_chapter:work validate_ok
function gosh_chapter:internal/scene/s1/pos
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_safehouse",state:"active"}] run data modify storage gosh_chapter:work missing_safehouse set value 1b
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run data modify storage gosh_chapter:work loadout_active set value 1b
execute if data storage gosh_chapter:work {loadout_active:1b} run data modify storage gosh_protocol:call packet set value {}
execute if data storage gosh_chapter:work {loadout_active:1b} run function gosh_chapter:internal/call/loadout/check_ready
execute if data storage gosh_chapter:work {loadout_active:1b} unless data storage gosh_chapter:work res{ok:1b,status:"active",ready:1b,reason:"ok"} run data modify storage gosh_chapter:work loadout_not_ready set value 1b
execute if data storage gosh_chapter:work {loadout_active:1b} if data storage gosh_chapter:work res{ok:1b,status:"active"} unless data storage gosh_chapter:work res{ok:1b,status:"active",ready:1b,reason:"ok"} run data modify storage gosh_chapter:work loadout_reason set from storage gosh_chapter:work res.reason
execute if data storage gosh_chapter:work {loadout_active:1b} unless data storage gosh_chapter:work res{ok:1b,status:"active"} run data modify storage gosh_chapter:work missing_loadout set value 1b
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_enemy",state:"active"}] run data modify storage gosh_chapter:work missing_enemy_s1 set value 1b
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_enemy",state:"active"}] run data modify storage gosh_protocol:call packet set value {scene:"s1"}
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_enemy",state:"active"}] run function gosh_chapter:internal/call/enemy/query_scene
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_enemy",state:"active"}] if data storage gosh_chapter:work res{ok:1b} if data storage gosh_chapter:work res.round if data storage gosh_chapter:work res.clear_epoch run data modify storage gosh_chapter:work query_ok set value 1b
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_enemy",state:"active"}] unless data storage gosh_chapter:work {query_ok:1b} run data modify storage gosh_chapter:work missing_enemy_s1 set value 1b
execute if data storage gosh_chapter:work {query_ok:1b} run data modify storage gosh_chapter:work enemy_round set from storage gosh_chapter:work res.round
execute if data storage gosh_chapter:work {query_ok:1b} run data modify storage gosh_chapter:work enemy_clear_epoch set from storage gosh_chapter:work res.clear_epoch
execute if data storage gosh_chapter:work {query_ok:1b} run data modify storage gosh_protocol:call packet set value {scene:"s1"}
execute if data storage gosh_chapter:work {query_ok:1b} run function gosh_chapter:internal/call/enemy/validate_scene
execute if data storage gosh_chapter:work {query_ok:1b} if data storage gosh_chapter:work res{ok:1b} run data modify storage gosh_chapter:work validate_ok set value 1b
execute if data storage gosh_chapter:work {query_ok:1b} unless data storage gosh_chapter:work res{ok:1b} run data modify storage gosh_chapter:work missing_enemy_s1 set value 1b
scoreboard players set #enemy_base_round gosh.ch.tmp 0
execute if data storage gosh_chapter:work {validate_ok:1b} store result score #enemy_base_round gosh.ch.tmp run data get storage gosh_chapter:work enemy_round
execute if data storage gosh_chapter:work {validate_ok:1b} run scoreboard players add #enemy_base_round gosh.ch.tmp 1
execute if data storage gosh_chapter:work {validate_ok:1b} store result storage gosh_chapter:work target_round int 1 run scoreboard players get #enemy_base_round gosh.ch.tmp
execute unless data storage gosh_chapter:work {missing_safehouse:1b} unless data storage gosh_chapter:work {missing_loadout:1b} unless data storage gosh_chapter:work {missing_enemy_s1:1b} unless data storage gosh_chapter:work {loadout_not_ready:1b} run data modify storage gosh_chapter:work ok set value 1b