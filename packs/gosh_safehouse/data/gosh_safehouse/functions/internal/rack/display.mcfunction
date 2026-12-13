# 先清空全部 10 块挂板，再写入上 2 下 3 错落展示位（整备包停用或缺失时自动回退为原版占位物）。
function gosh_safehouse:internal/rack/clear_blocks
# g1: M700 消音狙击步枪（上左 ~5 ~2 ~-3, Slot 7b -> Y=2.375, Z=-2.875）
data merge block ~5 ~2 ~-3 {Items:[{Slot:7b,Item:{id:"minecraft:spyglass",Count:1b}}],Rotations:[B;0b]}
execute if data storage gosh_safehouse:work rack.g1 run data modify block ~5 ~2 ~-3 Items[0].Item set from storage gosh_safehouse:work rack.g1
# g2: M9A4 消音手枪（下左 ~5 ~1 ~-4, Slot 5b -> Y=1.375, Z=-3.375）
data merge block ~5 ~1 ~-4 {Items:[{Slot:5b,Item:{id:"minecraft:crossbow",Count:1b}}],Rotations:[B;0b]}
execute if data storage gosh_safehouse:work rack.g2 run data modify block ~5 ~1 ~-4 Items[0].Item set from storage gosh_safehouse:work rack.g2
# g3: HK MP5A5 冲锋枪（下右 ~5 ~1 ~0, Slot 7b -> Y=1.375, Z=+0.125）
data merge block ~5 ~1 ~0 {Items:[{Slot:7b,Item:{id:"minecraft:bow",Count:1b}}],Rotations:[B;0b]}
execute if data storage gosh_safehouse:work rack.g3 run data modify block ~5 ~1 ~0 Items[0].Item set from storage gosh_safehouse:work rack.g3
# g4: M870 霰弹枪（下中 ~5 ~1 ~-2, Slot 7b -> Y=1.375, Z=-1.875）
data merge block ~5 ~1 ~-2 {Items:[{Slot:7b,Item:{id:"minecraft:iron_sword",Count:1b}}],Rotations:[B;0b]}
execute if data storage gosh_safehouse:work rack.g4 run data modify block ~5 ~1 ~-2 Items[0].Item set from storage gosh_safehouse:work rack.g4
# g5: AK-47 突击步枪（上右 ~5 ~2 ~-1, Slot 5b -> Y=2.375, Z=-0.375）
data merge block ~5 ~2 ~-1 {Items:[{Slot:5b,Item:{id:"minecraft:iron_axe",Count:1b}}],Rotations:[B;0b]}
execute if data storage gosh_safehouse:work rack.g5 run data modify block ~5 ~2 ~-1 Items[0].Item set from storage gosh_safehouse:work rack.g5
