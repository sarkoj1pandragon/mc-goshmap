data modify storage gosh_enemy:work error set value {}
data modify storage gosh_enemy:work error.reason set from storage gosh_enemy:work fail
data modify storage gosh_enemy:work error.zone set from storage gosh_enemy:work req.zone
data modify storage gosh_enemy:work error.point_id set from storage gosh_enemy:work unit.id
data modify storage gosh_enemy:work error.wave_slot set from storage gosh_enemy:work unit.wave_slot
data modify storage gosh_enemy:work error.template set from storage gosh_enemy:work spec.template
data modify storage gosh_enemy:work error.actor_id set from storage gosh_enemy:work unit.actor_id
data modify storage gosh_enemy:work error.test_role set from storage gosh_enemy:work unit.test_role
data modify storage gosh_enemy:work out.errors append from storage gosh_enemy:work error
