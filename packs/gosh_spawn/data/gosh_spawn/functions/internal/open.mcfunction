data modify storage gosh_spawn:work req set value {}
data modify storage gosh_spawn:work req set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_spawn:work out set value {ok:0b,reason:"inactive"}
