data remove storage gosh_protocol:call online
function #gosh_spawn:probe
execute unless data storage gosh_protocol:call online run data modify storage gosh_spawn:runtime info set value {id:"gosh_spawn",state:"missing_core",missing:["gosh_core"]}
execute unless data storage gosh_protocol:call online run tellraw @a {"text":"[gosh_spawn] 缺少总管 gosh_core，已停用。","color":"red"}
data remove storage gosh_protocol:call online
