# RS-03 巡逻仔 Coyote · 正式角色入口
# 需先安装客户端模板 rs_03_coyote 并执行管理员登记。
# 录点后点「单点」生成；名额与死亡记账仍由 gosh_enemy 处理。
execute unless data storage gosh_enemy:runtime {info:{state:"active"}} run return 0
execute unless entity @s[type=minecraft:player] run return 0
data modify storage gosh_enemy:runtime ui set value {scene:"test_a",zone:"main",id:"p1",post:"roam",required:0b,actor_id:"RS-03",wave:[{actor_id:"RS-03",post:"roam"},{actor_id:"RS-03",post:"roam"},{actor_id:"RS-03",post:"roam"}]}
data modify storage gosh_enemy:runtime owner set from entity @s UUID
data remove storage gosh_enemy:runtime reset_request
function gosh_enemy:internal/ui/show
tellraw @s [{"text":"RS-03 巡逻仔已选中。","color":"gold"},{"text":" 请选择点号后点击「录点」，再点击「单点」生成。","color":"gray"}]
