data modify storage gosh_checkpoint:runtime info set value {id:"gosh_checkpoint",state:"blocked",missing:[],optional_missing:[]}
data modify storage gosh_protocol:call packet set value {id:"gosh_checkpoint",name:"checkpoint",version:"0.1",mode:"auto",required:["gosh_core","gosh_loadout"],optional:["gosh_chapter","gosh_safehouse"]}
function gosh_core:api/register
# 避免缺少启动脚本时启用不完整的配给。仅物品读写函数依赖自定义物品。
data remove storage gosh_checkpoint:runtime items
function #gosh_checkpoint:items
