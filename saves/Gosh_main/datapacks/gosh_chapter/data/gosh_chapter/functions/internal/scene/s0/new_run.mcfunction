function gosh_chapter:internal/jump/start
function gosh_chapter:internal/scene/s0/respawn
function gosh_chapter:internal/ration/initial
function gosh_chapter:internal/book/issue
playsound minecraft:ui.button.click master @s ~ ~ ~ 0.7 1.0
title @s times 10 50 15
title @s title {"text":"第一章 · 红沙账本","color":"gold","bold":true}
title @s subtitle {"text":"汽车旅馆 204 室","color":"gray"}
data modify storage gosh_protocol:call result set value {ok:1b,stage:0,arrival:"verified"}
data modify storage gosh_protocol:call result.run_id set from storage gosh_chapter:state run.id
