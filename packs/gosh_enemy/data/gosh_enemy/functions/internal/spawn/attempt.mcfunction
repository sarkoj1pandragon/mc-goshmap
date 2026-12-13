# 先探测目标区块。未加载的位置不提交，也不强加载。
data modify storage gosh_enemy:work fail set value "unloaded"
scoreboard players set #ok gosh.en.tmp 0
execute in minecraft:overworld summon minecraft:marker run function gosh_enemy:internal/spawn/probe
execute if score #ok gosh.en.tmp matches 0 run return 0
data modify storage gosh_enemy:work fail set value "init_failed"
execute in minecraft:overworld run function gosh_enemy:internal/spawn/summon
execute if data storage gosh_enemy:work fail run return 0
scoreboard players add #made gosh.en.tmp 1
data modify storage gosh_enemy:work s.members append from storage gosh_enemy:work member
data modify storage gosh_enemy:state last_id set from storage gosh_enemy:work member.member_id
