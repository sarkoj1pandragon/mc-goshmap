scoreboard players set @s gosh.joined 1
function gosh:hub/player/book
execute if score #gosh gosh.cfg.wel matches 1 run title @s times 10 80 20
execute if score #gosh gosh.cfg.wel matches 1 run title @s title {"text":"GOSH","color":"gold","bold":true}
execute if score #gosh gosh.cfg.wel matches 1 run title @s subtitle {"text":"荒漠起始小屋 · 右键终端开始","color":"gray"}
execute if score #gosh gosh.cfg.wel matches 1 run tellraw @s [{"text":"---------- ","color":"dark_gray"},{"text":"欢迎来到 GOSH 起始小屋","color":"gold","bold":true},{"text":" ----------","color":"dark_gray"}]
execute if score #gosh gosh.cfg.wel matches 1 run tellraw @s [{"text":"右键屋内的 ","color":"gray"},{"text":"[控制台]","color":"gold","clickEvent":{"action":"run_command","value":"/function gosh:hub/settings/menu"},"hoverEvent":{"action":"show_text","contents":"打开全局设置"}},{"text":" 或 ","color":"gray"},{"text":"[传送终端]","color":"aqua","clickEvent":{"action":"run_command","value":"/function gosh:hub/tp/menu"},"hoverEvent":{"action":"show_text","contents":"打开传送菜单"}},{"text":" 开始。","color":"gray"}]
execute if score #gosh gosh.cfg.wel matches 1 run tellraw @s [{"text":"没有找到终端？点击 ","color":"gray"},{"text":"[这里]","color":"yellow","clickEvent":{"action":"run_command","value":"/function gosh:hub/tp/hub"},"hoverEvent":{"action":"show_text","contents":"回到小屋"}},{"text":" 回到小屋。","color":"gray"}]
