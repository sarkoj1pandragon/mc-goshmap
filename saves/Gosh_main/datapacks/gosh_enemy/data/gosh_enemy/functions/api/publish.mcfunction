execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_chapter"}] run data modify storage gosh_enemy:runtime info.optional_missing append value "gosh_chapter"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_alarm"}] run data modify storage gosh_enemy:runtime info.optional_missing append value "gosh_alarm"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_radio"}] run data modify storage gosh_enemy:runtime info.optional_missing append value "gosh_radio"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] run data modify storage gosh_enemy:runtime info.optional_missing append value "gosh_loadout"
execute unless data storage gosh_enemy:state enabled run data modify storage gosh_enemy:state enabled set value 1b
execute if data storage gosh_enemy:runtime {info:{state:"standby"}} if data storage gosh_enemy:state {enabled:1b} run function gosh_enemy:internal/start
