# RS-01 烟哨 Smoke · 正式角色入口
# 依据第一章敌人大全：9 HP、m9a4 15 发、guard 站位、响尾蛇皮肤。
# 先在目标位置点击「录点」，再点击「单点」生成。生成与名额、死亡记账仍由 gosh_enemy 处理。
execute unless data storage gosh_enemy:runtime {info:{state:"active"}} run return 0
execute unless entity @s[type=minecraft:player] run return 0
data modify storage gosh_enemy:runtime ui set value {scene:"test_a",zone:"main",id:"p1",post:"guard",required:0b,actor_id:"RS-01",wave:[{actor_id:"RS-01",post:"guard"},{actor_id:"RS-01",post:"guard"},{actor_id:"RS-01",post:"guard"}]}
data modify storage gosh_enemy:runtime owner set from entity @s UUID
data remove storage gosh_enemy:runtime reset_request
function gosh_enemy:internal/ui/show
tellraw @s [{"text":"RS-01 烟哨已选中。","color":"gold"},{"text":" 请选择点号后点击「录点」，再点击「单点」生成。","color":"gray"}]
