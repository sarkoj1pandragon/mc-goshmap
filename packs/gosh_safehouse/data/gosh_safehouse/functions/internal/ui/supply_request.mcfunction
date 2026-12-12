execute if data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run function gosh_safehouse:internal/ui/ammo
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"整备模块未激活，无法补充备弹。","color":"gray"}]
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_checkpoint",state:"active"}] run function gosh_safehouse:internal/ui/medkit
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_checkpoint",state:"active"}] run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"医疗模块未激活，暂不发放急救包。","color":"gray"}]
