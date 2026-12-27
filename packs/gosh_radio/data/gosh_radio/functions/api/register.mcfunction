data modify storage gosh_radio:runtime info set value {id:"gosh_radio",state:"blocked",missing:[],optional_missing:[]}
data modify storage gosh_protocol:call packet set value {id:"gosh_radio",name:"radio",version:"0.1",mode:"auto",required:["gosh_core","gosh_chapter"],optional:["gosh_alarm","gosh_enemy"]}
function gosh_core:api/register
