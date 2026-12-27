# 警报灯重复鸣响不再播报。切区时的残留红条由完整凭据过滤。
execute if data storage gosh_radio:work frame{stage:10} run data modify storage gosh_radio:work out.lines append value {channel:1,priority:2,text:"加油站出事！公路上的都回来！"}
execute if data storage gosh_radio:work frame{stage:15} unless data storage gosh_radio:work frame{card_eligible:1b} run data modify storage gosh_radio:work out.lines append value {channel:2,priority:1,text:"交易室有动静，先护住先生！"}
execute if data storage gosh_radio:work frame{stage:15,card_eligible:1b} run data modify storage gosh_radio:work out.lines append value {channel:1,priority:1,text:"封住酒窖，别让人跑了！"}
execute if data storage gosh_radio:work frame{stage:30,source:"front"} run data modify storage gosh_radio:work out.lines append value {channel:3,priority:2,text:"正门卷帘开了！外围去堵住他！"}
execute if data storage gosh_radio:work frame{stage:30} unless data storage gosh_radio:work frame{source:"front"} run data modify storage gosh_radio:work out.lines append value {channel:3,priority:1,text:"外围有入侵，守住主仓入口！"}
execute if data storage gosh_radio:work frame{stage:40} unless data storage gosh_radio:work frame.power_cut unless data storage gosh_radio:work frame.warehouse.breached unless data storage gosh_radio:work frame.warehouse.fuse run data modify storage gosh_radio:work out.lines append value {channel:3,priority:1,text:"主仓有动静，封死走廊！"}
