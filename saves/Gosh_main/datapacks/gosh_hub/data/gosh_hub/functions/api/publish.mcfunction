# 总管已完成依赖解析，本阶段再检查可选能力。
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] run data modify storage gosh_hub:runtime info.optional_missing append value "gosh_loadout"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_safehouse"}] run data modify storage gosh_hub:runtime info.optional_missing append value "gosh_safehouse"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_chapter"}] run data modify storage gosh_hub:runtime info.optional_missing append value "gosh_chapter"

execute if data storage gosh_hub:runtime {info:{state:"standby"}} unless data storage gosh_hub:state enabled run data modify storage gosh_hub:state enabled set value 1b
execute if data storage gosh_hub:runtime {info:{state:"standby"}} if data storage gosh_hub:state {enabled:1b} run function gosh_hub:internal/start
