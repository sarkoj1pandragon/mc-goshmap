# 只在调试跳关已提交后执行，沿用原局号。不要改另一处箱子或本局彩蛋。
execute unless data storage gosh_chapter:work jump{stage:10} unless data storage gosh_chapter:work jump{stage:15} unless data storage gosh_chapter:work jump{stage:30} unless data storage gosh_chapter:work jump{stage:40} run return 0
data modify storage gosh_protocol:call packet set value {from:"gosh_chapter"}
data modify storage gosh_protocol:call packet.run_id set from storage gosh_chapter:state run.id
execute if data storage gosh_chapter:state run{scene:"s1"} run data remove storage gosh_chapter:state run.closed_15
execute if data storage gosh_chapter:state run{scene:"s1"} run data modify storage gosh_protocol:call packet.box set value "garage"
execute if data storage gosh_chapter:state run{scene:"s2"} run data remove storage gosh_chapter:state run.closed_40
execute if data storage gosh_chapter:state run{scene:"s2"} run data modify storage gosh_protocol:call packet.box set value "warehouse"
function #gosh_chapter:call/checkpoint/reset_box
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
