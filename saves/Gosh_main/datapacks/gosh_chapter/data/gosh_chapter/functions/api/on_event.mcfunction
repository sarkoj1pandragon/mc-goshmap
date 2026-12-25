data modify storage gosh_chapter:work action set value {}
data modify storage gosh_chapter:work action set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"not_available"}
execute unless data storage gosh_chapter:work action{source:"interact"} run return 0
execute unless data storage gosh_chapter:runtime info{state:"active"} run return 0
execute unless data storage gosh_chapter:state {enabled:1b,debug:0b,run:{started:1b,settled:0b}} run return 0
execute if data storage gosh_chapter:state pending run return 0
execute if data storage gosh_chapter:state run{ration_wait:1b} run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute if data storage gosh_chapter:state run{scene:"s1",facts:{card_eligible:1b}} at @s run function gosh_chapter:internal/event/accept
execute if data storage gosh_chapter:state run{scene:"s2"} at @s run function gosh_chapter:internal/warehouse/event
