# 兼容别名，转调统一的补给难度调整接口。
execute if data storage gosh_loadout:runtime {info:{state:"active"}} run function gosh_loadout:internal/entry/set_difficulty
