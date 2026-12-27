# gosh_radio · 无线电与配乐

第一章单人用，版本 `0.1`，自动启用，实机效果**未检验**。运行环境为 Minecraft Java 1.20.1、Forge 47.4.29、KubeJS 2001.6.5。必需 `gosh_core` 和 `gosh_chapter`，可选 `gosh_alarm`、`gosh_enemy`。以[登记函数](data/gosh_radio/functions/api/register.mcfunction)为准。

## 安装

1. 退出游戏，更新存档的 `datapacks/gosh_radio/`、[章节](../gosh_chapter/)、[安全屋](../gosh_safehouse/)、[敌人](../gosh_enemy/)和[警报](../gosh_alarm/)包。整份主存档已经带齐。
2. 保留与 `level.dat` 同级的 [resources.zip](../../saves/Gosh_main/resources.zip)，里面有[完整 V2 配乐](../../docs/02-style-guide.md#4-第一章配乐)。不用叠加其他 GOSH 音乐包。
3. 两个脚本**同名**。把[服务端脚本](../../kubejs/server_scripts/gosh_radio.js)放进实例的 `kubejs/server_scripts/`，把[客户端脚本](../../kubejs/client_scripts/gosh_radio.js)放进 `kubejs/client_scripts/`。其他脚本仍按[安装清单](../../kubejs/README.md#安装)保留。首次安装后重新启动客户端，无需另装 HUD 模组。

已经能看到电视新闻和左上角字幕的实例，更新台词时替换存档里的相应数据包并执行 `/reload` 即可。更早的实例还要按[安装说明](../../kubejs/README.md#安装)配齐两个脚本。

## 看到和听到什么

开章后自动监听全部四个频道。字幕固定在左上方，每次显示一条。上方给警报条留空，双行字幕向下展开，避开左下方的聊天消息。金色对讲机是线人接入，红色蛇、紫色钻石、蓝色齿轮分别代表截获的响尾蛇、南方联合和铁锈环。波形、文字揭示和底部计时条随消息播放，按键声复用原版按钮音。常规字幕每条 86 刻，按 20 TPS 约 4.3 秒。打开书本或背包时暂停显示和读秒。F1 随原版 HUD 隐藏。

| 时机 | 无线电行为 |
|---|---|
| 204 室 | [晚间新闻和线人闲谈](#开场新闻与片尾通讯)引出悬赏档案。领取档案后提示选枪出发。未接通服务端桥接时，领档案保留原聊天提示 |
| 加油站、车库 | 提醒广告牌哨兵和车库暗门。怀特倒下后提示去长桌，领卡时只指明西南暗门和梯子。走出地面单向门才提示往南回车 |
| 货仓外围 | 到站提示西侧配电房。电工能修闸时截获合闸请求，否则由线人提醒正门仍会报警。实际复电后再通知 |
| 主仓 | 有电时提示绕开监控。断电入仓直接提示北侧防爆门的位置，不再重复断电消息。安放 C4 优先提示撤远，炸开后才可能听见仍在场的清洁工。屠夫死亡提示拿账本 |
| 撤离 | 取账本后只催玩家去后门上车。皮卡行驶时暂停通讯和配乐，画面恢复时才播线人的[四句片尾通讯](#开场新闻与片尾通讯)和片尾曲 |

剧情字幕来自[204 室开场](data/gosh_radio/functions/internal/opening.mcfunction)、[阶段入口](data/gosh_radio/functions/internal/enter.mcfunction)、[任务变化](data/gosh_radio/functions/internal/changes.mcfunction)和[片尾通讯](data/gosh_radio/functions/internal/clear.mcfunction)。[警报截听](data/gosh_radio/functions/internal/intercept.mcfunction)按有效警报从无到有触发，灯响多次也不重复。各段有守卫时约 9 秒后尝试一次[频道闲聊](data/gosh_radio/functions/internal/ambient.mcfunction)，交火或时机已过就跳过。敌方通讯只用于叙事，不会触发警报、改变 AI、发道具或推进剧情。

每条台词不超过 25 字。优先级 0 为闲聊、1 为路线及一般截听、2 为重要任务、3 为爆破。重要消息可打断低优先级消息，普通场景最多另排两条。切区、同点重试、重开、结案和死亡会清掉过期字幕。重试按新访问号播当前入口提示，不回放已恢复的断电、拿卡或破门事件。

## 开场新闻与片尾通讯

两段都在左上角播放。电视新闻有青绿色电视图标，接着换成线人的金色对讲机。电视只在 204 室开场出现，四个无线电频道保持原样。

- **新局首次进入 204 室**时，先播两句新闻，再由线人接四句。[开场全文](../../docs/第一章/07-第一章剧情.md#五游戏内成书与拟投放文案)共约 20 秒。提前领取档案时，选枪出发提示替换最后一句领单提醒。玩家随时可以整备和出发，切区后清掉未读字幕。包内用 `gosh_radio:state opening_run` 记下已发过新闻的局号。
- **皮卡转场结束**后，[线人的四句话](../../docs/第二章/第一二章衔接.md)随《尾灯向西》开始。先确认尾款，再从封底暗记认出南方联合，留下银溪镇的线索。四句共 300 刻，约 15 秒。翻看回执时字幕暂停，合上后继续。已结算的存档重进时不会再发片尾通讯。

每次按顺序发出整段台词。客户端在当前字幕之外，给 204 室留五条、片尾留三条等候位置。打开书本和背包只暂停本地字幕，退出世界或重载客户端脚本会清掉未读台词。

## 自动切歌

| 优先顺序 | 条件 | 曲目 |
|---|---|---|
| 停止 | 未开章、死亡、返回小屋、服务停用或断开世界 | 停止本包持有的声源并清空字幕 |
| 结案 | [皮卡转场](../gosh_chapter/README.md#皮卡撤离与旅馆结算)结束 | 《尾灯向西》只播一次，重进已结案存档不重播 |
| 交战 | 同一片区正在响警报、处于战斗警戒，或连续 5 次采样确认接敌 | 《铁锈环》 |
| 地下和主仓 | CP-15 至走出单向门前，以及进入 2B（CP-40）至拿到账本转入 CP-50 前。主仓断电时同样生效 | 《北院暗门》 |
| 其他常态 | 204 室、加油站地面、逃生口、货仓外围（2A）、撤离途中 | 《204 室·只收现金》 |

章节查询返回 `epilogue:1b` 时，[会话](data/gosh_radio/functions/internal/session.mcfunction)保留 CP-50 和访问号，输出 `music:0` 及空台词。转场结束后才标记 `finished`，让结算通讯和片尾曲只触发一次。

[配乐判定](data/gosh_radio/functions/internal/music.mcfunction)每 4 刻采样。短暂看见玩家不会立即开战斗曲。持续接敌可以在主仓断电时单独触发配乐，脱离目击留 5 秒缓冲。战斗警戒转为搜索且没有其他战斗条件时，回到本段常态曲。切区重置缓冲。缺少可选服务时，只依据可用的信号判断。

前三首播完再循环。同一目标曲不会随心跳反复起播。切歌时停掉旧声源，从新曲开头播放。配乐跟随玩家，受「主音量」和「音乐」控制。播放期间让原版背景音乐让位，武器、脚步和警报声独立。手动 `/playsound` 点播会额外叠一条声源，排查资源时先停用自动播放。

## 接口与排查

- `/function gosh_radio:api/status` 查看激活状态、最近场次、曲号及服务端最近采样刻。正常情况下采样刻会变化。曲号 1～4 按[资源表](../../docs/02-style-guide.md#4-第一章配乐)顺序，0 为停止。最近场次仅用于诊断，不代表客户端已成功播放。
- `/function gosh_radio:api/disable` 和 `/function gosh_radio:api/enable` 同时停用或启用本包的 HUD 和自动配乐。启用偏好保存在 `gosh_radio:state enabled`，重载保留。
- [api/say](data/gosh_radio/functions/api/say.mcfunction) 通过 `#gosh_safehouse:call/radio/say` 接收 `{from:"gosh_safehouse",event:"briefing"}`。在 204 室且最近 20 刻有采样才受理，返回 `{ok:1b}`，失败时调用方仍可正常发书。
- [api/poll](data/gosh_radio/functions/api/poll.mcfunction) 由服务端脚本以玩家身份调用，返回 `{radio:1b,music:0,lines:[]}` 或包含 `key`、曲号与台词的帧。此调用消费一次性通知，排查时用 `api/status`。键包含局号、访问号和阶段，结案另作区分。每条字幕可带 `tv:1b` 指示电视播报，`ticks` 指定显示刻数，未指定时沿用 86 刻。脚本仅在变更、来信或每 40 刻心跳时发给客户端，失联 120 刻后客户端停止播放。
- 跨包请求走 `storage gosh_protocol:call`。本包通过 `#gosh_radio:call/chapter` 调用 `gosh_chapter:api/query_task`，通过 `#gosh_radio:call/alarm`、`#gosh_radio:call/enemy` 分别调用两包的 `api/query_radio`，只接受完整片区凭据匹配的结果。`gosh_radio:state last` 存上次用于比较的剧情标志，`gosh_radio:runtime` 存登记状态和待发简报，`gosh_radio:work` 与 `gosh.ra.tmp` 为内部工作区。

**建议在独立副本验收**。从 204 室领档案，再用 `/goshchapter goto 15`、`/goshchapter goto 30` 和 `/goshchapter goto 40` 对比场景音乐。观察开火、躲藏、切电、爆破、同点重试和皮卡结案。若采样刻不变，查 `logs/kubejs/server.log`。有采样却没画面，查 `logs/kubejs/client.log` 中的 `gosh_radio`，确认两份同名脚本没有放反。
