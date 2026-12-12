scoreboard players set #schema gosh.sh.in 0
execute store result score #schema gosh.sh.in run data get storage gosh_safehouse:state schema_version
execute if score #schema gosh.sh.in matches ..1 if loaded ~-6 ~ ~-5 if loaded ~6 ~ ~-5 if loaded ~-6 ~ ~2 if loaded ~6 ~ ~2 run function gosh_safehouse:internal/migrate/v1_to_v2
execute if data storage gosh_safehouse:state {schema_version:2} at @s run function gosh_safehouse:internal/rack/when_loaded
