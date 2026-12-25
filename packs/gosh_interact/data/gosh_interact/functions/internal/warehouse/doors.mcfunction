# 每次只修正不符合本轮状态的门。卷帘由下至上逐段打开。
execute if loaded 372 0 -26 if data storage gosh_interact:work task.warehouse{west:1b} run function gosh_interact:internal/warehouse/door/west_open
execute if loaded 372 0 -26 unless data storage gosh_interact:work task.warehouse{west:1b} run function gosh_interact:internal/warehouse/door/west_shut
execute if loaded 428 0 -33 if loaded 428 0 -32 run function gosh_interact:internal/warehouse/door/east_shut
execute if loaded 395 0 -20 if loaded 405 0 -20 run function gosh_interact:internal/warehouse/door/shutter
execute if loaded 399 0 -108 unless data storage gosh_interact:work task{ledger_verified:1b} if loaded 401 0 -108 run function gosh_interact:internal/warehouse/door/rear_shut
execute if loaded 399 0 -108 if data storage gosh_interact:work task{ledger_verified:1b} if loaded 401 0 -108 run function gosh_interact:internal/warehouse/door/rear_open
execute if loaded 398 0 -89 if loaded 402 0 -89 unless data storage gosh_interact:work task.warehouse{breached:1b} run function gosh_interact:internal/warehouse/door/blast_shut
execute if loaded 398 0 -89 if loaded 402 0 -89 if data storage gosh_interact:work task.warehouse{breached:1b} if block 398 0 -89 minecraft:iron_block run fill 398 0 -89 402 2 -88 minecraft:air
