execute unless data storage gosh_protocol:catalog current.packages[0] run tellraw @s {"text":"[GOSH] 总管就绪，未安装功能包。","color":"yellow"}
execute if data storage gosh_protocol:catalog current.packages[0] run tellraw @s [{"text":"[GOSH] 功能包 "},{"nbt":"current.packages","storage":"gosh_protocol:catalog"},{"text":" 状态 "},{"nbt":"current.status","storage":"gosh_protocol:catalog"}]
