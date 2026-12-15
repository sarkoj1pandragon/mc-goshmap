data modify storage gosh_enemy:work out set value {ok:1b}
data modify storage gosh_enemy:work follow_normal set from storage gosh_enemy:state tuning.follow_normal
data modify storage gosh_enemy:work follow_normal set from storage gosh_enemy:work req.follow_normal
execute store result score #v gosh.en.tmp run data get storage gosh_enemy:work follow_normal 100
execute unless score #v gosh.en.tmp matches 100..204800 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_range"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute store result storage gosh_enemy:work out.follow_normal double 0.01 run scoreboard players get #v gosh.en.tmp
data modify storage gosh_enemy:work follow_reinforce set from storage gosh_enemy:state tuning.follow_reinforce
data modify storage gosh_enemy:work follow_reinforce set from storage gosh_enemy:work req.follow_reinforce
execute store result score #v gosh.en.tmp run data get storage gosh_enemy:work follow_reinforce 100
execute unless score #v gosh.en.tmp matches 100..204800 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_range"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute store result storage gosh_enemy:work out.follow_reinforce double 0.01 run scoreboard players get #v gosh.en.tmp
data modify storage gosh_enemy:state tuning.follow_normal set from storage gosh_enemy:work out.follow_normal
data modify storage gosh_enemy:state tuning.follow_reinforce set from storage gosh_enemy:work out.follow_reinforce
