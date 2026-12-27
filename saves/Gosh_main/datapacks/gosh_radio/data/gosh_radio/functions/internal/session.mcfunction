# 局号 + 访问号可区分同一检查点的原地重试。结案也单独换键，清掉未读战斗台词。
execute unless data storage gosh_radio:work frame.playable unless data storage gosh_radio:work frame.settled run return 0
data modify storage gosh_radio:work out.key set value {visit:0}
data modify storage gosh_radio:work out.key.run_id set from storage gosh_radio:work frame.run_id
data modify storage gosh_radio:work out.key.stage set from storage gosh_radio:work frame.stage
execute if data storage gosh_radio:work frame.visit run data modify storage gosh_radio:work out.key.visit set from storage gosh_radio:work frame.visit
# 过场保留 CP-50 会话，输出静音。揭幕时才切换 finished，触发一次片尾通讯和配乐。
execute if data storage gosh_radio:work frame.settled unless data storage gosh_radio:work frame.epilogue run data modify storage gosh_radio:work out.key.finished set value 1b
data modify storage gosh_radio:work previous set value {}
execute if data storage gosh_radio:state last.key run data modify storage gosh_radio:work previous set from storage gosh_radio:state last.key
execute store success score #new gosh.ra.tmp run data modify storage gosh_radio:work previous set from storage gosh_radio:work out.key
execute if score #new gosh.ra.tmp matches 1 run function gosh_radio:internal/enter
execute unless data storage gosh_radio:work frame.settled if data storage gosh_radio:work frame.radio_context.zone_epoch unless data storage gosh_radio:work frame.radio_context{zone:"off"} run function gosh_radio:internal/signals
execute unless data storage gosh_radio:work frame.epilogue run function gosh_radio:internal/music
execute unless data storage gosh_radio:work frame.epilogue run function gosh_radio:internal/story
# 只持久化用于边沿判断的值，不保存仓库机关和整段会话。
data modify storage gosh_radio:state last set value {}
data modify storage gosh_radio:state last.key set from storage gosh_radio:work out.key
data modify storage gosh_radio:state last.music set from storage gosh_radio:work out.music
execute if data storage gosh_radio:work frame{card_eligible:1b} run data modify storage gosh_radio:state last.white set value 1b
execute if data storage gosh_radio:work frame{card_verified:1b} run data modify storage gosh_radio:state last.card set value 1b
execute if data storage gosh_radio:work frame.power_cut run data modify storage gosh_radio:state last.cut set value 1b
execute if data storage gosh_radio:work frame.warehouse.fuse run data modify storage gosh_radio:state last.fuse set value 1b
execute if data storage gosh_radio:work frame.warehouse.breached run data modify storage gosh_radio:state last.breach set value 1b
execute if data storage gosh_radio:work frame.warehouse.butcher_dead run data modify storage gosh_radio:state last.butcher set value 1b
execute if data storage gosh_radio:work frame.ringing run data modify storage gosh_radio:state last.ringing set value 1b
