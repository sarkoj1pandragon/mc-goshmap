# 旧存档的东装卸口低了一格，补齐月台门槛和上楣。门只允许清洁工短暂开启。
execute if loaded 436 0 -32 if block 436 0 -32 minecraft:dark_oak_sign if data block 436 0 -32 {front_text:{messages:['{"text":"RS-09 清洁工"}','{"text":"2B · stage 40"}']}} run data modify block 436 0 -32 front_text.messages[1] set value '{"text":"CP-30 · 入场"}'
execute if block 428 0 -33 minecraft:iron_door[half=lower] run fill 428 0 -33 428 1 -33 minecraft:air replace minecraft:iron_door
execute if block 428 0 -33 minecraft:air run setblock 428 0 -33 minecraft:deepslate_bricks
execute if block 428 3 -33 minecraft:air run setblock 428 3 -33 minecraft:cyan_terracotta
execute if block 428 0 -32 minecraft:iron_door[half=lower] run fill 428 0 -32 428 1 -32 minecraft:air replace minecraft:iron_door
execute if block 428 0 -32 minecraft:air run setblock 428 0 -32 minecraft:deepslate_bricks
execute if block 428 3 -32 minecraft:air run setblock 428 3 -32 minecraft:waxed_weathered_cut_copper
execute if data storage gosh_interact:work task{playable:1b,scene:"s2",bleach_doors:{east:1b}} run function gosh_interact:internal/warehouse/door/east_open
execute unless data storage gosh_interact:work task{playable:1b,scene:"s2",bleach_doors:{east:1b}} run function gosh_interact:internal/warehouse/door/east_shut
