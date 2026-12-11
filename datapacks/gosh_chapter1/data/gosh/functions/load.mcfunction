# gosh:load — 世界加载 / /reload 时执行
# 用 storage 标记做幂等：只有第一次真正初始化，之后 /reload 不会重复 add 计分板
execute unless data storage gosh:meta init run function gosh:init
