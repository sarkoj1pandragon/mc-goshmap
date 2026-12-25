# 只处理原有的北门右扇。单改下半扇会从仍关闭的上半扇重新继承门状态。
execute unless block 360 0 -6 minecraft:spruce_door[facing=north,half=lower,hinge=right,open=false,powered=false] run return 0
execute unless block 360 1 -6 minecraft:spruce_door[facing=north,half=upper,hinge=right,open=false,powered=false] run return 0
fill 360 0 -6 360 1 -6 minecraft:air replace minecraft:spruce_door
setblock 360 0 -6 minecraft:spruce_door[facing=north,half=lower,hinge=right,open=true,powered=false] keep
setblock 360 1 -6 minecraft:spruce_door[facing=north,half=upper,hinge=right,open=true,powered=false] keep
execute if block 360 0 -6 minecraft:spruce_door[open=true] if block 360 1 -6 minecraft:spruce_door[open=true] run playsound minecraft:block.wooden_door.open block @a[distance=..16] ~ ~ ~ 0.8 1
