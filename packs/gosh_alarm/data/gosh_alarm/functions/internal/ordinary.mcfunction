execute if score #delay gosh.al.tmp matches 1.. run return 0
execute if data storage gosh_alarm:runtime context{scene:"s2",zone:"2b"} if data storage gosh_alarm:work chapter.warehouse{lens_dead:1b} run function gosh_alarm:internal/delay
execute unless score #delay gosh.al.tmp matches 1.. run function gosh_alarm:internal/trigger
