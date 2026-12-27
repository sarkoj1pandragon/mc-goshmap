# 警报灯重复鸣响不再播报。切区时的残留红条由完整凭据过滤。
execute if data storage gosh_radio:work frame{stage:10} run data modify storage gosh_radio:work out.lines append value {channel:1,priority:2,text:"站里出事了！公路上的全回来！"}
execute if data storage gosh_radio:work frame{stage:15} unless data storage gosh_radio:work frame{card_eligible:1b} run data modify storage gosh_radio:work out.lines append value {channel:2,priority:1,text:"交易室有情况。护好先生。"}
execute if data storage gosh_radio:work frame{stage:15,card_eligible:1b} run data modify storage gosh_radio:work out.lines append value {channel:1,priority:1,text:"封住酒窖，别让人跑了！"}
execute if data storage gosh_radio:work frame{stage:30,source:"front"} run data modify storage gosh_radio:work out.lines append value {channel:3,priority:2,text:"正门卷帘升了。外勤，去门口拦人。"}
execute if data storage gosh_radio:work frame{stage:30} unless data storage gosh_radio:work frame{source:"front"} run data modify storage gosh_radio:work out.lines append value {channel:3,priority:1,text:"有人进了院子。各岗守住仓门。"}
execute if data storage gosh_radio:work frame{stage:40} unless data storage gosh_radio:work frame.power_cut unless data storage gosh_radio:work frame.warehouse.breached unless data storage gosh_radio:work frame.warehouse.fuse run data modify storage gosh_radio:work out.lines append value {channel:3,priority:1,text:"主仓有情况。各岗守住走廊。"}
