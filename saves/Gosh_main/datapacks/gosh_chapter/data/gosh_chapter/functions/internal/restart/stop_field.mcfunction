data modify storage gosh_chapter:work zone set value "off"
function gosh_chapter:internal/spawn/dispatch
execute unless data storage gosh_chapter:work accepted run data modify storage gosh_protocol:call result set value {ok:0b,reason:"stop_failed"}
