data modify storage gosh_protocol:call packet set value {query:1b}
data remove storage gosh_protocol:call result
function gosh_loadout:api/set_difficulty
execute if data storage gosh_protocol:call result{ok:1b,tier:1,locked:0b} run tellraw @s [{"text":"[GOSH 整备] ","color":"gold"},{"text":"当前补给难度：简单 · 充裕备弹（未锁定）","color":"green"}]
execute if data storage gosh_protocol:call result{ok:1b,tier:1,locked:1b} run tellraw @s [{"text":"[GOSH 整备] ","color":"gold"},{"text":"当前补给难度：简单 · 充裕备弹（已锁定）","color":"gray"}]
execute if data storage gosh_protocol:call result{ok:1b,tier:2,locked:0b} run tellraw @s [{"text":"[GOSH 整备] ","color":"gold"},{"text":"当前补给难度：普通 · 标准备弹（未锁定）","color":"yellow"}]
execute if data storage gosh_protocol:call result{ok:1b,tier:2,locked:1b} run tellraw @s [{"text":"[GOSH 整备] ","color":"gold"},{"text":"当前补给难度：普通 · 标准备弹（已锁定）","color":"gray"}]
execute if data storage gosh_protocol:call result{ok:1b,tier:3,locked:0b} run tellraw @s [{"text":"[GOSH 整备] ","color":"gold"},{"text":"当前补给难度：困难 · 紧凑备弹（未锁定）","color":"red"}]
execute if data storage gosh_protocol:call result{ok:1b,tier:3,locked:1b} run tellraw @s [{"text":"[GOSH 整备] ","color":"gold"},{"text":"当前补给难度：困难 · 紧凑备弹（已锁定）","color":"gray"}]
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
