data modify storage gosh_protocol:call packet.run_id set from storage gosh_interact:work task.run_id
data modify storage gosh_protocol:call packet.visit set from storage gosh_interact:work task.visit
function gosh_chapter:api/on_event
execute unless data storage gosh_protocol:call result{ok:1b} run tellraw @s {"text":"当前无法操作，请核对任务物品和阶段。","color":"yellow"}
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
