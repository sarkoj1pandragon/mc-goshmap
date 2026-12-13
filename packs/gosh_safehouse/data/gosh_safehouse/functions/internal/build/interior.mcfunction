# 汽车旅馆 204 室室内地面与地毯
fill ~-6 ~-1 ~-5 ~6 ~-1 ~2 minecraft:spruce_planks
fill ~-6 ~-1 ~-5 ~-3 ~-1 ~-2 minecraft:polished_andesite
fill ~-2 ~0 ~-2 ~2 ~0 ~1 minecraft:gray_carpet
fill ~-1 ~0 ~-1 ~1 ~0 ~0 minecraft:brown_carpet
# 西北角：破旧旅馆独立卫生间隔断
fill ~-3 ~0 ~-5 ~-3 ~3 ~-2 minecraft:light_gray_terracotta
fill ~-6 ~0 ~-2 ~-4 ~3 ~-2 minecraft:light_gray_terracotta
setblock ~-4 ~0 ~-2 minecraft:spruce_door[facing=south,half=lower,hinge=left,open=false]
setblock ~-4 ~1 ~-2 minecraft:spruce_door[facing=south,half=upper,hinge=left,open=false]
setblock ~-6 ~0 ~-5 minecraft:cauldron
setblock ~-6 ~1 ~-5 minecraft:tripwire_hook[facing=south]
setblock ~-6 ~2 ~-5 minecraft:light_gray_stained_glass_pane
setblock ~-4 ~0 ~-5 minecraft:quartz_stairs[facing=north,half=bottom]
# 北侧中心：悬赏简报工作台 +《悬赏档案 #01》讲台 + 台灯 + 旧电视
setblock ~-1 ~0 ~-5 minecraft:dark_oak_stairs[facing=east,half=top]
setblock ~0 ~0 ~-5 minecraft:lectern[facing=south,has_book=true]
setblock ~1 ~0 ~-5 minecraft:dark_oak_stairs[facing=west,half=top]
setblock ~-1 ~1 ~-5 minecraft:lantern
setblock ~1 ~1 ~-5 minecraft:flower_pot
setblock ~0 ~0 ~-4 minecraft:spruce_stairs[facing=north,half=bottom]
# 复古小电视（简报桌右侧）
setblock ~2 ~0 ~-5 minecraft:barrel[facing=south]
setblock ~2 ~1 ~-5 minecraft:black_concrete
setblock ~2 ~2 ~-5 minecraft:lever[face=floor,facing=south]
# 西南角：旧式双人旅馆床 + 床头柜台灯
setblock ~-6 ~0 ~0 minecraft:red_bed[facing=west,part=head]
setblock ~-5 ~0 ~0 minecraft:red_bed[facing=west,part=foot]
setblock ~-6 ~0 ~1 minecraft:red_bed[facing=west,part=head]
setblock ~-5 ~0 ~1 minecraft:red_bed[facing=west,part=foot]
setblock ~-6 ~0 ~-1 minecraft:barrel[facing=east]
setblock ~-6 ~1 ~-1 minecraft:lantern
# 东墙：战术武器选配墙（5x2 TaCZ 发光挂板展示位）
fill ~6 ~0 ~-4 ~6 ~3 ~1 minecraft:polished_deepslate
fill ~6 ~0 ~-4 ~6 ~0 ~1 minecraft:deepslate_tiles
setblock ~6 ~3 ~-4 minecraft:sea_lantern
setblock ~6 ~3 ~1 minecraft:sea_lantern
setblock ~5 ~3 ~-4 minecraft:iron_trapdoor[facing=west,half=top,open=false]
setblock ~5 ~3 ~-3 minecraft:iron_trapdoor[facing=west,half=top,open=false]
setblock ~5 ~3 ~-2 minecraft:iron_trapdoor[facing=west,half=top,open=false]
setblock ~5 ~3 ~-1 minecraft:iron_trapdoor[facing=west,half=top,open=false]
setblock ~5 ~3 ~0 minecraft:iron_trapdoor[facing=west,half=top,open=false]
# 东南角：弹药与急救包补给桌 + 无线电对讲机
setblock ~3 ~0 ~1 minecraft:barrel[facing=up]
setblock ~4 ~0 ~1 minecraft:chest[facing=north]
setblock ~5 ~0 ~1 minecraft:dark_oak_slab[type=top]
setblock ~5 ~1 ~1 minecraft:note_block
setblock ~5 ~2 ~1 minecraft:iron_bars
setblock ~3 ~1 ~1 minecraft:red_carpet
# 门口衣帽架 / 垃圾桶细节
setblock ~-2 ~0 ~2 minecraft:cauldron
setblock ~2 ~0 ~2 minecraft:spruce_fence
setblock ~2 ~1 ~2 minecraft:spruce_fence
setblock ~2 ~2 ~2 minecraft:skeleton_skull
function gosh_safehouse:internal/build/furnish
