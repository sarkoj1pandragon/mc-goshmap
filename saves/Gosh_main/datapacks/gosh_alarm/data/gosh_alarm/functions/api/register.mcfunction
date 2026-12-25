data modify storage gosh_alarm:runtime info set value {id:"gosh_alarm",state:"blocked",missing:[],optional_missing:[]}
data modify storage gosh_protocol:call packet set value {id:"gosh_alarm",name:"alarm",version:"0.1",mode:"auto",required:["gosh_core","gosh_spawn","gosh_enemy","gosh_chapter"],optional:[]}
function gosh_core:api/register
