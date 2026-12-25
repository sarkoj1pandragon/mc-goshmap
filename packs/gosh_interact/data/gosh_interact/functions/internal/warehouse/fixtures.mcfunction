# 只还原确实挡住交互的工作标记，保留 CP-40 补给箱。
execute if loaded 365 0 -2 if block 365 -1 -2 minecraft:yellow_wool if block 365 0 -2 minecraft:dark_oak_sign run setblock 365 0 -2 minecraft:air
execute if loaded 365 0 -2 if block 365 -1 -2 minecraft:yellow_wool if block 365 0 -2 minecraft:air run setblock 365 -1 -2 minecraft:cracked_stone_bricks
execute if loaded 371 0 -24 if block 371 -1 -24 minecraft:yellow_wool if block 371 0 -24 minecraft:dark_oak_sign run setblock 371 0 -24 minecraft:air
execute if loaded 371 0 -24 if block 371 -1 -24 minecraft:yellow_wool if block 371 0 -24 minecraft:air run setblock 371 -1 -24 minecraft:gravel
execute if loaded 393 0 -19 if block 393 -1 -19 minecraft:yellow_wool if block 393 0 -19 minecraft:dark_oak_sign run setblock 393 0 -19 minecraft:air
execute if loaded 393 0 -19 if block 393 -1 -19 minecraft:yellow_wool if block 393 0 -19 minecraft:air run setblock 393 -1 -19 minecraft:cracked_stone_bricks
execute if loaded 400 0 -87 if block 400 -1 -87 minecraft:yellow_wool if block 400 0 -87 minecraft:dark_oak_sign run setblock 400 0 -87 minecraft:air
execute if loaded 400 0 -87 if block 400 -1 -87 minecraft:yellow_wool if block 400 0 -87 minecraft:air run setblock 400 -1 -87 minecraft:deepslate_tiles
execute if loaded 400 0 -101 if block 400 -1 -101 minecraft:yellow_wool if block 400 0 -101 minecraft:dark_oak_sign run setblock 400 0 -101 minecraft:air
execute if loaded 400 0 -101 if block 400 -1 -101 minecraft:yellow_wool if block 400 0 -101 minecraft:air run setblock 400 -1 -101 minecraft:deepslate_tiles
execute if loaded 401 0 -124 if block 401 -1 -124 minecraft:blue_wool if block 401 0 -124 minecraft:dark_oak_sign run setblock 401 0 -124 minecraft:air
execute if loaded 401 0 -124 if block 401 -1 -124 minecraft:blue_wool if block 401 0 -124 minecraft:air run setblock 401 -1 -124 minecraft:coarse_dirt
execute if loaded 365 0 -2 if block 365 0 -2 minecraft:air run setblock 365 0 -2 minecraft:iron_block
# 首次补回铜箱会通知紧邻的灯。先熄灯，安装后由同一次供电同步点亮，避免延时熄灭。
execute if loaded 365 1 -2 if block 365 1 -2 minecraft:air if block 365 2 -2 minecraft:redstone_lamp[lit=true] run setblock 365 2 -2 minecraft:redstone_lamp[lit=false]
execute if loaded 365 1 -2 if block 365 1 -2 minecraft:air run setblock 365 1 -2 minecraft:waxed_exposed_cut_copper
execute if loaded 400 0 -101 if block 400 0 -101 minecraft:air run setblock 400 0 -101 refurbished_furniture:dark_oak_desk[facing=south,left=true,right=true]
