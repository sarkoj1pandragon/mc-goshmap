# 每次加载都重新询问，避免卸载总管后沿用上次的在线状态。
data remove storage gosh_protocol:call online
function #gosh_hub:probe
execute unless data storage gosh_protocol:call online run data modify storage gosh_hub:runtime info set value {id:"gosh_hub",state:"missing_core",missing:["gosh_core"],optional_missing:[]}
execute unless data storage gosh_protocol:call online run tellraw @a {"text":"[gosh_hub] 缺少总管包 gosh_core，功能未启用。","color":"red"}
data remove storage gosh_protocol:call online

# 清除上次执行的临时数据，不能清除由总管回调写入的 info。
data remove storage gosh_hub:runtime site_ready
data remove storage gosh_hub:runtime target
data remove storage gosh_hub:runtime source
data remove storage gosh_hub:runtime arrived
