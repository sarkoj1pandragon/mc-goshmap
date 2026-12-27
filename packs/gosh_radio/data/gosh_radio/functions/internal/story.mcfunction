# 一次领取只播一句。重开的旧请求不能送到新局。
execute if data storage gosh_radio:runtime pending store success score #stale gosh.ra.tmp run data modify storage gosh_radio:runtime pending set from storage gosh_radio:work out.key
execute if data storage gosh_radio:work frame{stage:0} if data storage gosh_radio:runtime pending if score #stale gosh.ra.tmp matches 0 run data modify storage gosh_radio:work out.lines append value {channel:0,priority:2,text:"老规矩，选好枪，出门上车。"}
execute if data storage gosh_radio:work frame.settled if score #new gosh.ra.tmp matches 1 if data storage gosh_radio:state last.key{stage:50} unless data storage gosh_radio:state last.key.finished run function gosh_radio:internal/clear
execute if data storage gosh_radio:work frame.settled run return 0
# 已有的事实不能在检查点重建时当作刚发生的事件。
execute if score #new gosh.ra.tmp matches 0 run function gosh_radio:internal/changes
execute if data storage gosh_radio:work frame.ringing unless data storage gosh_radio:state last.ringing run function gosh_radio:internal/intercept
execute unless score #ambient gosh.ra.tmp matches 45.. if data storage gosh_radio:work frame.guards run function gosh_radio:internal/ambient
