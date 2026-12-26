function gosh_enemy:internal/field/context
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work z set value {wave:[],entrances:[]}
data modify storage gosh_enemy:work z.entrances set from storage gosh_enemy:work req.entrances
data modify storage gosh_enemy:work z.wave set from storage gosh_enemy:work req.wave
function gosh_enemy:internal/wave/request
# 以片区响应为准。增援名额已用完、未找到入口时也可警戒。
execute if data storage gosh_enemy:work out{zone_alerted:1b} store result score #alarmAt gosh.en.tmp run time query gametime
execute if data storage gosh_enemy:work out{zone_alerted:1b} run function gosh_enemy:internal/alert/combat
