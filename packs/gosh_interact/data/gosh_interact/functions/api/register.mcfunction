data modify storage gosh_interact:runtime info set value {id:"gosh_interact",state:"blocked",missing:[],optional_missing:[]}
data modify storage gosh_protocol:call packet set value {id:"gosh_interact",name:"interact",version:"0.1",mode:"auto",required:["gosh_core","gosh_chapter"],optional:[]}
function gosh_core:api/register
