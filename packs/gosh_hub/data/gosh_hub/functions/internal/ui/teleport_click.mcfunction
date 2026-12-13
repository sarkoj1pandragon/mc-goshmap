advancement revoke @s only gosh_hub:ui/teleport_click
execute if data storage gosh_hub:runtime {info:{state:"active"}} run playsound minecraft:ui.button.click master @s ~ ~ ~ 0.6 1.4
function gosh_hub:api/start_panel
