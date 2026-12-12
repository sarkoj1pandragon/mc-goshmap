data modify storage gosh_protocol:call packet set value {from:"motel_204"}
execute store result storage gosh_protocol:call packet.tier int 1 run scoreboard players get #tier gosh.sh.diff
data remove storage gosh_protocol:call result
function #gosh_safehouse:loadout_set_difficulty
execute if data storage gosh_protocol:call result{ok:1b,tier:1} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"补给难度已设为「简单 · 充裕备弹」，下次整备时生效。","color":"green"}]
execute if data storage gosh_protocol:call result{ok:1b,tier:2} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"补给难度已设为「普通 · 标准备弹」，下次整备时生效。","color":"yellow"}]
execute if data storage gosh_protocol:call result{ok:1b,tier:3} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"补给难度已设为「困难 · 紧凑备弹」，下次整备时生效。","color":"red"}]
execute if data storage gosh_protocol:call result{ok:1b} run scoreboard players set @s gosh_sh 0
execute if data storage gosh_protocol:call result{ok:1b} run scoreboard players enable @s gosh_sh
execute unless data storage gosh_protocol:call result{ok:1b} run function gosh_safehouse:internal/ui/invalid_diff
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
