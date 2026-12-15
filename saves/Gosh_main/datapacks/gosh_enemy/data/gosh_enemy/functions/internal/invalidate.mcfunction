# 先提交新上下文，再处理旧实体。旧点和波次用轮号隔离。
data modify storage gosh_enemy:work s.members set value []
function gosh_enemy:internal/commit
function gosh_enemy:internal/info
execute as @e[type=tacznpcs:npc,tag=gosh.en.owned] if score @s gosh.en.scene = #scene gosh.en.tmp at @s run function gosh_enemy:internal/entity/stale
