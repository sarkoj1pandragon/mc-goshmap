data modify storage gosh_enemy:work unit set from storage gosh_enemy:work list[0]
function gosh_enemy:internal/identity/read
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_wave"}
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work out.reason set from storage gosh_enemy:work fail
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work slot set value {}
data modify storage gosh_enemy:work slot.post set from storage gosh_enemy:work unit.post
data modify storage gosh_enemy:work slot.test_role set from storage gosh_enemy:work unit.test_role
data modify storage gosh_enemy:work slot.actor_id set from storage gosh_enemy:work unit.actor_id
data modify storage gosh_enemy:work z.wave append from storage gosh_enemy:work slot
data remove storage gosh_enemy:work list[0]
execute if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/point/slots
