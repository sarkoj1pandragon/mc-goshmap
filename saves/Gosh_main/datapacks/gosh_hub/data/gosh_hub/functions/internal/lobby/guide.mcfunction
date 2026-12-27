tellraw @s [{"text":"▍GOSH  ","color":"gold","bold":true},{"text":"游玩说明","color":"white"}]
function gosh_hub:internal/lobby/background
tellraw @s {"text":"1. 单人冒险模式。可以潜入，也可以硬闯。","color":"gray"}
tellraw @s {"text":"2. 到 204 室看桌上档案，去东墙选两把枪、配镜，再到补给桌领弹。","color":"gray"}
tellraw @s {"text":"3. 潜入时用消音枪瞄头。无消音开火或持续暴露会触发警报。","color":"gray"}
tellraw @s [{"text":"4. 连续 6 秒没受伤，每秒回半颗心，最多回到半血。","color":"gray"},{"text":"急救包能回满。","color":"green"}]
tellraw @s [{"text":"操作  ","color":"gray"},{"text":"[ 返回大厅 ] ","color":"gold","clickEvent":{"action":"run_command","value":"/trigger gosh_hub set 10"}},{"text":"[ 开始第一章 ]","color":"aqua","bold":true,"clickEvent":{"action":"run_command","value":"/trigger gosh_hub set 31"}}]
scoreboard players set @s gosh_hub 0
scoreboard players enable @s gosh_hub
