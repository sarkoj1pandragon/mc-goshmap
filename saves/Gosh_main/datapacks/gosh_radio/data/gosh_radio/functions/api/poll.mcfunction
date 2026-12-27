# 仅由单人实例的服务端桥接脚本调用，每 4 刻一次。收包后由调用方清理 result。
execute unless entity @s[type=minecraft:player] run return 0
execute unless data storage gosh_radio:runtime info{state:"active"} run return 0
execute store result score #poll gosh.ra.tmp run time query gametime
data modify storage gosh_radio:work out set value {radio:1b,music:0,lines:[]}
data modify storage gosh_radio:work frame set value {}
data modify storage gosh_protocol:call packet set value {from:"gosh_radio"}
function #gosh_radio:call/chapter
execute if data storage gosh_protocol:call result{ok:1b} run data modify storage gosh_radio:work frame set from storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
execute if data storage gosh_radio:work frame.run_id unless entity @s[gamemode=spectator] unless data entity @s {Health:0f} run function gosh_radio:internal/session
execute unless data storage gosh_radio:work out.key run function gosh_radio:internal/idle
data remove storage gosh_radio:runtime pending
data modify storage gosh_protocol:call result set from storage gosh_radio:work out
