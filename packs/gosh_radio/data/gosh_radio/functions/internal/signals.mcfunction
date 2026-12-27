data modify storage gosh_protocol:call packet set value {}
data modify storage gosh_protocol:call packet.context set from storage gosh_radio:work frame.radio_context
# 断电主仓不采用警报信号，即使切区当刻灯光计时尚未清零。实际接敌仍可换曲。
execute unless data storage gosh_radio:work frame{power_cut:1b,radio_context:{zone:"2b"}} run function #gosh_radio:call/alarm
execute if data storage gosh_protocol:call result{ok:1b,ringing:1b} run data modify storage gosh_radio:work frame.ringing set value 1b
execute if data storage gosh_protocol:call result.source run data modify storage gosh_radio:work frame.source set from storage gosh_protocol:call result.source
data remove storage gosh_protocol:call result
data modify storage gosh_protocol:call packet set value {}
data modify storage gosh_protocol:call packet.context set from storage gosh_radio:work frame.radio_context
function #gosh_radio:call/enemy
execute if data storage gosh_protocol:call result{ok:1b,combat:1b} run data modify storage gosh_radio:work frame.combat set value 1b
execute if data storage gosh_protocol:call result{ok:1b,contact:1b} run data modify storage gosh_radio:work frame.contact set value 1b
execute if data storage gosh_protocol:call result{ok:1b,guards:1b} run data modify storage gosh_radio:work frame.guards set value 1b
execute if data storage gosh_protocol:call result{ok:1b,cleaner:1b} run data modify storage gosh_radio:work frame.cleaner set value 1b
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
