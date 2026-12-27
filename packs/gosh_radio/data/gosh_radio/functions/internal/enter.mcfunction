function gosh_radio:internal/idle
scoreboard players set #ambient gosh.ra.tmp 0
execute if data storage gosh_radio:work frame.settled run return 0
execute if data storage gosh_radio:work frame{stage:0} run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"桌上有份急单。先看悬赏档案。"}
execute if data storage gosh_radio:work frame{stage:10} run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"当心，广告牌上有狙击手。"}
execute if data storage gosh_radio:work frame{stage:15} unless data storage gosh_radio:work frame{card_eligible:1b} run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"先补给。车库西北角有暗门，下楼穿过酒窖。"}
execute if data storage gosh_radio:work frame{stage:20} run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"往南回到公路。车在加油站外等你。"}
execute if data storage gosh_radio:work frame{stage:30} run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"铁锈环只认卡不认人。配电房在侧边，先切电更稳。"}
execute if data storage gosh_radio:work frame{stage:40} unless data storage gosh_radio:work frame.power_cut unless data storage gosh_radio:work frame.warehouse.breached run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"走二楼能绕开监控。北侧防爆门用 C4 炸。"}
execute if data storage gosh_radio:work frame{stage:40} if data storage gosh_radio:work frame.power_cut unless data storage gosh_radio:work frame.warehouse.breached run data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,text:"主仓警报停了。去北侧防爆门安放 C4。"}
execute if data storage gosh_radio:work frame{stage:50} run data modify storage gosh_radio:work out.lines append value {channel:0,priority:2,text:"账本到手！后门皮卡发动了，冲出去直接撤。"}
