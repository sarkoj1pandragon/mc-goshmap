# Chapter lifecycle registration
data modify storage gosh_chapter:runtime info set value {id:"gosh_chapter",state:"blocked",missing:[],optional_missing:[]}
data modify storage gosh_protocol:call packet set value {id:"gosh_chapter",name:"chapter",version:"0.2",mode:"auto",required:["gosh_core"],optional:["gosh_hub","gosh_safehouse","gosh_loadout","gosh_enemy","gosh_spawn","gosh_alarm","gosh_checkpoint","gosh_interact","gosh_radio"]}
function gosh_core:api/register
