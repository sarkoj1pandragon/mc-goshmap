# 只响应本次货仓片区的开闸或最后防卫请求。破门与屠夫半血共用同一记录。
data modify storage gosh_alarm:work forced set value {}
data modify storage gosh_alarm:work forced set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b}
execute unless data storage gosh_alarm:runtime info{state:"active"} run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
execute unless data storage gosh_alarm:work forced{source:"chapter",reason:"front",context:{scene:"s2",zone:"2a"}} unless data storage gosh_alarm:work forced{source:"chapter",reason:"final",context:{scene:"s2",zone:"2b"}} run return 0
function gosh_spawn:api/observe_zone
data modify storage gosh_alarm:work actual set from storage gosh_protocol:call result
data modify storage gosh_protocol:call result set value {ok:0b}
execute unless data storage gosh_alarm:work actual{ok:1b} run return 0
execute store success score #stale gosh.al.tmp run data modify storage gosh_alarm:work actual.context set from storage gosh_alarm:work forced.context
execute if score #stale gosh.al.tmp matches 1 run return 0
# 只拦主仓最后警报。确认已处理，让 Chapter 撤销待办，不写 fired 也不占增援名额。
execute if data storage gosh_alarm:work forced{reason:"final"} run function gosh_alarm:internal/warehouse
data modify storage gosh_protocol:call result set value {ok:0b}
execute if data storage gosh_alarm:work forced{reason:"final"} if data storage gosh_alarm:work chapter.suppressed run data modify storage gosh_protocol:call result set value {ok:1b,suppressed:1b}
execute if data storage gosh_protocol:call result{suppressed:1b} run return 0
data modify storage gosh_alarm:work compare set value {}
data modify storage gosh_alarm:work compare set from storage gosh_alarm:state fired
execute store success score #new gosh.al.tmp run data modify storage gosh_alarm:work compare set from storage gosh_alarm:work forced
execute if score #new gosh.al.tmp matches 0 run data modify storage gosh_protocol:call result set value {ok:1b,duplicate:1b}
execute if score #new gosh.al.tmp matches 0 run return 0
execute store success score #changed gosh.al.tmp run data modify storage gosh_alarm:runtime context set from storage gosh_alarm:work forced.context
execute if score #changed gosh.al.tmp matches 1 run function gosh_alarm:internal/reset
scoreboard players set #delay gosh.al.tmp 0
scoreboard players set #shot gosh.al.tmp 0
scoreboard players set #forced gosh.al.tmp 1
function gosh_alarm:internal/trigger
scoreboard players set #forced gosh.al.tmp 0
data modify storage gosh_protocol:call result set value {ok:0b}
execute unless data storage gosh_alarm:work response{ok:1b,zone_alerted:1b} run return 0
data modify storage gosh_alarm:state fired set from storage gosh_alarm:work forced
data modify storage gosh_alarm:state last.source set from storage gosh_alarm:work forced.reason
execute if data storage gosh_alarm:work forced{reason:"final"} run title @s actionbar {"text":"主仓 · 最后防卫警报","color":"red"}
data modify storage gosh_protocol:call result set value {ok:1b}
