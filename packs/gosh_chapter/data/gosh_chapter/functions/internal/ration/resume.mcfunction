execute unless score #scan gosh.ch.tmp matches 0 run return 0
execute unless entity @s[gamemode=!spectator,nbt=!{Health:0f}] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_checkpoint",state:"active"}] run data remove storage gosh_chapter:runtime previous_inv
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run data remove storage gosh_chapter:runtime previous_inv
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_checkpoint",state:"active"}] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run return 0
execute store success score #changed gosh.ch.tmp run data modify storage gosh_chapter:runtime previous_inv set from entity @s Inventory
execute if score #changed gosh.ch.tmp matches 0 run return 0
# 只补本次抵达时没装下的急救包，死亡重试仍走完整配给。
execute if data storage gosh_chapter:state run{chapter_stage:30,visits:{s2:{medkits_pending:1b}}} run data modify storage gosh_chapter:work medkits_only set value 1b
execute if data storage gosh_chapter:state run.facts{jump_supply_pending:1b} run data modify storage gosh_chapter:work jump_supply set value 1b
execute if data storage gosh_chapter:state run.facts{retry_supply_pending:1b} run data modify storage gosh_chapter:work retry_supply set value 1b
function gosh_chapter:internal/ration/request
execute unless data storage gosh_chapter:work ration{ok:1b} run return 0
data remove storage gosh_chapter:runtime previous_inv
data remove storage gosh_chapter:state run.visits.s2.medkits_pending
data remove storage gosh_chapter:state run.facts.jump_supply_pending
data remove storage gosh_chapter:state run.facts.retry_supply_pending
data remove storage gosh_chapter:state run.ration_wait
execute if data storage gosh_chapter:state run{safe:1b} run function gosh_chapter:internal/jump/notice
tellraw @s {"text":"[配给] 物资已补发，恢复行动。","color":"green"}
