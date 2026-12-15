# 每次加载都重新询问，避免卸载总管后沿用上次的在线状态。
data remove storage gosh_protocol:call online
function #gosh_sample:probe
execute unless data storage gosh_protocol:call online run data modify storage gosh_sample:runtime info set value {id:"gosh_sample",state:"missing_core",missing:["gosh_core"],optional_missing:[]}
execute unless data storage gosh_protocol:call online run tellraw @a {"text":"[gosh_sample] 缺少总管包 gosh_core，功能未启用。","color":"red"}
data remove storage gosh_protocol:call online
