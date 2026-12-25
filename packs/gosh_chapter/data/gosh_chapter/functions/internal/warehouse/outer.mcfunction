execute if data storage gosh_chapter:state run.facts.warehouse.front_alarm if score #scan gosh.ch.tmp matches 0 run function gosh_chapter:internal/warehouse/force
execute if data storage gosh_chapter:state run.facts.warehouse.rolling run function gosh_chapter:internal/warehouse/roll
execute if data storage gosh_chapter:state run.facts.warehouse.reset if score #scan gosh.ch.tmp matches 0 run function gosh_chapter:internal/warehouse/electrician
execute if data storage gosh_chapter:state run.facts.warehouse{west:1b} if entity @s[x=371,y=0,z=-26,dx=4,dy=2,dz=1] if block 372 0 -26 minecraft:iron_door[open=true] run function gosh_chapter:internal/warehouse/cross_west
execute unless entity @s[x=371,y=0,z=-26,dx=4,dy=2,dz=1] run data remove storage gosh_chapter:state run.facts.warehouse.west_threshold
execute if data storage gosh_chapter:state run.facts.warehouse{front:1b} if entity @s[x=395,y=0,z=-23,dx=10,dy=3,dz=4] if block 400 0 -20 minecraft:air run function gosh_chapter:internal/warehouse/cross_front
execute unless entity @s[x=395,y=0,z=-23,dx=10,dy=3,dz=4] run data remove storage gosh_chapter:state run.facts.warehouse.front_threshold
