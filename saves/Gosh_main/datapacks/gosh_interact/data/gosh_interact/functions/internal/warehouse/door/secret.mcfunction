# 只对准玩家铺好的框架门，从门下供电。两半的伪装方块实体始终原样保留。
execute unless data storage gosh_interact:work task{playable:1b,scene:"s2",bleach_doors:{secret:1b}} if block 411 -1 -83 minecraft:redstone_block run setblock 411 -1 -83 minecraft:polished_deepslate
execute unless data storage gosh_interact:work task{playable:1b,scene:"s2",bleach_doors:{secret:1b}} run return 0
execute if block 411 0 -83 framedblocks:framed_iron_door[half=lower] if block 411 1 -83 framedblocks:framed_iron_door[half=upper] if block 411 -1 -83 minecraft:polished_deepslate run setblock 411 -1 -83 minecraft:redstone_block
