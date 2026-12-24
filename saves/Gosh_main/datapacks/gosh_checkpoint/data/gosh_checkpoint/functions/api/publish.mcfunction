execute unless data storage gosh_checkpoint:runtime {items:1b} run data modify storage gosh_checkpoint:runtime info.missing append value "gosh:medkit_field"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] run data modify storage gosh_checkpoint:runtime info.missing append value "gosh_loadout"
execute if data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] unless data storage gosh_protocol:catalog current.packages[{id:"gosh_loadout",reserve_slot:1b}] run data modify storage gosh_checkpoint:runtime info.missing append value "gosh_loadout/reserve_slot"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_chapter"}] run data modify storage gosh_checkpoint:runtime info.optional_missing append value "gosh_chapter"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_safehouse"}] run data modify storage gosh_checkpoint:runtime info.optional_missing append value "gosh_safehouse"
execute unless data storage gosh_checkpoint:state enabled run data modify storage gosh_checkpoint:state enabled set value 1b
scoreboard objectives add gosh.cp.tmp dummy
scoreboard players set #tick gosh.cp.tmp 0
execute if data storage gosh_checkpoint:runtime info{state:"standby"} if data storage gosh_checkpoint:state {enabled:1b} run data modify storage gosh_checkpoint:runtime info.state set value "active"
