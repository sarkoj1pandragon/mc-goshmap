data modify storage gosh_spawn:runtime info set value {id:"gosh_spawn",state:"blocked",missing:[],optional_missing:[]}
data modify storage gosh_protocol:call packet set value {id:"gosh_spawn",name:"spawn",version:"0.1",mode:"auto",required:["gosh_core","gosh_enemy"],optional:["gosh_chapter"]}
function gosh_core:api/register
