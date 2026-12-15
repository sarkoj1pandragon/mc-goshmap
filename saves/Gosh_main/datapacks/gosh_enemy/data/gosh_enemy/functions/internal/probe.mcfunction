data remove storage gosh_protocol:call online
function #gosh_enemy:probe
execute unless data storage gosh_protocol:call online run data modify storage gosh_enemy:runtime info set value {id:"gosh_enemy",state:"missing_core",missing:["gosh_core"]}
execute unless data storage gosh_protocol:call online run tellraw @a {"text":"[gosh_enemy] 缺少总管 gosh_core，已停用。","color":"red"}
data remove storage gosh_protocol:call online
