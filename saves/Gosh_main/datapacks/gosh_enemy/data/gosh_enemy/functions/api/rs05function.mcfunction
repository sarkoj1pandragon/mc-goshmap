# RS-05 无线电手 Static · 正式角色入口
# 需先安装客户端模板 rs_05_static 并执行管理员登记。
# 录点后点「单点」生成；名额与死亡记账仍由 gosh_enemy 处理。
execute unless data storage gosh_enemy:runtime {info:{state:"active"}} run return 0
execute unless entity @s[type=minecraft:player] run return 0
data modify storage gosh_enemy:runtime ui set value {scene:"test_a",zone:"main",id:"p1",post:"hold",required:0b,actor_id:"RS-05",wave:[{actor_id:"RS-05",post:"hold"},{actor_id:"RS-05",post:"hold"},{actor_id:"RS-05",post:"hold"}]}
data modify storage gosh_enemy:runtime owner set from entity @s UUID
data remove storage gosh_enemy:runtime reset_request
function gosh_enemy:internal/ui/show
tellraw @s [{"text":"RS-05 无线电手已选中。","color":"gold"},{"text":" 请选择点号后点击「录点」，再点击「单点」生成。","color":"gray"}]
