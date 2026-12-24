# 整备与急救包空间预检通过后才治疗。只恢复红心，不消耗急救包或改变伤害吸收。
execute store result score #hp gosh.cp.tmp run data get entity @s Health 1000
execute store result score #max_hp gosh.cp.tmp run attribute @s minecraft:generic.max_health get 1000
execute if score #hp gosh.cp.tmp < #max_hp gosh.cp.tmp store success storage gosh_protocol:call result.healed byte 1 run effect give @s minecraft:instant_health 1 10 true
# 只需治疗也算本局成功领取。生命和库存都充足时保留次数。
execute unless data storage gosh_protocol:call result{healed:1b} unless data storage gosh_protocol:call result{added:1b} if score #delta gosh.cp.tmp matches 0 run data modify storage gosh_protocol:call result set value {ok:0b,reason:"already_full"}
