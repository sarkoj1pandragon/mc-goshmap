execute unless entity @e[type=minecraft:interaction,tag=gosh.cp.box,distance=..0.2] run summon minecraft:interaction ~ ~ ~ {Tags:["gosh.cp.box"],width:1.05f,height:1.11f,response:1b,Invulnerable:1b}
# 1.20.1 读取 text_display 时需要显式给出 alignment。
execute unless entity @e[type=minecraft:text_display,tag=gosh.cp.label,distance=..2] run summon minecraft:text_display ~ ~1.36 ~ {Tags:["gosh.cp.label"],billboard:"center",alignment:"center",text:'{"text":"战地补给","color":"gray"}',shadow:1b,view_range:0.20f}
function gosh_checkpoint:internal/box/label
