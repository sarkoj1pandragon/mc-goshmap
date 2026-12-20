# 仅请求确认。出车、普通扫描和重载均不调用此入口。
data modify storage gosh_protocol:call packet set value {from:"gosh_spawn",confirm:0b}
function gosh_spawn:internal/restart
