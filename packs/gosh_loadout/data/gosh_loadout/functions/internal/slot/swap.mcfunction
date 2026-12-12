data modify storage gosh_loadout:work swap set from storage gosh_loadout:work target.s1
data modify storage gosh_loadout:work target.s1 set from storage gosh_loadout:work target.s2
data modify storage gosh_loadout:work target.s2 set from storage gosh_loadout:work swap
scoreboard players set #replace1 gosh.lo.tmp 1
scoreboard players set #replace2 gosh.lo.tmp 1
