execute store result score #count gosh.cp.tmp run data get storage gosh_checkpoint:work kits[0].Count
scoreboard players operation #sum gosh.cp.tmp += #count gosh.cp.tmp
# 只会补到 4 个。原版 give 也能合并副手的无标签同类堆，已有堆时不用新格。
execute unless data storage gosh_checkpoint:work kits[0].tag run scoreboard players set #reserve gosh.cp.tmp 0
data remove storage gosh_checkpoint:work kits[0]
execute if data storage gosh_checkpoint:work kits[0] run function gosh_checkpoint:internal/kit/stack
