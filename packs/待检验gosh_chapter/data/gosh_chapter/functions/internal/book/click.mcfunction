# 普通玩家只触发计分板。所有重开操作仍走 Spawn 的请求与确认入口。
scoreboard players operation #book_action gosh.ch.tmp = @s gosh_restart
scoreboard players reset @s gosh_restart
scoreboard players enable @s gosh_restart
execute if score #book_action gosh.ch.tmp matches 3 run function gosh_chapter:internal/book/issue
execute unless score #book_action gosh.ch.tmp matches 1..2 run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"no_reply"}
execute if score #book_action gosh.ch.tmp matches 1 run function #gosh_chapter:call/spawn/restart
execute if score #book_action gosh.ch.tmp matches 2 run function #gosh_chapter:call/spawn/restart_confirm
execute if data storage gosh_protocol:call result{reason:"no_reply"} run tellraw @s {"text":"请先安装带有重开入口的刷新包。","color":"red"}
data remove storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
