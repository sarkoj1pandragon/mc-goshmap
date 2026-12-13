# 总管已完成依赖解析，本阶段再检查可选能力。

execute if data storage gosh_hub:runtime {info:{state:"standby"}} unless data storage gosh_hub:state enabled run data modify storage gosh_hub:state enabled set value 1b
execute if data storage gosh_hub:runtime {info:{state:"standby"}} if data storage gosh_hub:state {enabled:1b} run function gosh_hub:internal/start
