execute if data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run function gosh_safehouse:internal/ui/request_depart
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"车已就位。章节模块未激活，暂不出车。","color":"gray"}]
