# 由已加载的锚点以对齐后的坐标执行，先对齐锚点并补齐容器锁与讲台成书，随后由 v2_to_v3 完成门牌校正与挂板切换。
execute align xyz run tp @s ~ ~ ~
kill @e[type=minecraft:item_frame,tag=gosh.safehouse.decor,distance=..10]
kill @e[type=minecraft:item_frame,tag=gosh.safehouse.rack,distance=..10]
kill @e[type=minecraft:interaction,tag=gosh.safehouse.ui.loadout,distance=..10]
kill @e[type=minecraft:interaction,tag=gosh.safehouse.ui.supply,distance=..10]
kill @e[type=minecraft:text_display,tag=gosh.safehouse.supply_label,distance=..10]
function gosh_safehouse:internal/build/furnish
data modify storage gosh_safehouse:state schema_version set value 2
