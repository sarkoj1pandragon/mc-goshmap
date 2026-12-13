# 在移动前暂存来源，传送成功后才写回持久记录。
data modify storage gosh_hub:runtime source set value {}
data modify storage gosh_hub:runtime source.pos set from entity @s Pos
data modify storage gosh_hub:runtime source.dim set from entity @s Dimension
