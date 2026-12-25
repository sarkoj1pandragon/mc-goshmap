# 仅用于独立副本，显式开一轮带装备的货仓测试。
data modify storage gosh_protocol:call packet set value {mode:"debug",stage:30,test_warehouse:1b}
function gosh_chapter:api/jump
function gosh_chapter:internal/jump/feedback
