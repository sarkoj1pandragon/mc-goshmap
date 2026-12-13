scoreboard players set #schema gosh.sh.in 0
execute store result score #schema gosh.sh.in run data get storage gosh_safehouse:state schema_version
execute if score #schema gosh.sh.in matches ..1 if loaded ~-6 ~0 ~-5 if loaded ~6 ~0 ~-5 if loaded ~-6 ~0 ~2 if loaded ~6 ~0 ~2 run function gosh_safehouse:internal/migrate/v1_to_v2
execute store result score #schema gosh.sh.in run data get storage gosh_safehouse:state schema_version
execute if score #schema gosh.sh.in matches 2 if loaded ~-11 ~6 ~8 if loaded ~-6 ~0 ~-5 if loaded ~6 ~0 ~-5 if loaded ~-6 ~0 ~2 if loaded ~6 ~0 ~8 run function gosh_safehouse:internal/migrate/v2_to_v3
execute if data storage gosh_safehouse:state {schema_version:3} at @s align xyz run function gosh_safehouse:internal/rack/when_loaded
