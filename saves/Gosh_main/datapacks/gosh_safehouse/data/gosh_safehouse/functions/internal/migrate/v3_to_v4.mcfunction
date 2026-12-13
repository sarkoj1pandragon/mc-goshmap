# 升级至 schema_version 4：刷新讲台《悬赏档案 #01》文案（安全屋不再提供补给难度选择），清理旧难度会话标记。
kill @e[type=minecraft:marker,tag=gosh.safehouse.diff_session]
function gosh_safehouse:internal/build/furnish
data modify storage gosh_safehouse:state schema_version set value 4
