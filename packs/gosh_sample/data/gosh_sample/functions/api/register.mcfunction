# 每次加载都重新登记，不覆盖持久状态。
data modify storage gosh_sample:runtime info set value {id:"gosh_sample",state:"blocked",missing:[],optional_missing:[]}
data modify storage gosh_protocol:call packet set value {"id":"gosh_sample","name":"sample","version":"1.0","required":["gosh_core"],"optional":["gosh_radio"],"mode":"manual"}
function gosh_core:api/register
