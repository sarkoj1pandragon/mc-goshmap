execute store result score #oldid gosh.al.tmp run data get storage gosh_alarm:work search[0].id
execute if score #oldid gosh.al.tmp = #id gosh.al.tmp store result score #value gosh.al.tmp run data get storage gosh_alarm:work search[0].value
execute if score #oldid gosh.al.tmp = #id gosh.al.tmp run return 0
data remove storage gosh_alarm:work search[0]
execute if data storage gosh_alarm:work search[0] run function gosh_alarm:internal/find
