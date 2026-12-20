data modify storage gosh_spawn:work out set value {ok:1b}
data modify storage gosh_spawn:work out.paused set from storage gosh_spawn:state paused
data modify storage gosh_spawn:work out.context set from storage gosh_spawn:state context
data modify storage gosh_spawn:work out.order set from storage gosh_spawn:state order
data modify storage gosh_spawn:work out.last_scan set from storage gosh_spawn:state last_scan
execute if data storage gosh_spawn:work req{scene:"s1"} run data modify storage gosh_spawn:work out.progress set from storage gosh_spawn:state scenes.s1
execute if data storage gosh_spawn:work req{scene:"s2"} run data modify storage gosh_spawn:work out.progress set from storage gosh_spawn:state scenes.s2
