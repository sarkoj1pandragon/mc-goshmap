# on vehicle 可访问死亡动画中的载体。绝不依据选择器落空销账。
scoreboard players set #attached gosh.en.tmp 0
execute on vehicle run scoreboard players set #attached gosh.en.tmp 1
execute on vehicle if data entity @s {Health:0f,Tags:["gosh.en.owned"]} run function gosh_enemy:internal/entity/death
execute if score #attached gosh.en.tmp matches 0 run kill @s
