# 仅补齐缺失的备弹额度字段，保留测试期间已调整的数值。
execute unless data storage gosh_loadout:state quotas.t1.m700 run data modify storage gosh_loadout:state quotas.t1.m700 set value 72
execute unless data storage gosh_loadout:state quotas.t1.m9a4 run data modify storage gosh_loadout:state quotas.t1.m9a4 set value 120
execute unless data storage gosh_loadout:state quotas.t1.mp5a5 run data modify storage gosh_loadout:state quotas.t1.mp5a5 set value 180
execute unless data storage gosh_loadout:state quotas.t1.m870 run data modify storage gosh_loadout:state quotas.t1.m870 set value 72
execute unless data storage gosh_loadout:state quotas.t1.ak47 run data modify storage gosh_loadout:state quotas.t1.ak47 set value 180
execute unless data storage gosh_loadout:state quotas.t2.m700 run data modify storage gosh_loadout:state quotas.t2.m700 set value 36
execute unless data storage gosh_loadout:state quotas.t2.m9a4 run data modify storage gosh_loadout:state quotas.t2.m9a4 set value 60
execute unless data storage gosh_loadout:state quotas.t2.mp5a5 run data modify storage gosh_loadout:state quotas.t2.mp5a5 set value 120
execute unless data storage gosh_loadout:state quotas.t2.m870 run data modify storage gosh_loadout:state quotas.t2.m870 set value 36
execute unless data storage gosh_loadout:state quotas.t2.ak47 run data modify storage gosh_loadout:state quotas.t2.ak47 set value 120
execute unless data storage gosh_loadout:state quotas.t3.m700 run data modify storage gosh_loadout:state quotas.t3.m700 set value 20
execute unless data storage gosh_loadout:state quotas.t3.m9a4 run data modify storage gosh_loadout:state quotas.t3.m9a4 set value 36
execute unless data storage gosh_loadout:state quotas.t3.mp5a5 run data modify storage gosh_loadout:state quotas.t3.mp5a5 set value 60
execute unless data storage gosh_loadout:state quotas.t3.m870 run data modify storage gosh_loadout:state quotas.t3.m870 set value 20
execute unless data storage gosh_loadout:state quotas.t3.ak47 run data modify storage gosh_loadout:state quotas.t3.ak47 set value 60
