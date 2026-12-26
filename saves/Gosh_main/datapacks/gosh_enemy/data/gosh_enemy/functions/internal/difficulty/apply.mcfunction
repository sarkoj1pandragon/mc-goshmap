# 在 spawn/init 写入属性前调用。只缩放带正式 actor_id 的成员；白盒测试不经过这里。
execute unless data storage gosh_enemy:work unit.actor_id run return 0
execute unless data storage gosh_enemy:runtime difficulty run return 0
scoreboard players set #difficultyHp gosh.en.tmp 100
scoreboard players set #difficultySpeed gosh.en.tmp 100
execute if data storage gosh_enemy:runtime difficulty.hp_pct store result score #difficultyHp gosh.en.tmp run data get storage gosh_enemy:runtime difficulty.hp_pct 1
execute if data storage gosh_enemy:runtime difficulty.speed_pct store result score #difficultySpeed gosh.en.tmp run data get storage gosh_enemy:runtime difficulty.speed_pct 1
scoreboard players set #hundred gosh.en.tmp 100
scoreboard players operation #hp gosh.en.tmp *= #difficultyHp gosh.en.tmp
scoreboard players add #hp gosh.en.tmp 50
scoreboard players operation #hp gosh.en.tmp /= #hundred gosh.en.tmp
scoreboard players operation #speed gosh.en.tmp *= #difficultySpeed gosh.en.tmp
scoreboard players add #speed gosh.en.tmp 50
scoreboard players operation #speed gosh.en.tmp /= #hundred gosh.en.tmp
