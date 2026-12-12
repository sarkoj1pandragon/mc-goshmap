# 每次加载都重新询问，避免卸载总管后沿用上次的在线状态。
data remove storage gosh_protocol:call online
function #gosh_loadout:probe
execute unless data storage gosh_protocol:call online run data modify storage gosh_loadout:runtime info set value {id:"gosh_loadout",state:"missing_core",missing:["gosh_core"]}
execute unless data storage gosh_protocol:call online run tellraw @a {"text":"[gosh_loadout] 缺少总管包 gosh_core，功能未启用。","color":"red"}
data remove storage gosh_protocol:call online
