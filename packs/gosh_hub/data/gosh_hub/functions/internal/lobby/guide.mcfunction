tellraw @s [{"text":"▍GOSH  ","color":"gold","bold":true},{"text":"游玩说明","color":"white"}]
tellraw @s [{"text":"1. 模式：单人现代枪战与轻潜行，全程冒险模式。","color":"gray"}]
tellraw @s [{"text":"2. 整备：进入 204 室后读桌上档案，在东墙五选二并配镜，补给桌领弹。","color":"gray"}]
tellraw @s [{"text":"3. 潜行：消音爆头隐蔽击杀；无消音开火或正面暴露会拉响区域警报。","color":"gray"}]
tellraw @s [{"text":"4. 生存：脱战缓慢回血至 50%，满血需用战地急救包。","color":"gray"}]
tellraw @s [{"text":"操作  ","color":"gray"},{"text":"[ 返回大厅 ] ","color":"gold","clickEvent":{"action":"run_command","value":"/trigger gosh_hub set 10"}},{"text":"[ 开始第一章 ]","color":"aqua","bold":true,"clickEvent":{"action":"run_command","value":"/trigger gosh_hub set 31"}}]
scoreboard players set @s gosh_hub 0
scoreboard players enable @s gosh_hub
