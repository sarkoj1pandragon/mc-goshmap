give @s minecraft:written_book{title:"悬赏档案 #01",author:"线人",resolved:1b,pages:['[{"text":"悬赏档案 #01\\n","color":"dark_red"},{"text":"代号：白领（怀特先生 / 南方联合）\\n外貌：奶油色笔挺西装、酒红领带\\n地点：66 号荒漠加油站（响尾蛇会地盘）\\n任务：目标正在地下交易厅拿货仓门禁卡。干掉他，带卡去货仓抢回加密账本。","color":"black"}]','[{"text":"战术简报\\n","color":"gold"},{"text":"1. 公路对面有巨型广告牌，适合高点消音狙击。\\n2. 无消音开火会惊动该区响尾蛇，立刻拉响警报并引来增援。\\n3. 货仓由铁锈环外包把守，外围侧墙有配电箱，先断电可压暗灯光并削弱增援。","color":"black"}]','[{"text":"出击步骤\\n","color":"dark_aqua"},{"text":"东墙武器架：从 5 把中自由选配 2 把武器，不可重复\\n补给桌：检查弹药与 2 个战地急救包\\n门口黑色肌肉车：右键出发\\n难度与备弹档位由起始小屋统一控制。\\n[无线电 | 线人] 别拖太久，天亮前收尾。","color":"black"}]']}
playsound minecraft:item.book.page_turn master @s ~ ~ ~ 0.8 1.0
data modify storage gosh_protocol:call packet set value {from:"gosh_safehouse",event:"briefing"}
data remove storage gosh_protocol:call result
function #gosh_safehouse:call/radio/say
execute unless data storage gosh_protocol:call result{ok:1b} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"老规矩，选好枪，出门上车。","color":"gray"}]
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
