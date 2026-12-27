# 已停刷时 pending 阻止旧局继续扫描。失败后从重开入口重试，不重复清场或发放物品。
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_run"}
execute store result score #stopped_run gosh.ch.tmp run data get storage gosh_chapter:state pending.run_id
execute unless score #stopped_run gosh.ch.tmp = #current_run gosh.ch.tmp run return 0
function gosh_chapter:internal/restart/hub
data modify storage gosh_protocol:call result set value {ok:0b,reason:"hub_unavailable"}
execute unless score #hub_ready gosh.ch.tmp matches 1 run return 0
scoreboard players set #hub_arrived gosh.ch.tmp 0
execute in minecraft:overworld at @e[type=minecraft:marker,tag=gosh.hub.origin,limit=1] align xyz positioned ~ ~1 ~7 run function gosh_chapter:internal/restart/land
data modify storage gosh_protocol:call result set value {ok:0b,reason:"arrival_unverified"}
execute unless score #hub_arrived gosh.ch.tmp matches 1 run return 0

execute if data storage gosh_chapter:state pending{step:"stopped"} run data modify storage gosh_protocol:call packet set value {}
execute if data storage gosh_chapter:state pending{step:"stopped"} run function gosh_chapter:internal/call/safehouse/close_sessions
execute if data storage gosh_chapter:state pending{step:"stopped"} if data storage gosh_chapter:work res{ok:1b} run data modify storage gosh_chapter:state pending.step set value "closed"
data modify storage gosh_protocol:call result set value {ok:0b,reason:"close_failed"}
execute unless data storage gosh_chapter:state pending{step:"closed"} run return 0

# 只解除难度锁。保留难度档位、配额配置、背包和已选装备。
data modify storage gosh_protocol:call packet set value {}
function gosh_chapter:internal/call/loadout/unlock_difficulty
data modify storage gosh_protocol:call result set value {ok:0b,reason:"unlock_failed"}
execute unless data storage gosh_chapter:work res{ok:1b,locked:0b} run return 0

# 所有可能中断重开的检查都已通过。旧局号仍可核对，先让机关包收回任务物品。
data modify storage gosh_protocol:call packet set value {from:"gosh_chapter"}
data modify storage gosh_protocol:call packet.run_id set from storage gosh_chapter:state run.id
function #gosh_chapter:call/interact/end_run
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result

function gosh_chapter:internal/restart/restore_glass
kill @e[type=minecraft:item]

data modify storage gosh_chapter:state history set value []
data remove storage gosh_chapter:state sandbox
# 交还开章权给小屋终端。下次正式开章才分配新局号，保留 next_run / next_op。
data modify storage gosh_chapter:state run set value {started:0b}
data remove storage gosh_chapter:state pending
data remove storage gosh_chapter:state owner
data remove storage gosh_chapter:runtime book_checked
scoreboard players reset @s gosh_restart
scoreboard players reset @s gosh_kills
scoreboard players reset @s gosh_stats
clear @s minecraft:written_book{goshRestart:1b}
clear @s #gosh_chapter:s1_cache_equipment{gosh_s1_cache:1b}
data modify storage gosh_protocol:call result set value {ok:1b,started:0b,arrival:"hub"}
tellraw @s {"text":"已回到起始小屋门前，重生点已更新。普通装备和难度已保留，可在屋内终端重新开始第一章。","color":"green"}
