execute if data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run function gosh_safehouse:internal/ui/ammo
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run tellraw @s [{"text":"[补给桌] ","color":"gold"},{"text":"整备包未启用，暂时领不了备弹。","color":"gray"}]
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_checkpoint",state:"active"}] run function gosh_safehouse:internal/ui/medkit
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_checkpoint",state:"active"}] run tellraw @s [{"text":"[补给桌] ","color":"gold"},{"text":"医疗包未启用，暂时领不了急救包。","color":"gray"}]
