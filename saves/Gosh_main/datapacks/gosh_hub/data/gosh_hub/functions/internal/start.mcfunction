# 重载只补齐配置，不改世界时间、天气、规则或出生点。
data modify storage gosh_hub:runtime info.state set value "active"
function gosh_hub:internal/setup
