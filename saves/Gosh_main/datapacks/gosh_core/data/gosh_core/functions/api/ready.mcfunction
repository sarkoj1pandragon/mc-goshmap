data modify storage gosh_protocol:catalog current.ready append from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_core:runtime changed set value 1b
