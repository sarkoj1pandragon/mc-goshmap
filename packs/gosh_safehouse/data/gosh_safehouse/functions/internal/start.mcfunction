data modify storage gosh_safehouse:runtime info.state set value "active"
function gosh_safehouse:internal/setup
function gosh_safehouse:internal/close_difficulty
data modify storage gosh_safehouse:runtime need_refresh_rack set value 1b
