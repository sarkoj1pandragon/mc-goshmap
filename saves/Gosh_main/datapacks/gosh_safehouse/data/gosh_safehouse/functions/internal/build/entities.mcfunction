function gosh_safehouse:internal/build/labels
function gosh_safehouse:internal/build/rack
# 简报桌与门口黑色肌肉车隐形 interaction 碰撞体
summon minecraft:interaction ~0.5 ~0.2 ~-4.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.ui","gosh.safehouse.ui.briefing"],width:1.4f,height:1.4f,response:0b}
summon minecraft:interaction ~5.5 ~0.5 ~7.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.ui","gosh.safehouse.ui.car"],width:3.2f,height:1.8f,response:0b}
