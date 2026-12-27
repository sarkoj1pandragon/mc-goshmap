# 旅馆揭幕时随《尾灯向西》接入，一次发完四句，读回执时由客户端暂停字幕。
data modify storage gosh_radio:work out.lines append value {channel:0,priority:2,ticks:68,text:"尾款刚到，这单先算结了。"}
data modify storage gosh_radio:work out.lines append value {channel:0,priority:2,ticks:72,text:"等等……封底这暗记，我见过。"}
data modify storage gosh_radio:work out.lines append value {channel:0,priority:2,ticks:76,text:"银溪镇，南方联合的地盘。"}
data modify storage gosh_radio:work out.lines append value {channel:0,priority:2,ticks:84,text:"Judge，咱们怕是接错单了。"}
