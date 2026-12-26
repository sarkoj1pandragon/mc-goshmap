# 只在门体需要变化时请求脚本静默切换两半门。旧版红石块也由脚本原位恢复。
execute if entity @s[tag=gosh.it.secret_open] run tag @s remove gosh.it.secret_open
execute if entity @s[tag=gosh.it.secret_shut] run tag @s remove gosh.it.secret_shut
execute unless block 411 0 -83 framedblocks:framed_iron_door[half=lower] run return 0
execute unless block 411 1 -83 framedblocks:framed_iron_door[half=upper] run return 0
execute if data storage gosh_interact:work task{playable:1b,scene:"s2",bleach_doors:{secret:1b}} if block 411 -1 -83 minecraft:polished_deepslate if block 411 0 -83 framedblocks:framed_iron_door[open=true,powered=false] if block 411 1 -83 framedblocks:framed_iron_door[open=true,powered=false] run return 0
execute if data storage gosh_interact:work task{playable:1b,scene:"s2",bleach_doors:{secret:1b}} run tag @s add gosh.it.secret_open
execute if entity @s[tag=gosh.it.secret_open] run return 0
execute if block 411 -1 -83 minecraft:polished_deepslate if block 411 0 -83 framedblocks:framed_iron_door[open=false,powered=false] if block 411 1 -83 framedblocks:framed_iron_door[open=false,powered=false] run return 0
tag @s add gosh.it.secret_shut
