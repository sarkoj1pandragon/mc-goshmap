data modify storage gosh_protocol:call result set value {ok:1b}
data modify storage gosh_protocol:call result.mode set value "debug"
data modify storage gosh_protocol:call result.stage set from storage gosh_chapter:state run.chapter_stage
data modify storage gosh_protocol:call result.debug set from storage gosh_chapter:state debug

