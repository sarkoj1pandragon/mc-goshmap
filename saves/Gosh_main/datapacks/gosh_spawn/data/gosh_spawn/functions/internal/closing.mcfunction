function gosh_spawn:internal/scene
data modify storage gosh_spawn:work out set value {ok:0b,reason:"invalid_scene"}
execute unless data storage gosh_spawn:work scene.run_id run return 0
data modify storage gosh_protocol:call packet set value {}
function gosh_spawn:internal/call/enemy/query
data modify storage gosh_spawn:work out set from storage gosh_spawn:work res
data modify storage gosh_spawn:work external set from storage gosh_spawn:work res
scoreboard players set #must gosh.sp.tmp 0
