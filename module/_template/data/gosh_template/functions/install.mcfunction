# gosh_template —— 模块入口（骨架）
# 用法：站在想拼东西的位置，/function gosh_template:install
# 约定：先清旧锚点 → 在脚下召唤新锚点 → 所有内容用 ~ 相对坐标

kill @e[type=minecraft:marker,tag=gosh.anchor]
summon minecraft:marker ~ ~-1 ~ {Tags:["gosh.anchor"]}

# ↓↓↓ 在这里写你的内容，坐标全部相对锚点（也就是你脚下这格地板）↓↓↓
# 例：execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~1 ~ ~ minecraft:barrel
# ↑↑↑ 注意：setblock 前必须 execute at 锚点，否则坐标是绝对坐标 ↑↑↑

tellraw @s [{"text":"[模块] ","color":"gray"},{"text":"骨架已放置：锚点在脚下。","color":"green"},{"text":"（把本函数内容换成你的功能，结构见 module\\_template\\README.md）","color":"gray"}]
