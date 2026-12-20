# 初次接管旧版 1.1。用成员 ID 校验旧区归属，未加载成员在重载时同样核对。
data modify storage gosh_enemy:work adopting set from storage gosh_enemy:state field.members
execute if data storage gosh_enemy:work adopting[0] run function gosh_enemy:internal/field/adopt_next
data modify storage gosh_enemy:work s.adopted set value 1b
