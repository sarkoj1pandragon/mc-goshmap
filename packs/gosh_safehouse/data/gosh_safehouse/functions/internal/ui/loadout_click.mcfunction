advancement revoke @s only gosh_safehouse:ui/weapon_rack
execute if data storage gosh_safehouse:runtime {info:{state:"active"}} run playsound minecraft:ui.button.click master @s ~ ~ ~ 0.6 1.2
execute if data storage gosh_safehouse:runtime {info:{state:"active"}} if data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] run tellraw @s [{"text":"[安全屋 · 武器墙] ","color":"gold"},{"text":"整备模块已在线，请通过整备入口领枪。","color":"green"}]
execute if data storage gosh_safehouse:runtime {info:{state:"active"}} unless data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] run tellraw @s [{"text":"[安全屋 · 武器墙] ","color":"gold"},{"text":"整备模块 (gosh_loadout) 尚未接入，当前为展示状态。","color":"gray"}]
execute unless data storage gosh_safehouse:runtime {info:{state:"active"}} run function gosh_safehouse:api/status
