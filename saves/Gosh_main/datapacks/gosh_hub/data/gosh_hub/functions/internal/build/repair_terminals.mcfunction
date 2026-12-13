kill @e[type=minecraft:interaction,tag=gosh.hub.entity,tag=gosh.ui,distance=..10]
kill @e[type=minecraft:text_display,tag=gosh.hub.entity,tag=gosh.ui.label,distance=..10]
function gosh_hub:internal/build/terminals
tellraw @s {"text":"终端已修复。","color":"green"}
