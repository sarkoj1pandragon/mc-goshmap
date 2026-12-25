execute unless loaded 398 0 -89 run return 0
execute unless loaded 402 0 -88 run return 0
fill 398 0 -89 402 2 -88 minecraft:air replace minecraft:iron_door
fill 398 0 -89 402 2 -88 minecraft:air replace minecraft:iron_block
execute unless block 398 0 -89 minecraft:air run return 0
execute unless block 398 0 -88 minecraft:air run return 0
execute unless block 398 1 -89 minecraft:air run return 0
execute unless block 398 1 -88 minecraft:air run return 0
execute unless block 398 2 -89 minecraft:air run return 0
execute unless block 398 2 -88 minecraft:air run return 0
execute unless block 399 0 -89 minecraft:air run return 0
execute unless block 399 0 -88 minecraft:air run return 0
execute unless block 399 1 -89 minecraft:air run return 0
execute unless block 399 1 -88 minecraft:air run return 0
execute unless block 399 2 -89 minecraft:air run return 0
execute unless block 399 2 -88 minecraft:air run return 0
execute unless block 400 0 -89 minecraft:air run return 0
execute unless block 400 0 -88 minecraft:air run return 0
execute unless block 400 1 -89 minecraft:air run return 0
execute unless block 400 1 -88 minecraft:air run return 0
execute unless block 400 2 -89 minecraft:air run return 0
execute unless block 400 2 -88 minecraft:air run return 0
execute unless block 401 0 -89 minecraft:air run return 0
execute unless block 401 0 -88 minecraft:air run return 0
execute unless block 401 1 -89 minecraft:air run return 0
execute unless block 401 1 -88 minecraft:air run return 0
execute unless block 401 2 -89 minecraft:air run return 0
execute unless block 401 2 -88 minecraft:air run return 0
execute unless block 402 0 -89 minecraft:air run return 0
execute unless block 402 0 -88 minecraft:air run return 0
execute unless block 402 1 -89 minecraft:air run return 0
execute unless block 402 1 -88 minecraft:air run return 0
execute unless block 402 2 -89 minecraft:air run return 0
execute unless block 402 2 -88 minecraft:air run return 0
data modify storage gosh_protocol:call result set value {ok:1b}
playsound minecraft:entity.generic.explode block @s 400.5 1 -87.5 0.85 0.9
particle minecraft:explosion_emitter 400.5 1 -87.5 0 0 0 0 1 force @s
particle minecraft:campfire_cosy_smoke 400.5 1 -87.5 1 0.4 0.4 0.04 20 force @s
execute positioned 400.5 1 -87.5 if entity @s[distance=..4] run damage @s 8 minecraft:explosion
