execute store result score #life gosh.en.tmp run data get entity @s Health 10000
execute store result score #max gosh.en.tmp run attribute @s minecraft:generic.max_health get 10000
execute if entity @s[tag=gosh.en.guard] if score #life gosh.en.tmp < #max gosh.en.tmp run function gosh_enemy:internal/entity/unlock
scoreboard players operation #life gosh.en.tmp *= #two gosh.en.tmp
execute if entity @s[tag=gosh.en.actor,tag=!gosh.en.half] if score #life gosh.en.tmp <= #max gosh.en.tmp run function gosh_enemy:internal/entity/half
