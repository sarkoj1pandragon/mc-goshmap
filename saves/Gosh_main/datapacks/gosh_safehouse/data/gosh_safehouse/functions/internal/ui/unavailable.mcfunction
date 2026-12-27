execute if data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] run tellraw @s [{"text":"[武器架] ","color":"gold"},{"text":"整备包未启用，架上的枪只能看。","color":"gray"}]
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] run tellraw @s [{"text":"[武器架] ","color":"gold"},{"text":"缺少整备包，架上的枪只能看。","color":"gray"}]
