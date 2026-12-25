# 保留原门、门框和通道，只拆本包的封板。玩家提前关过门时也将两扇重新推开。
fill -20 -12 -442 -20 -11 -441 minecraft:air replace minecraft:dark_oak_planks
execute if block -19 -12 -442 minecraft:dark_oak_door[open=false] run setblock -19 -12 -442 minecraft:dark_oak_door[facing=east,half=lower,hinge=left,open=true]
execute if block -19 -12 -441 minecraft:dark_oak_door[open=false] run setblock -19 -12 -441 minecraft:dark_oak_door[facing=east,half=lower,hinge=right,open=true]
function gosh_interact:internal/door/check
