# 领取资格取自章节当前局。不得用旧的交互、跨维度或站在另一个箱边远程领取。
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"inactive"}
execute unless data storage gosh_checkpoint:runtime info{state:"active"} run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute at @s run function gosh_checkpoint:internal/box/available
execute unless data storage gosh_protocol:call result{ok:1b} run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"wrong_stage"}
execute if data storage gosh_checkpoint:work stage{stage:15} positioned 5.5 0 -505.5 unless entity @s[distance=..5.5] run return 0
execute if data storage gosh_checkpoint:work stage{stage:40} positioned 380.5 0 -23.5 unless entity @s[distance=..5.5] run return 0
execute at @s unless entity @e[type=minecraft:interaction,tag=gosh.cp.box,distance=..5.5] run return 0
data modify storage gosh_checkpoint:work mode set value "box"
function gosh_checkpoint:internal/kit/run
execute unless data storage gosh_protocol:call result{ok:1b} run return 0
# 同一局每处只记一次，整笔成功后再更换旧局的记录。
execute if score #new gosh.cp.tmp matches 1 run data modify storage gosh_checkpoint:state boxes set value {}
data modify storage gosh_checkpoint:state boxes.run_id set from storage gosh_checkpoint:work stage.run_id
execute if data storage gosh_checkpoint:work stage{stage:15} run data modify storage gosh_checkpoint:state boxes.garage set value 1b
execute if data storage gosh_checkpoint:work stage{stage:40} run data modify storage gosh_checkpoint:state boxes.warehouse set value 1b
