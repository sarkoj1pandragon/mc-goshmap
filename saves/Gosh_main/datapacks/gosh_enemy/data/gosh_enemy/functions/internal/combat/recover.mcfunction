# 只为升级前生成的成员查账。既核对成员号也核对 UUID，不修改账本。
data remove storage gosh_enemy:config roster
execute if score @s gosh.en.scene matches 1 run data modify storage gosh_enemy:config roster set from storage gosh_enemy:state scenes.test_a.members
execute if score @s gosh.en.scene matches 2 run data modify storage gosh_enemy:config roster set from storage gosh_enemy:state scenes.test_b.members
execute if score @s gosh.en.scene matches 3 run data modify storage gosh_enemy:config roster set from storage gosh_enemy:state field.members
execute if data storage gosh_enemy:config roster[0] run function gosh_enemy:internal/combat/find
data remove storage gosh_enemy:config roster
data remove storage gosh_enemy:config uuid
