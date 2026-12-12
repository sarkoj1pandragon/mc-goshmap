# 登记并激活；不自动破坏地形建房，符合 06-功能包架构规范。
data modify storage gosh_safehouse:runtime info.state set value "active"
function gosh_safehouse:internal/setup
