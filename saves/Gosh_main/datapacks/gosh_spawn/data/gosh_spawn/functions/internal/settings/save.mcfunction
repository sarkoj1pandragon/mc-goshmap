execute unless data storage gosh_spawn:work found run data modify storage gosh_spawn:work found set value {}
data modify storage gosh_spawn:work found.target set from storage gosh_spawn:work target
execute if data storage gosh_spawn:work req.distance run data modify storage gosh_spawn:work found.distance set from storage gosh_spawn:work req.distance
execute if data storage gosh_spawn:work req.bounds run data modify storage gosh_spawn:work found.bounds set from storage gosh_spawn:work req.bounds
data modify storage gosh_spawn:work kept append from storage gosh_spawn:work found
data modify storage gosh_spawn:state overrides set from storage gosh_spawn:work kept
