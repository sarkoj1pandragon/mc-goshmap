# 只允许本局玩家通过 Spawn 发起。点击确认时重新检查，不能绕过出车中的保护。
data remove storage gosh_chapter:work restart_request
data modify storage gosh_chapter:work restart_request set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_source"}
execute unless data storage gosh_chapter:work restart_request{from:"gosh_spawn"} run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"inactive"}
execute unless data storage gosh_chapter:runtime info{state:"active"} run return 0
execute unless data storage gosh_chapter:state {enabled:1b} run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"not_started"}
execute unless data storage gosh_chapter:state run{started:1b} run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"not_owner"}
function gosh_chapter:internal/check_owner
execute unless score #owner_match gosh.ch.tmp matches 1 run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"busy"}
execute if data storage gosh_chapter:state {debug:1b} run return 0
execute if data storage gosh_chapter:state pending unless data storage gosh_chapter:state pending{kind:"restart"} run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"missing_service"}
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_hub",state:"active"}] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_safehouse",state:"active"}] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_spawn",state:"active"}] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_enemy",state:"active"}] run return 0
execute store result score #restart_now gosh.ch.tmp run time query gametime
execute if data storage gosh_chapter:work restart_request{confirm:0b} run function gosh_chapter:internal/restart/prompt
execute if data storage gosh_chapter:work restart_request{confirm:1b} run function gosh_chapter:internal/restart/confirm
