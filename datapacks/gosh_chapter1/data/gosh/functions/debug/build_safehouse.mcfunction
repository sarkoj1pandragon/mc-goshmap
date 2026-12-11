# 调试：在 (0,0,0) 附近重建安全屋，并把人放到门外（面朝大门）
function gosh:chapter1/safehouse_kit
tp @a 0 1 -9 0 0
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"已站到门外（面朝大门），直接往前走进屋试试","color":"yellow"}]
