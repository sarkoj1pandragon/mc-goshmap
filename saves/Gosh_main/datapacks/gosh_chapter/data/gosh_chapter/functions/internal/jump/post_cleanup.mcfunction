# 重生回调或跨区传送后等待区块与实体稳定，再补清一次碎玻璃和掉落物。
scoreboard players remove #cleanup_wait gosh.ch.tmp 1
execute unless score #cleanup_wait gosh.ch.tmp matches 0 run return 0
function gosh_chapter:internal/restart/restore_glass
kill @e[type=minecraft:item]
