execute if data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"整备模块已停用。当前仅展示样品。","color":"gray"}]
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"未安装整备模块。当前仅展示样品。","color":"gray"}]
