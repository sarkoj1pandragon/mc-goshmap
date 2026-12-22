execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_enemy"}] run data modify storage gosh_spawn:runtime info.missing append value "gosh_enemy"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_chapter"}] run data modify storage gosh_spawn:runtime info.optional_missing append value "gosh_chapter"
execute unless data storage gosh_spawn:state enabled run data modify storage gosh_spawn:state enabled set value 1b
execute if data storage gosh_spawn:runtime info{state:"standby"} if data storage gosh_spawn:state {enabled:1b} run function gosh_spawn:internal/start
