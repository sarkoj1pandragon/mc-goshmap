# 不撤销其他功能或地图维护者预先加入的常加载区块。
execute unless data storage gosh_chapter:state pending{kind:"epilogue"} run return 0
execute if data storage gosh_chapter:state pending{ticket:1b} in minecraft:overworld run forceload remove 45 -15
data remove storage gosh_chapter:state pending
