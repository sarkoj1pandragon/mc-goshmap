function gosh_safehouse:internal/ui/read_tier
execute if data storage gosh_safehouse:work tier{ok:1b,locked:0b} run function gosh_safehouse:internal/ui/show_difficulty
execute if data storage gosh_safehouse:work tier{ok:1b,locked:1b} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"补给难度已锁定。","color":"gray"}]
execute unless data storage gosh_safehouse:work tier{ok:1b} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"补给难度查询异常。","color":"red"}]
data remove storage gosh_safehouse:work tier
