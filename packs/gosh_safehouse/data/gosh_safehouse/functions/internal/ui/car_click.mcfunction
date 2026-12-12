advancement revoke @s only gosh_safehouse:ui/muscle_car
execute if data storage gosh_safehouse:runtime {info:{state:"active"}} run playsound minecraft:block.iron_door.close master @s ~ ~ ~ 0.8 0.8
execute if data storage gosh_safehouse:runtime {info:{state:"active"}} if data storage gosh_protocol:catalog current.ready[{id:"gosh_chapter"}] run tellraw @s [{"text":"[无线电 | 线人] ","color":"aqua"},{"text":"引擎热好了，准备前往 66 号荒漠加油站。","color":"white"}]
execute if data storage gosh_safehouse:runtime {info:{state:"active"}} unless data storage gosh_protocol:catalog current.ready[{id:"gosh_chapter"}] run tellraw @s [{"text":"[无线电 | 线人] ","color":"aqua"},{"text":"车已就位。章节模块 (gosh_chapter) 尚未接入，暂不出车。","color":"gray"}]
execute unless data storage gosh_safehouse:runtime {info:{state:"active"}} run function gosh_safehouse:api/status
