data modify storage gosh_enemy:work unit set from storage gosh_enemy:runtime ui
function gosh_enemy:internal/identity/read
execute store result score #v gosh.en.tmp run data get storage gosh_enemy:work spec.hp
scoreboard players operation #v gosh.en.tmp += #add gosh.en.tmp
execute store result storage gosh_protocol:call packet.hp double 1 run scoreboard players get #v gosh.en.tmp
function gosh_enemy:api/tune/role
