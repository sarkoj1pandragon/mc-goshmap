# 每段只留一次短通话。没有在岗敌人时不走计时，交火和任务推进后不补播闲聊。
scoreboard players add #ambient gosh.ra.tmp 1
execute unless score #ambient gosh.ra.tmp matches 45 run return 0
execute if data storage gosh_radio:work out{music:3} run return 0
execute if data storage gosh_radio:work out.lines[0] run return 0
execute if data storage gosh_radio:work frame{stage:10} run data modify storage gosh_radio:work out.lines append value {channel:1,priority:0,text:"油泵那边绕一圈，别偷懒。"}
execute if data storage gosh_radio:work frame{stage:15} unless data storage gosh_radio:work frame{card_eligible:1b} run data modify storage gosh_radio:work out.lines append value {channel:2,priority:0,text:"先生，后门的车准备好了。"}
execute if data storage gosh_radio:work frame{stage:30} unless data storage gosh_radio:work frame.power_cut unless data storage gosh_radio:work frame.warehouse.used run data modify storage gosh_radio:work out.lines append value {channel:3,priority:0,text:"铁丝网内侧，一切正常。"}
execute if data storage gosh_radio:work frame{stage:40} unless data storage gosh_radio:work frame.power_cut unless data storage gosh_radio:work frame.warehouse.lens_dead unless data storage gosh_radio:work frame.warehouse.fuse unless data storage gosh_radio:work frame.warehouse.breached run data modify storage gosh_radio:work out.lines append value {channel:3,priority:0,text:"三号屏闪过个人影，外围去看看。"}
