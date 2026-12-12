# 每次加载都重新登记，不覆盖持久状态。
data modify storage gosh_safehouse:runtime info set value {id:"gosh_safehouse",state:"blocked",missing:[],optional_missing:[]}
data modify storage gosh_protocol:call packet set value {"id":"gosh_safehouse","name":"safehouse","version":"1.0","required":["gosh_core"],"optional":["gosh_enemy","gosh_loadout","gosh_chapter"],"mode":"auto"}
function gosh_core:api/register
