# 补齐自身缺失字段；仅在小屋已安装时重新应用保存的设置，不在登记阶段自动建房。
data modify storage gosh_hub:runtime info.state set value "active"
function gosh_hub:internal/setup
execute if data storage gosh_hub:state {installed:1b} run function gosh_hub:internal/settings/apply
