# /reload 重新读地图文件，只补缺失的持久设置。
data modify storage gosh_spawn:runtime defaults set value {distance:15}
data modify storage gosh_spawn:runtime zones set value {}
function gosh_spawn:internal/config/1a/load
function gosh_spawn:internal/config/1b/load
function gosh_spawn:internal/config/2a/load
function gosh_spawn:internal/config/2b/load
