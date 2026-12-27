execute if data storage gosh_chapter:state pending{warned:1b} run return 0
data modify storage gosh_chapter:state pending.warned set value 1b
tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"行程暂时中断，进度已保存。稍后自动重试。","color":"gray"}]
