# 每次加载都重新登记，不覆盖持久状态。
data modify storage gosh_hub:runtime info set value {id:"gosh_hub",state:"blocked",missing:[],optional_missing:[]}
data modify storage gosh_protocol:call packet set value {"id":"gosh_hub","name":"起始小屋","version":"1.2","required":["gosh_core"],"optional":["gosh_loadout","gosh_safehouse","gosh_chapter"],"mode":"auto"}
function gosh_core:api/register
