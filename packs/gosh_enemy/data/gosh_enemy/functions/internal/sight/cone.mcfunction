# 执行位置与敌人脚部的距离是两个水平方向单位向量之差，阈值 = 2 sin(总视角 / 4)，留少量浮点余量。
# 常态 120°，搜索 150°，战斗 180°。
execute if entity @s[distance=..1.0001] run scoreboard players set #cone gosh.en.tmp 1
execute if score #cone gosh.en.tmp matches 1 run return 0
execute if data storage gosh_enemy:state field.alert{phase:"search"} if entity @s[distance=..1.21762] run scoreboard players set #cone gosh.en.tmp 1
execute if data storage gosh_enemy:state field.alert{phase:"combat"} if entity @s[distance=..1.4143] run scoreboard players set #cone gosh.en.tmp 1
