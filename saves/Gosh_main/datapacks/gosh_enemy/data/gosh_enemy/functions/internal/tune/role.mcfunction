data modify storage gosh_enemy:work unit set from storage gosh_enemy:work req
data modify storage gosh_enemy:work out set value {ok:1b}
function gosh_enemy:internal/identity/read
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_identity"}
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work out.reason set from storage gosh_enemy:work fail
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work spec.hp set from storage gosh_enemy:work req.hp
data modify storage gosh_enemy:work spec.speed set from storage gosh_enemy:work req.speed
execute store result score #hp gosh.en.tmp run data get storage gosh_enemy:work spec.hp 1000
execute store result score #speed gosh.en.tmp run data get storage gosh_enemy:work spec.speed 100000
execute unless score #hp gosh.en.tmp matches 1..1024000 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_tuning"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute unless score #speed gosh.en.tmp matches 1..102400 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_tuning"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute store result storage gosh_enemy:work out.values.hp double 0.001 run scoreboard players get #hp gosh.en.tmp
execute store result storage gosh_enemy:work out.values.speed double 0.00001 run scoreboard players get #speed gosh.en.tmp
execute if data storage gosh_enemy:work unit{test_role:"sentry"} run data modify storage gosh_enemy:state tuning.test_roles.sentry set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{test_role:"smg"} run data modify storage gosh_enemy:state tuning.test_roles.smg set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{test_role:"heavy"} run data modify storage gosh_enemy:state tuning.test_roles.heavy set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{test_role:"lt"} run data modify storage gosh_enemy:state tuning.test_roles.lt set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{test_role:"boss"} run data modify storage gosh_enemy:state tuning.test_roles.boss set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-01"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-01 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-02"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-02 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-03"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-03 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-04"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-04 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-05"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-05 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-06"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-06 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-07"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-07 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-08"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-08 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-09"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-09 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-10"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-10 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-11"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-11 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-12"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-12 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-13"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-13 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-14"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-14 set from storage gosh_enemy:work out.values
execute if data storage gosh_enemy:work unit{actor_id:"RS-15"} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-15 set from storage gosh_enemy:work out.values
