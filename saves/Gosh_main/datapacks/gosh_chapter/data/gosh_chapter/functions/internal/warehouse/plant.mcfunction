execute if data storage gosh_chapter:state run.facts.warehouse.fuse run return 0
execute if data storage gosh_chapter:state run.facts.warehouse{breached:1b} run return 0
data modify storage gosh_chapter:work command set value "plant"
function gosh_chapter:internal/warehouse/apply
execute unless data storage gosh_chapter:work applied{ok:1b} run return 0
data modify storage gosh_chapter:state run.facts.warehouse.fuse set value 100
tellraw @s {"text":"C4 已安放！5 秒后爆破，退到 4 格以外。","color":"red"}
data modify storage gosh_protocol:call result set value {ok:1b}
