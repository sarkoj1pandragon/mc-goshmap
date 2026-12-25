clear @s minecraft:firework_star{gosh_interact:"c4_charge"}
clear @s minecraft:book{gosh_interact:"intel_briefcase"}
data remove storage gosh_interact:state charge
data remove storage gosh_interact:state ledger
data remove storage gosh_interact:state session
kill @e[tag=gosh.it.s2]
