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
data merge block ~0 ~0 ~-5 {Book:{id:"minecraft:written_book",Count:1b,tag:{title:"悬赏档案 #01",author:"线人",resolved:1b,pages:['{"text": "悬赏档案 #01\\n", "color": "dark_red", "bold": true, "extra": [{"text": "━━━━━━━━━━━━━━\\n", "color": "dark_gray", "bold": false}, {"text": "代号：", "color": "gray", "bold": false}, {"text": "白领（接头人）\\n", "color": "black", "bold": true}, {"text": "外貌：", "color": "gray", "bold": false}, {"text": "笔挺西装、鲜明领带\\n", "color": "black", "bold": false}, {"text": "地点：", "color": "gray", "bold": false}, {"text": "66 号荒漠加油站\\n\\n", "color": "black", "bold": false}, {"text": "目标正在后屋交易。\\n干掉他，拿走货仓门禁卡。", "color": "dark_gray", "bold": false}]}','{"text": "战术简报\\n", "color": "gold", "bold": true, "extra": [{"text": "━━━━━━━━━━━━━━\\n", "color": "dark_gray", "bold": false}, {"text": "1. 公路对面有巨型广告牌，适合高点消音狙击。\\n\\n", "color": "black", "bold": false}, {"text": "2. 无消音开火会惊动全区，立刻拉响警报并引来增援。\\n\\n", "color": "black", "bold": false}, {"text": "3. 货仓外围有配电箱，先断电可削弱后续增援。", "color": "black", "bold": false}]}','{"text": "出击步骤\\n", "color": "dark_aqua", "bold": true, "extra": [{"text": "━━━━━━━━━━━━━━\\n", "color": "dark_gray", "bold": false}, {"text": "· 东墙武器架：整备主副武器\\n", "color": "black", "bold": false}, {"text": "· 补给桌：检查弹药与急救包\\n", "color": "black", "bold": false}, {"text": "· 门口黑色肌肉车：右键出发\\n\\n", "color": "black", "bold": false}, {"text": "[无线电 | 线人]\\n别拖太久，天亮前收尾。", "color": "dark_gray", "italic": true, "bold": false}]}']}},Page:0}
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
# 东墙：战术武器选配墙（预留 gosh_loadout / TaCZ 武器架位）
fill ~6 ~0 ~-4 ~6 ~3 ~1 minecraft:polished_deepslate
fill ~6 ~0 ~-4 ~6 ~0 ~1 minecraft:deepslate_tiles
setblock ~6 ~3 ~-4 minecraft:sea_lantern
setblock ~6 ~3 ~1 minecraft:sea_lantern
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
