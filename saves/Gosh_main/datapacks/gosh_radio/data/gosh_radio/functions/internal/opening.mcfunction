# 同一局只在首次进入 204 室时播新闻。重载和同局跳回 204 不重播。
execute store success score #opening gosh.ra.tmp run data modify storage gosh_radio:state opening_run set from storage gosh_radio:work frame.run_id
execute unless score #opening gosh.ra.tmp matches 1 run return 0
data modify storage gosh_radio:work out.lines append value {channel:0,priority:2,tv:1b,ticks:80,text:"芝加哥警方证实，Morreli 父子近日身亡。"}
data modify storage gosh_radio:work out.lines append value {channel:0,priority:2,tv:1b,ticks:60,text:"其子 Tony 此前曾遭绑架。"}
data modify storage gosh_radio:work out.lines append value {channel:0,priority:2,ticks:66,text:"听说是 Vinnie 接的救人单。"}
data modify storage gosh_radio:work out.lines append value {channel:0,priority:2,ticks:68,text:"儿子救回来了，父子俩却都没了。"}
data modify storage gosh_radio:work out.lines append value {channel:0,priority:2,ticks:56,text:"但愿他提前收了钱。"}
# 提前领档案时，整备消息只替换这句尚未读完的提醒。
data modify storage gosh_radio:work out.lines append value {channel:0,priority:1,ticks:70,text:"行了，Judge。你的单子在桌上。"}
