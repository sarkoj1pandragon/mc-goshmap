# 此时总管尚未 report，仅检查 ready。
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_enemy"}] run data modify storage gosh_safehouse:runtime info.optional_missing append value "gosh_enemy"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] run data modify storage gosh_safehouse:runtime info.optional_missing append value "gosh_loadout"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_chapter"}] run data modify storage gosh_safehouse:runtime info.optional_missing append value "gosh_chapter"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_checkpoint"}] run data modify storage gosh_safehouse:runtime info.optional_missing append value "gosh_checkpoint"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_radio"}] run data modify storage gosh_safehouse:runtime info.optional_missing append value "gosh_radio"
execute if data storage gosh_safehouse:runtime {info:{state:"standby"}} unless data storage gosh_safehouse:state enabled run data modify storage gosh_safehouse:state enabled set value 1b
execute if data storage gosh_safehouse:runtime {info:{state:"standby"}} if data storage gosh_safehouse:state {enabled:1b} run function gosh_safehouse:internal/start
