# 每个包只在首次满足依赖时进入 ready。无进展即停，循环依赖保持阻塞。
data remove storage gosh_core:runtime changed
function #gosh_core:resolve
execute if data storage gosh_core:runtime changed run function gosh_core:internal/resolve
