# 两箱位于同一区块。只覆盖物品栏，保留箱体和模板。模板空了或任一箱被替换时跳过。
execute unless block 33 2 -445 minecraft:chest[type=single] run return 0
execute unless block 33 3 -446 minecraft:chest[type=single] run return 0
execute unless data block 33 2 -445 Items[0] run return 0
execute if data block 33 3 -446 LootTable run return 0

# 只在副本上标记两件彩蛋。先确认列表里有匹配项，避免 NBT 路径在模板换物品后新建条目。
data modify storage gosh_chapter:work cache_items set from block 33 2 -445 Items
execute if data storage gosh_chapter:work cache_items[{id:"tacz:modern_kinetic_gun",tag:{GunId:"tacz:spas_12"}}] run data modify storage gosh_chapter:work cache_items[{id:"tacz:modern_kinetic_gun",tag:{GunId:"tacz:spas_12"}}].tag.gosh_s1_cache set value 1b
execute if data storage gosh_chapter:work cache_items[{id:"tacz:ammo_box",tag:{Level:1,AmmoId:"tacz:12g"}}] run data modify storage gosh_chapter:work cache_items[{id:"tacz:ammo_box",tag:{Level:1,AmmoId:"tacz:12g"}}].tag.gosh_s1_cache set value 1b
data modify block 33 3 -446 Items set from storage gosh_chapter:work cache_items

# 按带标记的副本回读。即使目标原本就相同，也要记为本局已补。
execute store success score #cache_diff gosh.ch.tmp run data modify storage gosh_chapter:work cache_items set from block 33 3 -446 Items
data remove storage gosh_chapter:work cache_items
execute if data block 33 3 -446 Items[0] if score #cache_diff gosh.ch.tmp matches 0 run data modify storage gosh_chapter:state run.s1_cache_filled set value 1b
