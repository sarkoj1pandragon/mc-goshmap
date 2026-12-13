# @s 是本次传送的临时目标。目标区块无需预先加载。
data modify entity @s Pos set from storage gosh_hub:runtime target.pos
execute store success storage gosh_hub:runtime arrived byte 1 run tp @a[tag=gosh.hub.traveler,limit=1] @s
kill @s
