execute if score #gosh gosh.cfg.diff matches 0 run scoreboard players set #gosh gosh.cfg.diff 1
execute if score #gosh gosh.cfg.diff matches 1 run difficulty easy
execute if score #gosh gosh.cfg.diff matches 2 run difficulty normal
execute if score #gosh gosh.cfg.diff matches 3 run difficulty hard
scoreboard players operation #req_diff gosh.hub.tmp = #gosh gosh.cfg.diff
scoreboard players set #diff_silent gosh.hub.tmp 1
function gosh_hub:internal/lobby/sync_loadout_diff
scoreboard players set #diff_silent gosh.hub.tmp 0
time set 12500
weather clear
gamerule doDaylightCycle false
gamerule doWeatherCycle false
gamerule naturalRegeneration false
gamerule doMobSpawning false
gamerule mobGriefing false
gamerule doFireTick false
gamerule keepInventory true
execute if entity @s[gamemode=survival] run gamemode adventure @s
scoreboard players set #started gosh.hub.tmp 0
scoreboard players set #chapter gosh.hub.tmp 0
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run scoreboard players set #chapter gosh.hub.tmp 1
execute if score #chapter gosh.hub.tmp matches 1 run data remove storage gosh_protocol:call result
execute if score #chapter gosh.hub.tmp matches 1 run data modify storage gosh_protocol:call packet set value {from:"gosh_hub",chapter:1}
execute if score #chapter gosh.hub.tmp matches 1 run function #gosh_hub:chapter_start
execute if score #chapter gosh.hub.tmp matches 1 if data storage gosh_protocol:call result{ok:1b} run scoreboard players set #started gosh.hub.tmp 1
execute if score #chapter gosh.hub.tmp matches 1 if score #started gosh.hub.tmp matches 0 if data storage gosh_protocol:call result{ok:0b,reason:"already_started"} run tellraw @s {"text":"第一章已经开始，本次不会再次传送。","color":"yellow"}
execute if score #chapter gosh.hub.tmp matches 1 if score #started gosh.hub.tmp matches 0 if data storage gosh_protocol:call result{ok:0b,reason:"already_started"} run tellraw @s {"text":"请从游戏内现有入口继续，或重新载入后再试。","color":"gray"}
execute if score #chapter gosh.hub.tmp matches 1 if score #started gosh.hub.tmp matches 0 if data storage gosh_protocol:call result{ok:0b} unless data storage gosh_protocol:call result{reason:"already_started"} if data storage gosh_protocol:call result.reason run tellraw @s [{"text":"章节启动失败：","color":"red"},{"nbt":"result.reason","storage":"gosh_protocol:call","interpret":false,"color":"red"}]
execute if score #chapter gosh.hub.tmp matches 1 if score #started gosh.hub.tmp matches 0 if data storage gosh_protocol:call result{ok:0b} unless data storage gosh_protocol:call result{reason:"already_started"} unless data storage gosh_protocol:call result.reason run tellraw @s {"text":"章节启动失败，原因未知，本次不会进入 204 室。","color":"red"}
execute if score #chapter gosh.hub.tmp matches 1 if score #started gosh.hub.tmp matches 0 if data storage gosh_protocol:call result unless data storage gosh_protocol:call result{ok:1b} unless data storage gosh_protocol:call result{ok:0b} run tellraw @s {"text":"章节模块返回了无法识别的回执，本次不会进入 204 室。","color":"red"}
execute if score #chapter gosh.hub.tmp matches 1 if score #started gosh.hub.tmp matches 0 unless data storage gosh_protocol:call result run tellraw @s {"text":"章节模块未响应，暂不能开始第一章。","color":"red"}
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
execute if score #chapter gosh.hub.tmp matches 0 if data storage gosh_protocol:catalog current.status[{id:"gosh_safehouse",state:"active"}] run playsound minecraft:ui.button.click master @s ~ ~ ~ 0.7 1.0
execute if score #chapter gosh.hub.tmp matches 0 if data storage gosh_protocol:catalog current.status[{id:"gosh_safehouse",state:"active"}] run title @s times 10 50 15
execute if score #chapter gosh.hub.tmp matches 0 if data storage gosh_protocol:catalog current.status[{id:"gosh_safehouse",state:"active"}] run title @s title {"text":"第一章 · 红沙账本","color":"gold","bold":true}
execute if score #chapter gosh.hub.tmp matches 0 if data storage gosh_protocol:catalog current.status[{id:"gosh_safehouse",state:"active"}] run title @s subtitle {"text":"汽车旅馆 204 室","color":"gray"}
execute if score #chapter gosh.hub.tmp matches 0 if data storage gosh_protocol:catalog current.status[{id:"gosh_safehouse",state:"active"}] run function #gosh_hub:safehouse_tp
execute if score #chapter gosh.hub.tmp matches 0 if data storage gosh_protocol:catalog current.status[{id:"gosh_safehouse",state:"active"}] run scoreboard players set #started gosh.hub.tmp 1
execute if score #chapter gosh.hub.tmp matches 0 if score #started gosh.hub.tmp matches 0 run tellraw @s {"text":"尚未安装或启用安全屋模块（gosh_safehouse），无法进入 204 室。","color":"red"}
execute if score #started gosh.hub.tmp matches 0 run scoreboard players set @s gosh_hub 0
execute if score #started gosh.hub.tmp matches 0 run scoreboard players enable @s gosh_hub
