# 东墙 5x2 TaCZ 发光挂板（facing=west 朝向室内，默认未染色金属质感）
fill ~5 ~1 ~-4 ~5 ~2 ~0 tacz:glow_gun_pegboard[facing=west,dyed=false,shape=straight]
function gosh_safehouse:internal/rack/clear_blocks
# 写入默认原版占位物（gosh_loadout 激活后由 rack/display 替换为五把 TaCZ 武器）
# 上 2 下 3 错落排布：上排 M700 + AK-47，下排 M9A4 + M870 + MP5A5，确保全部枪械零重叠且不探出挂板
data merge block ~5 ~2 ~-3 {Items:[{Slot:7b,Item:{id:"minecraft:spyglass",Count:1b}}],Rotations:[B;0b]}
data merge block ~5 ~1 ~-4 {Items:[{Slot:5b,Item:{id:"minecraft:crossbow",Count:1b}}],Rotations:[B;0b]}
data merge block ~5 ~1 ~0 {Items:[{Slot:7b,Item:{id:"minecraft:bow",Count:1b}}],Rotations:[B;0b]}
data merge block ~5 ~1 ~-2 {Items:[{Slot:7b,Item:{id:"minecraft:iron_sword",Count:1b}}],Rotations:[B;0b]}
data merge block ~5 ~2 ~-1 {Items:[{Slot:5b,Item:{id:"minecraft:iron_axe",Count:1b}}],Rotations:[B;0b]}
# 完整包覆 5x2 挂板表面的隐形 interaction 碰撞体（拦截右键打开整备面板，同时阻止冒险模式左/右键取下或旋转挂板枪械）
summon minecraft:interaction ~5.52 ~0.95 ~-3.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.ui","gosh.safehouse.ui.loadout"],width:1.02f,height:2.2f,response:0b}
summon minecraft:interaction ~5.52 ~0.95 ~-2.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.ui","gosh.safehouse.ui.loadout"],width:1.02f,height:2.2f,response:0b}
summon minecraft:interaction ~5.52 ~0.95 ~-1.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.ui","gosh.safehouse.ui.loadout"],width:1.02f,height:2.2f,response:0b}
summon minecraft:interaction ~5.52 ~0.95 ~-0.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.ui","gosh.safehouse.ui.loadout"],width:1.02f,height:2.2f,response:0b}
summon minecraft:interaction ~5.52 ~0.95 ~0.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.ui","gosh.safehouse.ui.loadout"],width:1.02f,height:2.2f,response:0b}
# 东南角弹药与急救补给桌交互体与标签
summon minecraft:interaction ~3.5 ~0.0 ~1.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.ui","gosh.safehouse.ui.supply"],width:1.05f,height:1.4f,response:0b}
summon minecraft:interaction ~4.5 ~0.0 ~1.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.ui","gosh.safehouse.ui.supply"],width:1.05f,height:1.4f,response:0b}
summon minecraft:text_display ~4.0 ~1.75 ~1.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.label","gosh.safehouse.supply_label"],text:'{"text":"弹药与急救补给桌 · 右键补给","color":"green"}',background:1073741824,see_through:0b,billboard:"center",alignment:"center",line_width:200,shadow:1b}
