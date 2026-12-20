# RS-01 烟哨 Smoke · 正式角色入口
# 需先安装客户端模板 rs_01_smoke 并执行管理员登记。
# 录点后点「单点」生成；名额与死亡记账仍由 gosh_enemy 处理。
execute unless data storage gosh_enemy:runtime {info:{state:"active"}} run return 0
execute unless entity @s[type=minecraft:player] run return 0
data modify storage gosh_enemy:runtime ui set value {scene:"test_a",zone:"main",id:"p1",post:"guard",required:0b,actor_id:"RS-01",wave:[{actor_id:"RS-01",post:"guard"},{actor_id:"RS-01",post:"guard"},{actor_id:"RS-01",post:"guard"}]}
data modify storage gosh_enemy:runtime owner set from entity @s UUID
data remove storage gosh_enemy:runtime reset_request
function gosh_enemy:internal/ui/show
tellraw @s [{"text":"RS-01 烟哨已选中。","color":"gold"},{"text":" 选择站岗或定点，点击「录点」后再点「单点」测试换弹后开火。单点不启用正式关卡的视野限制。","color":"gray"}]
