# 仅注销当前局指定箱的领取记录，不治疗或发物资。其他局的记录无需修改。
data modify storage gosh_checkpoint:work reset_box set value {}
data modify storage gosh_checkpoint:work reset_box set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_request"}
execute unless entity @s[type=minecraft:player] run return 0
execute unless data storage gosh_checkpoint:work reset_box{from:"gosh_chapter"} run return 0
execute unless data storage gosh_checkpoint:work reset_box.run_id run return 0
execute unless data storage gosh_checkpoint:work reset_box{box:"garage"} unless data storage gosh_checkpoint:work reset_box{box:"warehouse"} run return 0
data modify storage gosh_protocol:call result set value {ok:1b}
execute unless data storage gosh_checkpoint:state boxes.run_id run return 0
execute store success score #other_run gosh.cp.tmp run data modify storage gosh_checkpoint:work reset_box.run_id set from storage gosh_checkpoint:state boxes.run_id
execute if score #other_run gosh.cp.tmp matches 1 run return 0
execute if data storage gosh_checkpoint:work reset_box{box:"garage"} run data remove storage gosh_checkpoint:state boxes.garage
execute if data storage gosh_checkpoint:work reset_box{box:"warehouse"} run data remove storage gosh_checkpoint:state boxes.warehouse
