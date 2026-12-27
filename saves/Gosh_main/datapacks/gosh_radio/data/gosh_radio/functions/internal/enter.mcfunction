function gosh_radio:internal/idle
scoreboard players set #ambient gosh.ra.tmp 0
execute if data storage gosh_radio:work frame.settled run return 0
execute if data storage gosh_radio:work frame{stage:0} run function gosh_radio:internal/opening
execute if data storage gosh_radio:work frame{stage:10} run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"当心，广告牌上有狙击手。"}
execute if data storage gosh_radio:work frame{stage:15} unless data storage gosh_radio:work frame{card_eligible:1b} run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"车库有补给。西北角的暗门通往酒窖。"}
execute if data storage gosh_radio:work frame{stage:20} run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"往南走。你的车还停在公路边。"}
execute if data storage gosh_radio:work frame{stage:30} run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"铁锈环只认卡不认人。想摸进去，先去西边拉闸。"}
execute if data storage gosh_radio:work frame{stage:40} unless data storage gosh_radio:work frame.power_cut unless data storage gosh_radio:work frame.warehouse.breached run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"走二楼，避开监控。北边那扇门得用 C4。"}
execute if data storage gosh_radio:work frame{stage:40} if data storage gosh_radio:work frame.power_cut unless data storage gosh_radio:work frame.warehouse.breached run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"看见北边的防爆门了吗？把 C4 贴上去。"}
execute if data storage gosh_radio:work frame{stage:50} run data modify storage gosh_radio:work out.lines append value {channel:0,priority:2,text:"皮卡在后门等你。快上车！"}
