execute if data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run function gosh_safehouse:internal/ui/request_depart
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run tellraw @s [{"text":"[车门] ","color":"gold"},{"text":"第一章未启用，暂时不能出发。","color":"gray"}]
