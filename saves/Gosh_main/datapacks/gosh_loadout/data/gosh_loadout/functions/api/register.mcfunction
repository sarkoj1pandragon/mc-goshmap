# 注册与 publish 分离，保留玩家已经保存的配装。
data modify storage gosh_loadout:runtime info set value {id:"gosh_loadout",state:"blocked",missing:[],optional_missing:[],optional_inactive:[]}
data modify storage gosh_protocol:call packet set value {id:"gosh_loadout",name:"loadout",version:"1.1",required:["gosh_core"],optional:["gosh_chapter","gosh_safehouse"],mode:"auto"}
function gosh_core:api/register
