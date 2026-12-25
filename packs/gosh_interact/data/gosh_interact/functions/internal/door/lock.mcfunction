# 原木门保留可开合，门后仅封住已核对的四格净空。
execute unless block -19 -12 -442 minecraft:dark_oak_door run return 0
execute unless block -19 -12 -441 minecraft:dark_oak_door run return 0
execute if block -20 -12 -442 minecraft:dark_oak_planks if block -20 -11 -442 minecraft:dark_oak_planks if block -20 -12 -441 minecraft:dark_oak_planks if block -20 -11 -441 minecraft:dark_oak_planks run return 0
fill -20 -12 -442 -20 -11 -441 minecraft:dark_oak_planks replace minecraft:air
