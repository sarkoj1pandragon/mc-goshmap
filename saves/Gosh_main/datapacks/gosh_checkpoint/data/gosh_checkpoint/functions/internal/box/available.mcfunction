# 展示与领取共用同一份判定。查询不改变领取记录。
function gosh_checkpoint:internal/stage
execute unless data storage gosh_checkpoint:work stage{ok:1b,stage:15,checkpoint:15} unless data storage gosh_checkpoint:work stage{ok:1b,stage:40,checkpoint:40} run return 0
execute unless data storage gosh_checkpoint:work stage.run_id run return 0
execute if data storage gosh_checkpoint:work stage{stage:15} positioned 5.5 0 -505.5 unless entity @s[distance=..40] run return 0
execute if data storage gosh_checkpoint:work stage{stage:40} positioned 380.5 0 -23.5 unless entity @s[distance=..40] run return 0
data modify storage gosh_protocol:call result.reason set value "closed"
execute if data storage gosh_checkpoint:work stage{box_closed:1b} run return 0
scoreboard players set #new gosh.cp.tmp 1
data modify storage gosh_checkpoint:work run_id set from storage gosh_checkpoint:work stage.run_id
execute if data storage gosh_checkpoint:state boxes.run_id store success score #new gosh.cp.tmp run data modify storage gosh_checkpoint:work run_id set from storage gosh_checkpoint:state boxes.run_id
data modify storage gosh_protocol:call result.reason set value "used"
execute if score #new gosh.cp.tmp matches 0 if data storage gosh_checkpoint:work stage{stage:15} if data storage gosh_checkpoint:state boxes.garage run return 0
execute if score #new gosh.cp.tmp matches 0 if data storage gosh_checkpoint:work stage{stage:40} if data storage gosh_checkpoint:state boxes.warehouse run return 0
data modify storage gosh_protocol:call result set value {ok:1b}
