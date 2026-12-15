# 确认前后必须仍是同一场景、轮次和清场代号。仅接受面板的两个测试场景。
scoreboard players set #changed gosh.en.tmp 1
execute if data storage gosh_enemy:runtime reset_request store success score #changed gosh.en.tmp run data modify storage gosh_enemy:runtime reset_request set from storage gosh_protocol:call packet
execute if score #changed gosh.en.tmp matches 1 run tellraw @s {"text":"确认已失效。请重新选择场景，点「重置轮次」。","color":"yellow"}
execute if score #changed gosh.en.tmp matches 1 run return 0
function gosh_enemy:internal/open
execute if data storage gosh_enemy:runtime {info:{state:"active"}} run function gosh_enemy:internal/scene
execute if data storage gosh_enemy:work out{ok:1b} run function gosh_enemy:internal/ui/restart
data modify storage gosh_protocol:call result set from storage gosh_enemy:work out
