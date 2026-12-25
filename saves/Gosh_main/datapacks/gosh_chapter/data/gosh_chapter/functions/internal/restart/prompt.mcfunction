data modify storage gosh_chapter:runtime restart set value {}
data modify storage gosh_chapter:runtime restart.run_id set from storage gosh_chapter:state run.id
data modify storage gosh_chapter:runtime restart.stage set from storage gosh_chapter:state run.chapter_stage
execute store result storage gosh_chapter:runtime restart.time int 1 run scoreboard players get #restart_now gosh.ch.tmp
scoreboard players enable @s gosh_restart
tellraw @s [{"text":"[第一章] 结束本局，回到起始小屋门前？进度清空，收回任务道具、彩蛋枪和金弹药盒。普通装备、弹药和难度保留。","color":"gold"},{"text":" [确认重开]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger gosh_restart set 2"}},{"text":" 30 秒内有效","color":"gray"}]
data modify storage gosh_protocol:call result set value {ok:1b,confirmation_required:1b}
