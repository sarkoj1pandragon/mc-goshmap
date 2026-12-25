function gosh_chapter:internal/event/verify
data modify storage gosh_protocol:call result set value {ok:0b,reason:"not_verified"}
execute unless data storage gosh_chapter:work proof{ok:1b,passage_open:1b} run return 0
data modify storage gosh_chapter:state run.facts merge value {card_verified:1b,passage_open:1b}
data modify storage gosh_protocol:call result set value {ok:1b,stage:15,checkpoint:15}
