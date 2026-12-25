# 每次抵达或真实重试只恢复一次，丢弃后不会每刻刷卡。
execute unless data storage gosh_interact:work task.visit run return 0
execute unless data storage gosh_interact:work task{card_verified:1b} run return 0
execute store success score #new gosh.it.tmp run data modify storage gosh_interact:state restored set from storage gosh_interact:work task.visit
execute unless score #new gosh.it.tmp matches 1 run return 0
function gosh_interact:internal/card/grant
