data modify storage gosh_protocol:call result set value {ok:1b}
data modify storage gosh_protocol:call result.state set from storage gosh_chapter:runtime info.state
data modify storage gosh_protocol:call result.stage set from storage gosh_chapter:state run.chapter_stage
data modify storage gosh_protocol:call result.run_id set from storage gosh_chapter:state run.id
execute if data storage gosh_chapter:state run{started:1b} run function gosh_chapter:internal/stats/summary
execute if data storage gosh_chapter:state run{started:1b} run data modify storage gosh_protocol:call result merge from storage gosh_chapter:work stats
data modify storage gosh_protocol:call result.debug set from storage gosh_chapter:state debug
execute if data storage gosh_chapter:state pending run data modify storage gosh_protocol:call result.pending set value 1b

