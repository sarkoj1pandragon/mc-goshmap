# 依赖解析完成后发布；仅 standby 且已启用时自动激活。游戏流程仍只经 api/start 开始。
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_hub"}] run data modify storage gosh_chapter:runtime info.optional_missing append value "gosh_hub"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_safehouse"}] run data modify storage gosh_chapter:runtime info.optional_missing append value "gosh_safehouse"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] run data modify storage gosh_chapter:runtime info.optional_missing append value "gosh_loadout"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_enemy"}] run data modify storage gosh_chapter:runtime info.optional_missing append value "gosh_enemy"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_spawn"}] run data modify storage gosh_chapter:runtime info.optional_missing append value "gosh_spawn"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_alarm"}] run data modify storage gosh_chapter:runtime info.optional_missing append value "gosh_alarm"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_checkpoint"}] run data modify storage gosh_chapter:runtime info.optional_missing append value "gosh_checkpoint"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_interact"}] run data modify storage gosh_chapter:runtime info.optional_missing append value "gosh_interact"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_radio"}] run data modify storage gosh_chapter:runtime info.optional_missing append value "gosh_radio"
execute if data storage gosh_chapter:runtime {info:{state:"standby"}} if data storage gosh_chapter:state {enabled:1b} run function gosh_chapter:internal/start
data modify storage gosh_protocol:call packet set from storage gosh_chapter:runtime info
function gosh_core:api/publish
