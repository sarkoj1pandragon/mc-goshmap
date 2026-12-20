data modify storage gosh_spawn:work out set value {ok:0b,reason:"invalid_pause"}
execute unless data storage gosh_spawn:work req{paused:1b} unless data storage gosh_spawn:work req{paused:0b} run return 0
data modify storage gosh_spawn:state paused set from storage gosh_spawn:work req.paused
function gosh_spawn:internal/query
