data modify storage gosh_interact:work session set value {}
data modify storage gosh_interact:work session.owner set from entity @s UUID
data modify storage gosh_interact:work session.run_id set from storage gosh_interact:work task.run_id
data modify storage gosh_interact:work session.visit set from storage gosh_interact:work task.visit
