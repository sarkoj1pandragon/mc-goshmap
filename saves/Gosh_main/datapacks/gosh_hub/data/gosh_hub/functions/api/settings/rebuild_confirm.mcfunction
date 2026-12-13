execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
tellraw @s [{"text":"---------- ","color":"dark_gray"},{"text":"重建小屋","color":"red","bold":true},{"text":" ----------","color":"dark_gray"}]
tellraw @s [{"text":"这会清空小屋范围、覆盖公路并重新生成屋内实体。","color":"gray"}]
tellraw @s [{"text":"[ 确认重建 ]","color":"red","bold":true,"clickEvent":{"action":"run_command","value":"/function gosh_hub:api/rebuild"},"hoverEvent":{"action":"show_text","contents":"立即重建"}},{"text":"    "},{"text":"[ 取消 ]","color":"gray","clickEvent":{"action":"run_command","value":"/function gosh_hub:api/settings"},"hoverEvent":{"action":"show_text","contents":"返回设置"}}]
