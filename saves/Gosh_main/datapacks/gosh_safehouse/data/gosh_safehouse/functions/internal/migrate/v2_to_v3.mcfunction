# 升级 204 室至 schema_version 3：校正门牌与路边霓虹标牌位置，并将东墙展示框切换为 5x2 TaCZ 发光挂板。
execute align xyz run tp @s ~ ~ ~
kill @e[type=minecraft:item_frame,tag=gosh.safehouse.decor,distance=..10]
kill @e[type=minecraft:item_frame,tag=gosh.safehouse.rack,distance=..10]
kill @e[type=minecraft:text_display,tag=gosh.safehouse.label,distance=..24]
kill @e[type=minecraft:interaction,tag=gosh.safehouse.ui.loadout,distance=..10]
kill @e[type=minecraft:interaction,tag=gosh.safehouse.ui.supply,distance=..10]
setblock ~5 ~3 ~-4 minecraft:iron_trapdoor[facing=west,half=top,open=false]
function gosh_safehouse:internal/build/labels
function gosh_safehouse:internal/build/rack
data modify storage gosh_safehouse:state schema_version set value 3
