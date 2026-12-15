execute if data storage gosh_chapter:state pending{warned:1b} run return 0
data modify storage gosh_chapter:state pending.warned set value 1b
tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"出车服务暂未完成，进度已保留，正在等待重试。","color":"gray"}]