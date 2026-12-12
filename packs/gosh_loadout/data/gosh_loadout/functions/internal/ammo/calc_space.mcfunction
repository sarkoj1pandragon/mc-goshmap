# 逐组算余量，可处理手动拆成多组的情况。按清除顺序计算能腾出的完整格。
scoreboard players set #room gosh.lo.tmp 0
scoreboard players operation #excess gosh.lo.tmp = #delta gosh.lo.tmp
scoreboard players operation #excess gosh.lo.tmp *= #minus gosh.lo.tmp
execute if data storage gosh_loadout:work stacks[0] run function gosh_loadout:internal/ammo/stack
execute unless score #remaining gosh.lo.tmp matches 0 run scoreboard players set #ok gosh.lo.tmp 0
scoreboard players operation #delta gosh.lo.tmp -= #room gosh.lo.tmp
execute if score #delta gosh.lo.tmp matches 1.. run function gosh_loadout:internal/ammo/ceil
