# gosh:load — 世界加载 / /reload 时执行
# 用 storage 版本号做幂等：版本变了才重建计分板 / 初始化（改 init 时记得把版本号 +1）
execute unless data storage gosh:meta {version:2} run function gosh:init
