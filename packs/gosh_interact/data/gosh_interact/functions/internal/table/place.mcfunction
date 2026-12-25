# 只处理这张桌子原有的定位标记。
execute if block 0 -12 -445 minecraft:yellow_wool if block 0 -11 -445 minecraft:dark_oak_sign run setblock 0 -11 -445 minecraft:air
execute if block 0 -12 -445 minecraft:yellow_wool if block 0 -11 -445 minecraft:air run setblock 0 -12 -445 refurbished_furniture:spruce_table[east=true,north=true,south=false,west=true]
execute unless block 0 -12 -445 refurbished_furniture:spruce_table run return 0
execute unless entity @e[type=minecraft:interaction,tag=gosh.it.table,distance=..0.2] run summon minecraft:interaction ~ ~ ~ {Tags:["gosh.it.table","gosh.it.desk"],width:1.55f,height:0.65f,response:1b,Invulnerable:1b}
execute unless entity @e[type=minecraft:text_display,tag=gosh.it.desk,distance=..1] run summon minecraft:text_display ~ ~0.78 ~ {Tags:["gosh.it.desk"],alignment:"center",billboard:"center",shadow:1b,view_range:0.26f,text:'{"text":"先解决怀特","color":"gray"}'}
execute if data storage gosh_interact:work task{card_eligible:1b} unless entity @e[type=minecraft:item_display,tag=gosh.it.desk,distance=..1] run summon minecraft:item_display ~ ~0.23 ~ {Tags:["gosh.it.desk"],billboard:"vertical",item:{id:"minecraft:paper",Count:1b},item_display:"fixed",view_range:0.45f}
execute unless data storage gosh_interact:work task{card_eligible:1b} run kill @e[type=minecraft:item_display,tag=gosh.it.desk,distance=..1]
execute as @e[type=minecraft:text_display,tag=gosh.it.desk,distance=..1,limit=1] run function gosh_interact:internal/table/label
