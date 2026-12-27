data modify storage gosh_safehouse:runtime info.state set value "active"
function gosh_safehouse:internal/setup
function gosh_safehouse:internal/briefing_data
data merge storage gosh_safehouse:runtime {check_briefing:1b,check_lectern:1b}
data modify storage gosh_safehouse:runtime need_refresh_rack set value 1b
