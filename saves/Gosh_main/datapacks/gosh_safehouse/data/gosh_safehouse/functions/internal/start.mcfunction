data modify storage gosh_safehouse:runtime info.state set value "active"
function gosh_safehouse:internal/setup
data modify storage gosh_safehouse:runtime need_refresh_rack set value 1b
