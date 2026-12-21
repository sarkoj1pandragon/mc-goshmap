data remove storage gosh_enemy:work spec
data remove storage gosh_enemy:work override
data remove storage gosh_enemy:work fail
execute unless data storage gosh_enemy:work unit.post run data modify storage gosh_enemy:work unit.post set value "guard"
execute unless data storage gosh_enemy:work unit{post:"guard"} unless data storage gosh_enemy:work unit{post:"hold"} unless data storage gosh_enemy:work unit{post:"roam"} run data modify storage gosh_enemy:work fail set value "invalid_post"
execute if data storage gosh_enemy:work unit.actor_id if data storage gosh_enemy:work unit.test_role run data modify storage gosh_enemy:work fail set value "invalid_identity"
execute unless data storage gosh_enemy:work unit.actor_id unless data storage gosh_enemy:work unit.test_role run data modify storage gosh_enemy:work fail set value "invalid_identity"
execute if data storage gosh_enemy:work fail run return 0
execute if data storage gosh_enemy:work unit{test_role:"sentry"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime tests.sentry
execute if data storage gosh_enemy:work unit{test_role:"sentry"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.test_roles.sentry
execute if data storage gosh_enemy:work unit{test_role:"smg"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime tests.smg
execute if data storage gosh_enemy:work unit{test_role:"smg"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.test_roles.smg
execute if data storage gosh_enemy:work unit{test_role:"heavy"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime tests.heavy
execute if data storage gosh_enemy:work unit{test_role:"heavy"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.test_roles.heavy
execute if data storage gosh_enemy:work unit{test_role:"lt"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime tests.lt
execute if data storage gosh_enemy:work unit{test_role:"lt"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.test_roles.lt
execute if data storage gosh_enemy:work unit{test_role:"boss"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime tests.boss
execute if data storage gosh_enemy:work unit{test_role:"boss"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.test_roles.boss
execute if data storage gosh_enemy:work unit{actor_id:"RS-01"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-01
execute if data storage gosh_enemy:work unit{actor_id:"RS-01"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-01
execute if data storage gosh_enemy:work unit{actor_id:"RS-02"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-02
execute if data storage gosh_enemy:work unit{actor_id:"RS-02"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-02
execute if data storage gosh_enemy:work unit{actor_id:"RS-03"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-03
execute if data storage gosh_enemy:work unit{actor_id:"RS-03"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-03
execute if data storage gosh_enemy:work unit{actor_id:"RS-04"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-04
execute if data storage gosh_enemy:work unit{actor_id:"RS-04"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-04
execute if data storage gosh_enemy:work unit{actor_id:"RS-05"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-05
execute if data storage gosh_enemy:work unit{actor_id:"RS-05"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-05
execute if data storage gosh_enemy:work unit{actor_id:"RS-06"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-06
execute if data storage gosh_enemy:work unit{actor_id:"RS-06"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-06
execute if data storage gosh_enemy:work unit{actor_id:"RS-07"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-07
execute if data storage gosh_enemy:work unit{actor_id:"RS-07"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-07
execute if data storage gosh_enemy:work unit{actor_id:"RS-08"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-08
execute if data storage gosh_enemy:work unit{actor_id:"RS-08"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-08
execute if data storage gosh_enemy:work unit{actor_id:"RS-09"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-09
execute if data storage gosh_enemy:work unit{actor_id:"RS-09"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-09
execute if data storage gosh_enemy:work unit{actor_id:"RS-10"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-10
execute if data storage gosh_enemy:work unit{actor_id:"RS-10"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-10
execute if data storage gosh_enemy:work unit{actor_id:"RS-11"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-11
execute if data storage gosh_enemy:work unit{actor_id:"RS-11"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-11
execute if data storage gosh_enemy:work unit{actor_id:"RS-12"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-12
execute if data storage gosh_enemy:work unit{actor_id:"RS-12"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-12
execute if data storage gosh_enemy:work unit{actor_id:"RS-13"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-13
execute if data storage gosh_enemy:work unit{actor_id:"RS-13"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-13
execute if data storage gosh_enemy:work unit{actor_id:"RS-14"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-14
execute if data storage gosh_enemy:work unit{actor_id:"RS-14"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-14
execute if data storage gosh_enemy:work unit{actor_id:"RS-15"} run data modify storage gosh_enemy:work spec set from storage gosh_enemy:runtime actors.RS-15
execute if data storage gosh_enemy:work unit{actor_id:"RS-15"} run data modify storage gosh_enemy:work override set from storage gosh_enemy:state tuning.actor_overrides.RS-15
execute unless data storage gosh_enemy:work spec run data modify storage gosh_enemy:work fail set value "invalid_role"
execute unless data storage gosh_enemy:work spec if data storage gosh_enemy:work unit.actor_id run data modify storage gosh_enemy:work fail set value "invalid_actor"
execute if data storage gosh_enemy:work fail run return 0
data modify storage gosh_enemy:work spec.gun.GunCurrentAmmoCount set from storage gosh_enemy:work spec.ammo
data modify storage gosh_enemy:work spec.gun.HasBulletInBarrel set from storage gosh_enemy:work spec.chamber
data modify storage gosh_enemy:work spec.hp set from storage gosh_enemy:work override.hp
data modify storage gosh_enemy:work spec.speed set from storage gosh_enemy:work override.speed
execute store result score #hp gosh.en.tmp run data get storage gosh_enemy:work spec.hp 1000
execute store result score #speed gosh.en.tmp run data get storage gosh_enemy:work spec.speed 100000
execute unless score #hp gosh.en.tmp matches 1..1024000 run data modify storage gosh_enemy:work fail set value "invalid_tuning"
execute unless score #speed gosh.en.tmp matches 1..102400 run data modify storage gosh_enemy:work fail set value "invalid_tuning"
