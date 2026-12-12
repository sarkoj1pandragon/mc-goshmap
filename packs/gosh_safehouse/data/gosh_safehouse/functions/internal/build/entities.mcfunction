# 全部 text_display 显式声明 alignment:"center"，避免 MC 1.20.1 报 Display entityNot a string
# 204 室门牌灯箱
summon minecraft:text_display ~0.5 ~2.72 ~3.55 {Tags:["gosh.safehouse.entity","gosh.safehouse.label"],text:"{\"text\":\"ROOM 204\",\"color\":\"gold\",\"bold\":true}",background:1073741824,see_through:0b,billboard:"fixed",alignment:"center",line_width:140,shadow:1b,Rotation:[0f,0f]}
# 路边霓虹立牌（正反双面）
summon minecraft:text_display ~-10.5 ~7.65 ~8.62 {Tags:["gosh.safehouse.entity","gosh.safehouse.label"],text:"{\"text\":\"★ ROUTE 66 MOTEL ★\",\"color\":\"aqua\",\"bold\":true}",background:1073741824,see_through:0b,billboard:"fixed",alignment:"center",line_width:220,shadow:1b,Rotation:[0f,0f]}
summon minecraft:text_display ~-10.5 ~6.55 ~8.62 {Tags:["gosh.safehouse.entity","gosh.safehouse.label"],text:"{\"text\":\"ROOM 204 · VACANCY\",\"color\":\"light_purple\",\"bold\":true}",background:1073741824,see_through:0b,billboard:"fixed",alignment:"center",line_width:220,shadow:1b,Rotation:[0f,0f]}
summon minecraft:text_display ~-10.5 ~7.65 ~7.38 {Tags:["gosh.safehouse.entity","gosh.safehouse.label"],text:"{\"text\":\"★ ROUTE 66 MOTEL ★\",\"color\":\"aqua\",\"bold\":true}",background:1073741824,see_through:0b,billboard:"fixed",alignment:"center",line_width:220,shadow:1b,Rotation:[180f,0f]}
function gosh_safehouse:internal/build/rack
# 室内交互标签与隐形 interaction 碰撞体
summon minecraft:text_display ~5.25 ~3.05 ~-1.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.label"],text:"{\"text\":\"武器整备墙 · 右键选配\",\"color\":\"gold\",\"bold\":true}",background:1073741824,see_through:0b,billboard:"center",alignment:"center",line_width:180,shadow:1b}
summon minecraft:text_display ~0.5 ~1.85 ~-4.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.label"],text:"{\"text\":\"悬赏档案 #01 · 右键领取\",\"color\":\"yellow\"}",background:1073741824,see_through:0b,billboard:"center",alignment:"center",line_width:180,shadow:1b}
summon minecraft:interaction ~0.5 ~0.2 ~-4.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.ui","gosh.safehouse.ui.briefing"],width:1.4f,height:1.4f,response:0b}
# 门口黑色肌肉车交互提示与碰撞体
summon minecraft:text_display ~5.5 ~2.95 ~7.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.label"],text:"{\"text\":\"黑色肌肉车 · 右键出击\",\"color\":\"aqua\",\"bold\":true}",background:1073741824,see_through:0b,billboard:"center",alignment:"center",line_width:180,shadow:1b}
summon minecraft:interaction ~5.5 ~0.5 ~7.5 {Tags:["gosh.safehouse.entity","gosh.safehouse.ui","gosh.safehouse.ui.car"],width:3.2f,height:1.8f,response:0b}
