# 汽车旅馆 204 室主体轮廓（15x10 外壳，风化陶瓦 + 平滑砂岩 + 锈铜波纹屋顶）
# 前廊水泥人行道
fill ~-8 ~-1 ~3 ~8 ~-1 ~4 minecraft:smooth_stone
fill ~-7 ~-1 ~4 ~7 ~-1 ~4 minecraft:light_gray_concrete
# 下半墙风化红砂岩/棕陶瓦基座（y=0）
fill ~-7 ~0 ~-6 ~7 ~0 ~3 minecraft:brown_terracotta hollow
fill ~-6 ~0 ~-5 ~6 ~0 ~2 minecraft:air
# 中层墙体风化淡褐/砖红陶瓦（y=1..3）
fill ~-7 ~1 ~-6 ~7 ~3 ~3 minecraft:terracotta hollow
fill ~-6 ~1 ~-5 ~6 ~3 ~2 minecraft:air
# 外立面浅灰/白色风化装饰横带（打破单调）
fill ~-6 ~2 ~3 ~6 ~2 ~3 minecraft:light_gray_terracotta
fill ~-6 ~2 ~-6 ~6 ~2 ~-6 minecraft:light_gray_terracotta
fill ~-7 ~2 ~-5 ~-7 ~2 ~2 minecraft:light_gray_terracotta
fill ~7 ~2 ~-5 ~7 ~2 ~2 minecraft:light_gray_terracotta
# 四角平滑砂岩柱
fill ~-7 ~0 ~-6 ~-7 ~4 ~-6 minecraft:smooth_sandstone
fill ~7 ~0 ~-6 ~7 ~4 ~-6 minecraft:smooth_sandstone
fill ~-7 ~0 ~3 ~-7 ~4 ~3 minecraft:smooth_sandstone
fill ~7 ~0 ~3 ~7 ~4 ~3 minecraft:smooth_sandstone
# 顶部檐口压顶（y=4）
fill ~-7 ~4 ~-6 ~7 ~4 ~3 minecraft:red_terracotta hollow
fill ~-6 ~4 ~-5 ~6 ~4 ~2 minecraft:air
fill ~-7 ~4 ~3 ~7 ~4 ~3 minecraft:exposed_copper
# 室内天花板（y=4，带两处暖黄顶灯位）
fill ~-6 ~4 ~-5 ~6 ~4 ~2 minecraft:smooth_sandstone_slab[type=top]
setblock ~-2 ~4 ~-1 minecraft:ochre_froglight
setblock ~3 ~4 ~-2 minecraft:ochre_froglight
setblock ~-5 ~4 ~-4 minecraft:lantern[hanging=true]
# 波纹金属屋顶（y=5：锈铜台阶与深板岩瓦台阶交替）
fill ~-7 ~5 ~-6 ~7 ~5 ~3 minecraft:deepslate_tile_slab[type=bottom]
fill ~-6 ~5 ~-5 ~6 ~5 ~-5 minecraft:oxidized_cut_copper_slab[type=bottom]
fill ~-6 ~5 ~-3 ~6 ~5 ~-3 minecraft:oxidized_cut_copper_slab[type=bottom]
fill ~-6 ~5 ~-1 ~6 ~5 ~-1 minecraft:oxidized_cut_copper_slab[type=bottom]
fill ~-6 ~5 ~1 ~6 ~5 ~1 minecraft:oxidized_cut_copper_slab[type=bottom]
# 屋顶四周低矮女儿墙
fill ~-7 ~5 ~-6 ~7 ~5 ~-6 minecraft:red_sandstone_wall
fill ~-7 ~5 ~-6 ~-7 ~5 ~3 minecraft:red_sandstone_wall
fill ~7 ~5 ~-6 ~7 ~5 ~3 minecraft:red_sandstone_wall
# 屋顶旧式中央空调外机 + 无线电天线
fill ~-5 ~5 ~-4 ~-3 ~6 ~-2 minecraft:exposed_copper
setblock ~-4 ~6 ~-3 minecraft:iron_block
setblock ~-4 ~7 ~-3 minecraft:iron_trapdoor[open=false]
setblock ~-5 ~6 ~-3 minecraft:iron_trapdoor[facing=west,open=true]
setblock ~-3 ~6 ~-3 minecraft:iron_trapdoor[facing=east,open=true]
setblock ~5 ~5 ~-4 minecraft:deepslate_tiles
setblock ~5 ~6 ~-4 minecraft:iron_bars
setblock ~5 ~7 ~-4 minecraft:iron_bars
setblock ~5 ~8 ~-4 minecraft:lightning_rod[facing=up]
# 前廊挑出遮阳雨棚 + 褪色青/品红霓虹灯箱横条
fill ~-8 ~4 ~4 ~8 ~4 ~5 minecraft:deepslate_tile_slab[type=top]
fill ~-7 ~4 ~4 ~7 ~4 ~4 minecraft:oxidized_cut_copper_slab[type=top]
# 霓虹发光檐带（青色 + 品红 + 暖黄，无需光影即可在黄昏/夜晚醒目）
fill ~-6 ~5 ~4 ~-2 ~5 ~4 minecraft:sea_lantern
fill ~-6 ~5 ~5 ~-2 ~5 ~5 minecraft:cyan_stained_glass_pane
fill ~-1 ~5 ~4 ~1 ~5 ~4 minecraft:ochre_froglight
fill ~-1 ~5 ~5 ~1 ~5 ~5 minecraft:yellow_stained_glass_pane
fill ~2 ~5 ~4 ~6 ~5 ~4 minecraft:shroomlight
fill ~2 ~5 ~5 ~6 ~5 ~5 minecraft:magenta_stained_glass_pane
setblock ~-7 ~5 ~4 minecraft:exposed_copper
setblock ~7 ~5 ~4 minecraft:exposed_copper
# 雨棚锈铁立柱与走廊暖黄吊灯
fill ~-7 ~0 ~5 ~-7 ~3 ~5 minecraft:iron_bars
setblock ~-7 ~0 ~5 minecraft:deepslate_brick_wall
fill ~-2 ~0 ~5 ~-2 ~3 ~5 minecraft:iron_bars
setblock ~-2 ~0 ~5 minecraft:deepslate_brick_wall
fill ~2 ~0 ~5 ~2 ~3 ~5 minecraft:iron_bars
setblock ~2 ~0 ~5 minecraft:deepslate_brick_wall
fill ~7 ~0 ~5 ~7 ~3 ~5 minecraft:iron_bars
setblock ~7 ~0 ~5 minecraft:deepslate_brick_wall
setblock ~-4 ~3 ~4 minecraft:lantern[hanging=true]
setblock ~4 ~3 ~4 minecraft:lantern[hanging=true]
# 204 室前门（深色橡木门）
setblock ~0 ~0 ~3 minecraft:dark_oak_door[facing=north,half=lower,hinge=left,open=false]
setblock ~0 ~1 ~3 minecraft:dark_oak_door[facing=north,half=upper,hinge=left,open=false]
setblock ~-1 ~1 ~4 minecraft:stone_button[face=wall,facing=south]
# 正面左右百叶窗（遮光玻璃 + 云杉木活板门百叶 + 砂岩窗台）
fill ~-5 ~1 ~3 ~-3 ~2 ~3 minecraft:tinted_glass
fill ~-5 ~0 ~4 ~-3 ~0 ~4 minecraft:smooth_sandstone_stairs[facing=north,half=top]
setblock ~-5 ~2 ~2 minecraft:spruce_trapdoor[facing=north,half=top,open=true]
setblock ~-4 ~2 ~2 minecraft:spruce_trapdoor[facing=north,half=top,open=true]
setblock ~-3 ~2 ~2 minecraft:spruce_trapdoor[facing=north,half=top,open=true]
fill ~3 ~1 ~3 ~5 ~2 ~3 minecraft:tinted_glass
fill ~3 ~0 ~4 ~5 ~0 ~4 minecraft:smooth_sandstone_stairs[facing=north,half=top]
setblock ~3 ~2 ~2 minecraft:spruce_trapdoor[facing=north,half=top,open=true]
setblock ~4 ~2 ~2 minecraft:spruce_trapdoor[facing=north,half=top,open=true]
setblock ~5 ~2 ~2 minecraft:spruce_trapdoor[facing=north,half=top,open=true]
# 后墙防盗高窗
fill ~-1 ~2 ~-6 ~1 ~2 ~-6 minecraft:tinted_glass
fill ~-1 ~2 ~-7 ~1 ~2 ~-7 minecraft:iron_bars
