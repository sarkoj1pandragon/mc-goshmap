# 清理场地与旧安全屋实体/标记（y=0 为地面站立层，y=-1 为地表方块层）
function gosh_safehouse:internal/rack/clear_blocks
kill @e[tag=gosh.safehouse.entity]
kill @e[tag=gosh.safehouse.marker]
fill ~-16 ~0 ~-12 ~16 ~12 ~18 minecraft:air
# 稳固基底（防止红沙/砂砾塌陷）
fill ~-16 ~-2 ~-12 ~16 ~-2 ~18 minecraft:smooth_sandstone
# 美西荒漠红沙地表
fill ~-16 ~-1 ~-12 ~16 ~-1 ~18 minecraft:red_sand
# 荒漠风化岩与粗泥点缀（打破大面积重复贴图）
fill ~-16 ~-1 ~-12 ~-10 ~-1 ~-8 minecraft:red_sandstone
fill ~10 ~-1 ~-12 ~16 ~-1 ~-7 minecraft:smooth_red_sandstone
fill ~-15 ~-1 ~-6 ~-12 ~-1 ~2 minecraft:sandstone
fill ~12 ~-1 ~-5 ~15 ~-1 ~3 minecraft:coarse_dirt
fill ~-9 ~-1 ~-11 ~-3 ~-1 ~-9 minecraft:coarse_dirt
fill ~3 ~-1 ~-11 ~8 ~-1 ~-9 minecraft:red_sandstone
# 旅馆前砂砾停车坪
fill ~-10 ~-1 ~4 ~10 ~-1 ~10 minecraft:gravel
fill ~-9 ~-1 ~5 ~9 ~-1 ~9 minecraft:coarse_dirt
fill ~1 ~-1 ~5 ~9 ~-1 ~9 minecraft:gray_concrete
# 车位白色标线
fill ~2 ~-1 ~5 ~2 ~-1 ~9 minecraft:white_concrete
fill ~8 ~-1 ~5 ~8 ~-1 ~9 minecraft:white_concrete
fill ~-9 ~-1 ~5 ~-9 ~-1 ~9 minecraft:polished_andesite
# 德州 66 号公路：砂砾路肩 + 深灰柏油路面 + 黄色双实线 + 白色边线
fill ~-16 ~-1 ~11 ~16 ~-1 ~11 minecraft:gravel
fill ~-16 ~-1 ~17 ~16 ~-1 ~17 minecraft:gravel
fill ~-16 ~-1 ~12 ~16 ~-1 ~16 minecraft:gray_concrete
fill ~-16 ~-1 ~13 ~16 ~-1 ~13 minecraft:black_concrete
fill ~-16 ~-1 ~15 ~16 ~-1 ~15 minecraft:black_concrete
fill ~-16 ~-1 ~14 ~16 ~-1 ~14 minecraft:yellow_concrete
# 公路白色虚线边标
fill ~-15 ~-1 ~12 ~-13 ~-1 ~12 minecraft:white_concrete
fill ~-9 ~-1 ~12 ~-7 ~-1 ~12 minecraft:white_concrete
fill ~7 ~-1 ~12 ~9 ~-1 ~12 minecraft:white_concrete
fill ~13 ~-1 ~12 ~15 ~-1 ~12 minecraft:white_concrete
fill ~-15 ~-1 ~16 ~-13 ~-1 ~16 minecraft:white_concrete
fill ~-9 ~-1 ~16 ~-7 ~-1 ~16 minecraft:white_concrete
fill ~-3 ~-1 ~16 ~-1 ~-1 ~16 minecraft:white_concrete
fill ~3 ~-1 ~16 ~5 ~-1 ~16 minecraft:white_concrete
fill ~9 ~-1 ~16 ~11 ~-1 ~16 minecraft:white_concrete
fill ~13 ~-1 ~16 ~15 ~-1 ~16 minecraft:white_concrete
# 公路防撞金属护栏（两侧保留中间出入车道）
fill ~-16 ~0 ~11 ~-8 ~0 ~11 minecraft:iron_bars
setblock ~-15 ~0 ~11 minecraft:deepslate_brick_wall
setblock ~-11 ~0 ~11 minecraft:deepslate_brick_wall
setblock ~-8 ~0 ~11 minecraft:deepslate_brick_wall
fill ~8 ~0 ~11 ~16 ~0 ~11 minecraft:iron_bars
setblock ~8 ~0 ~11 minecraft:deepslate_brick_wall
setblock ~12 ~0 ~11 minecraft:deepslate_brick_wall
setblock ~15 ~0 ~11 minecraft:deepslate_brick_wall
fill ~-16 ~0 ~17 ~16 ~0 ~17 minecraft:iron_bars
setblock ~-12 ~0 ~17 minecraft:deepslate_brick_wall
setblock ~-4 ~0 ~17 minecraft:deepslate_brick_wall
setblock ~4 ~0 ~17 minecraft:deepslate_brick_wall
setblock ~12 ~0 ~17 minecraft:deepslate_brick_wall
# 荒漠枯萎灌木与仙人掌
setblock ~-13 ~-1 ~-9 minecraft:red_sand
setblock ~-13 ~0 ~-9 minecraft:cactus
setblock ~-13 ~1 ~-9 minecraft:cactus
setblock ~-13 ~2 ~-9 minecraft:cactus
setblock ~13 ~-1 ~-9 minecraft:red_sand
setblock ~13 ~0 ~-9 minecraft:cactus
setblock ~13 ~1 ~-9 minecraft:cactus
setblock ~14 ~-1 ~2 minecraft:red_sand
setblock ~14 ~0 ~2 minecraft:cactus
setblock ~14 ~1 ~2 minecraft:cactus
setblock ~14 ~2 ~2 minecraft:cactus
setblock ~-14 ~0 ~-2 minecraft:dead_bush
setblock ~-12 ~0 ~-11 minecraft:dead_bush
setblock ~-15 ~0 ~5 minecraft:dead_bush
setblock ~12 ~0 ~-11 minecraft:dead_bush
setblock ~15 ~0 ~6 minecraft:dead_bush
setblock ~-2 ~0 ~-10 minecraft:dead_bush
setblock ~5 ~0 ~-9 minecraft:dead_bush
