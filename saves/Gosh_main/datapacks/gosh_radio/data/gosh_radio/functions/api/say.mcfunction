# 简报领取是一次性操作，不能靠背包里有没有旧书推断。未连接时让调用方保留原提示。
data remove storage gosh_radio:work req
data modify storage gosh_radio:work req set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"unavailable"}
execute unless data storage gosh_radio:runtime info{state:"active"} run return 0
execute unless entity @s[type=minecraft:player] run return 0
execute unless data storage gosh_radio:work req{from:"gosh_safehouse",event:"briefing"} run return 0
execute unless data storage gosh_radio:state last.key{stage:0} run return 0
execute unless score #poll gosh.ra.tmp matches 0.. run return 0
execute store result score #age gosh.ra.tmp run time query gametime
scoreboard players operation #age gosh.ra.tmp -= #poll gosh.ra.tmp
execute unless score #age gosh.ra.tmp matches 0..20 run return 0
data modify storage gosh_radio:runtime pending set from storage gosh_radio:state last.key
data modify storage gosh_protocol:call result set value {ok:1b}
