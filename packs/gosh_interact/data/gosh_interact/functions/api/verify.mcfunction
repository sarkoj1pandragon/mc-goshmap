data modify storage gosh_interact:work expect set value {}
data modify storage gosh_interact:work expect.run_id set from storage gosh_protocol:call packet.run_id
data modify storage gosh_interact:work expect.card_source set from storage gosh_protocol:call packet.card_source
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_card"}
execute unless data storage gosh_interact:runtime info{state:"active"} run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
function gosh_interact:internal/card/verify
execute unless score #card gosh.it.tmp matches 1 run return 0
data modify storage gosh_protocol:call result set value {ok:1b}
execute if data storage gosh_protocol:call result{ok:1b} if loaded -20 -12 -442 run function gosh_interact:internal/door/check
execute if loaded -20 -12 -442 if score #open gosh.it.tmp matches 1 run data modify storage gosh_protocol:call result.passage_open set value 1b
