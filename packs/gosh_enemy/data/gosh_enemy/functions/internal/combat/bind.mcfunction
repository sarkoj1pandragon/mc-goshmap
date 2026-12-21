# 固定身份序号。普通点、增援和白盒只看身份，不从武器或模板反推。
execute if data storage gosh_enemy:config identity{actor_id:"RS-01"} run scoreboard players set @s gosh.en.kind 1
execute if data storage gosh_enemy:config identity{actor_id:"RS-02"} run scoreboard players set @s gosh.en.kind 2
execute if data storage gosh_enemy:config identity{actor_id:"RS-03"} run scoreboard players set @s gosh.en.kind 3
execute if data storage gosh_enemy:config identity{actor_id:"RS-04"} run scoreboard players set @s gosh.en.kind 4
execute if data storage gosh_enemy:config identity{actor_id:"RS-05"} run scoreboard players set @s gosh.en.kind 5
execute if data storage gosh_enemy:config identity{actor_id:"RS-06"} run scoreboard players set @s gosh.en.kind 6
execute if data storage gosh_enemy:config identity{actor_id:"RS-07"} run scoreboard players set @s gosh.en.kind 7
execute if data storage gosh_enemy:config identity{actor_id:"RS-08"} run scoreboard players set @s gosh.en.kind 8
execute if data storage gosh_enemy:config identity{actor_id:"RS-09"} run scoreboard players set @s gosh.en.kind 9
execute if data storage gosh_enemy:config identity{actor_id:"RS-10"} run scoreboard players set @s gosh.en.kind 10
execute if data storage gosh_enemy:config identity{actor_id:"RS-11"} run scoreboard players set @s gosh.en.kind 11
execute if data storage gosh_enemy:config identity{actor_id:"RS-12"} run scoreboard players set @s gosh.en.kind 12
execute if data storage gosh_enemy:config identity{actor_id:"RS-13"} run scoreboard players set @s gosh.en.kind 13
execute if data storage gosh_enemy:config identity{actor_id:"RS-14"} run scoreboard players set @s gosh.en.kind 14
execute if data storage gosh_enemy:config identity{actor_id:"RS-15"} run scoreboard players set @s gosh.en.kind 15
execute if data storage gosh_enemy:config identity{test_role:"sentry"} run scoreboard players set @s gosh.en.kind 16
execute if data storage gosh_enemy:config identity{test_role:"smg"} run scoreboard players set @s gosh.en.kind 17
execute if data storage gosh_enemy:config identity{test_role:"heavy"} run scoreboard players set @s gosh.en.kind 18
execute if data storage gosh_enemy:config identity{test_role:"lt"} run scoreboard players set @s gosh.en.kind 19
execute if data storage gosh_enemy:config identity{test_role:"boss"} run scoreboard players set @s gosh.en.kind 20
data remove storage gosh_enemy:config identity
