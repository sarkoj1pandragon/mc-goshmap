# 只重建公开目录。功能实例、启用偏好与关卡进度均由所属包保存。
data modify storage gosh_protocol:catalog current set value {packages:[],ready:[],status:[]}
function #gosh_core:register
function gosh_core:internal/resolve
function #gosh_core:publish
data remove storage gosh_protocol:call packet
function gosh_core:api/refresh
