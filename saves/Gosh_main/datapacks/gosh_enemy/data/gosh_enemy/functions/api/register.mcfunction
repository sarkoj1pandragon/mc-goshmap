data modify storage gosh_enemy:runtime info set value {id:"gosh_enemy",state:"blocked",missing:[],optional_missing:[]}
data remove storage gosh_enemy:runtime ui
data remove storage gosh_enemy:runtime corner
data modify storage gosh_protocol:call packet set value {id:"gosh_enemy",name:"enemy",version:"1.3",required:["gosh_core"],optional:["gosh_chapter","gosh_alarm","gosh_radio","gosh_loadout"],mode:"auto"}
function gosh_core:api/register
