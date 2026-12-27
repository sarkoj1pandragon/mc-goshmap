give @s minecraft:written_book{title:"悬赏档案 #01",author:"线人",resolved:1b,pages:['[{"text":"悬赏档案 #01\\n","color":"dark_red"},{"text":"怀特，代号「白领」。\\n南方联合的人。\\n奶油色西装，酒红领带。\\n\\n今晚他去 66 号加油站，\\n在地下交易厅取门禁卡。\\n\\n干掉他，拿卡进货仓。\\n天亮前带回加密账本。\\n走私款的去向都在上面。","color":"black"}]','[{"text":"线人的便条\\n","color":"dark_red"},{"text":"过公路前先抬头。\\n广告牌上有个狙击手。\\n\\n这是响尾蛇的地盘。\\n枪上没装消音器，\\n一开火他们就拉警报。\\n\\n货仓归铁锈环看守。\\n西边有间配电房。\\n拉了闸，趁断电走西门。\\n正门的警报照样响。","color":"black"}]','[{"text":"出发前\\n","color":"dark_aqua"},{"text":"东墙五把枪，挑两把。\\n东南角有张补给桌，\\n记得拿备弹和急救包。\\n\\n战地急救包配给\\n  简单    4 个\\n  普通    2 个\\n  困难    1 个\\n\\n右键门口的黑色肌肉车，\\n在车门旁等 3 秒。","color":"black"}]']}
playsound minecraft:item.book.page_turn master @s ~ ~ ~ 0.8 1.0
data modify storage gosh_protocol:call packet set value {from:"gosh_safehouse",event:"briefing"}
data remove storage gosh_protocol:call result
function #gosh_safehouse:call/radio/say
execute unless data storage gosh_protocol:call result{ok:1b} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"老规矩，选好枪，出门上车。","color":"gray"}]
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
