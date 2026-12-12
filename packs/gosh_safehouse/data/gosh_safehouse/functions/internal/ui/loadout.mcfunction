playsound minecraft:ui.button.click master @s ~ ~ ~ 0.6 1.2
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run function gosh_safehouse:internal/ui/unavailable
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run function gosh_safehouse:internal/ui/open_loadout
