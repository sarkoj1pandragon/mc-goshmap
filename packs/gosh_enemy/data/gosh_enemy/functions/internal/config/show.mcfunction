data modify storage gosh_enemy:config view.current set from storage gosh_enemy:config view.rows[0]
data modify storage gosh_enemy:config view.chamber set value "否"
execute if data storage gosh_enemy:config view.current{chamber:1b} run data modify storage gosh_enemy:config view.chamber set value "是"
data modify storage gosh_enemy:config view.sight set value "—"
execute if data storage gosh_enemy:config view.current.sight run data modify storage gosh_enemy:config view.sight set from storage gosh_enemy:config view.current.sight
tellraw @s [{"text":""},{"nbt":"view.current.name","storage":"gosh_enemy:config","color":"gold"},{"text":"  ","color":"gray"},{"nbt":"view.current.hp","storage":"gosh_enemy:config","color":"green"},{"text":" / ","color":"gray"},{"nbt":"view.current.speed","storage":"gosh_enemy:config","color":"white"},{"text":" / ","color":"gray"},{"nbt":"view.current.ammo","storage":"gosh_enemy:config","color":"white"},{"text":" / ","color":"gray"},{"nbt":"view.chamber","storage":"gosh_enemy:config","color":"white"},{"text":" / ","color":"gray"},{"nbt":"view.current.follow","storage":"gosh_enemy:config","color":"white"},{"text":" / ","color":"gray"},{"nbt":"view.sight","storage":"gosh_enemy:config","color":"white"}]
data remove storage gosh_enemy:config view.rows[0]
execute if data storage gosh_enemy:config view.rows[0] run function gosh_enemy:internal/config/show
