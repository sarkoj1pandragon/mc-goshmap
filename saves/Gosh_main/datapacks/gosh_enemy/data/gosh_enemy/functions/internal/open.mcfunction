data remove storage gosh_protocol:call result
data modify storage gosh_enemy:work req set value {}
data modify storage gosh_enemy:work req set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_enemy:work out set value {ok:0b,reason:"inactive"}
data remove storage gosh_enemy:work op
data remove storage gosh_enemy:work selected
data remove storage gosh_enemy:work single
