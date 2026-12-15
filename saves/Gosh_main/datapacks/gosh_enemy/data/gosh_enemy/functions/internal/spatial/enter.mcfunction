# 内部发起，勿占用公共 packet / result。即使失败也要先锁本次边沿。
scoreboard players operation @s gosh.en.edge = #edge gosh.en.tmp
function gosh_enemy:internal/scene
function gosh_enemy:internal/zone
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work s{cleared:1b} run return 0
execute if data storage gosh_enemy:work s{stopped:1b} run return 0
data remove storage gosh_enemy:work single
function gosh_enemy:internal/spawn/batch
