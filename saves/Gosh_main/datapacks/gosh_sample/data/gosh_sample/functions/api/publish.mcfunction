# 总管已完成依赖解析，本阶段再检查可选能力。
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_radio"}] run data modify storage gosh_sample:runtime info.optional_missing append value "gosh_radio"
execute if data storage gosh_sample:runtime {info:{state:"standby"}} unless data storage gosh_sample:state enabled run data modify storage gosh_sample:state enabled set value 0b
execute if data storage gosh_sample:runtime {info:{state:"standby"}} if data storage gosh_sample:state {enabled:1b} run function gosh_sample:internal/start
