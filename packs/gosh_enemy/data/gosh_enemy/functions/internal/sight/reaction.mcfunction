execute unless score @s gosh.en.wait matches 0.. run scoreboard players set @s gosh.en.wait -1
scoreboard players add @s gosh.en.wait 1
# 搜索期间首次发现只等一半，奇数向上取整。角色原始反应值留给下次常态。
scoreboard players operation #waitLimit gosh.en.tmp = @s gosh.en.react
execute if data storage gosh_enemy:state field.alert{phase:"search"} run scoreboard players add #waitLimit gosh.en.tmp 1
execute if data storage gosh_enemy:state field.alert{phase:"search"} run scoreboard players operation #waitLimit gosh.en.tmp /= #two gosh.en.tmp
execute if score @s gosh.en.wait < #waitLimit gosh.en.tmp run scoreboard players set #allow gosh.en.tmp 0
