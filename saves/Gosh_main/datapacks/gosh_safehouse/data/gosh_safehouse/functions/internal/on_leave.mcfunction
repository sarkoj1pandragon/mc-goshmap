scoreboard players set @s gosh.sh.in 0
function gosh_safehouse:internal/close_sessions
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
