execute in minecraft:overworld if entity @e[tag=gosh.safehouse.anchor] at @e[tag=gosh.safehouse.anchor,limit=1] run function gosh_safehouse:internal/install
execute in minecraft:overworld unless entity @e[tag=gosh.safehouse.anchor] run tellraw @s [{"text":"[GOSH 安全屋] 找不到安全屋锚点，请先执行 /function gosh_safehouse:api/install_origin。","color":"red"}]
