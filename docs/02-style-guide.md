# 风格清单（Style Guide & Asset Checklist）

> 本文档定义 **mc-goshmap** 的视觉风格、叙事调性、建筑方块调色板以及第一章所需的全部美术与音频素材规格，确保 2 人协作时画面与氛围高度统一。

---

## 一、核心美术与叙事定调

### 1. 视觉风格：MC 原版像素风 + 轻度现代装饰
- **像素一致性**：一切建筑方块、家具、自定义道具图标与 NPC 皮肤均以 **16×16 原版像素密度**为基准，不混用写实 64x/128x 照片贴图，避免与原版方块割裂。
- **零重光影依赖**：不强制玩家开光影；氛围主要通过**荒漠色系方块搭配、时间段设定（黄昏/深夜）、局部霓虹与路灯照明、以及天气控制**来营造。
- **低配置流畅优先**：所有装饰以「少而精、轮廓强」为原则，优先保证单人游玩时帧率稳定。

### 2. 舞台风貌：美西荒漠 / 德州公路犯罪风
- **氛围参考**：*Sift Heads Cartels* 的冷酷赏金暗杀质感 × 美西公路荒漠犯罪片（孤立、燥热、破败工业感、开阔的狙击视野与对比强烈的霓虹招牌）。
- **空间布局原则**：采用**超平坦红沙 / 砂岩荒漠世界**，第一章 3 个核心场景按[行动清单 · 世界与坐标规划](05-action-plan.md#21-世界与坐标规划第-6-天先定死再动手) 的坐标隔开，避免区块同屏渲染拖帧，也防止远景穿帮。

### 3. 叙事基调：极简冷峻、直奔主题
- **拒绝冗长对话**：不写大段背景说明文；保持早期 *Sift Heads* 干练、克制、略带冷幽默的赏金猎人腔调。
- **双渠道信息传达**：
  - **出击前（成书 / 悬赏档案）**：只给关键情报——目标代号、外貌特征（例如「穿奶油色西装、打酒红领带的接头人」）、地点、特殊提示（例如「外围有配电箱」）。
  - **任务中**使用[无线电 HUD](../packs/gosh_radio/README.md#看到和听到什么)区分线人接入和敌方截听。单句控制在 25 字以内，像素图标、波形和字幕显示在左上方，避开聊天栏和顶部警报条。实机效果待验收。

---

## 二、建筑调色板与现代装饰 Mod 规范

### 1. 美西荒漠核心色板（原版像素风基底）
- **荒漠地表**：红沙、砂岩、红砂岩、枯萎灌木、仙人掌、少量粗泥与砂砾路肩。
- **现代公路**：深灰混凝土 / 柏油方块 + 黄色双实线与白色虚线 + 锈迹/金属护栏。
- **荒漠建筑**：风化陶瓦（淡褐/浅灰/砖红）、平滑砂岩、锈铁/铜块、波纹金属屋顶、褪色霓虹灯箱（青/品红/暖黄发光方块点缀）。

### 2. 第一章建筑材料

装饰模组以[模组台账](modlist.md)的发布清单为准。起始小屋使用原版建筑方块。204 室的发光挂板依赖 TaCZ，迁移场景时也要保留实际用到的模组方块。下表列出推荐用途。

| 材料 | 推荐用途 |
| :--- | :--- |
| 原版混凝土、陶瓦、砂岩与铜块 | 柏油路、标线、路灯、外墙、门窗与锈蚀细节 |
| FramedBlocks | 广告牌梁柱、异形边框、静态肌肉车与撤离皮卡 |
| MrCrayfish's Furniture Mod: Refurbished | 旅馆、便利店和监控室的家具 |
| Macaw's Roofs | 旅馆与货仓屋顶 |
| Macaw's Fences and Walls | 货仓外围围栏与公路护栏 |

车辆用原版方块或 FramedBlocks 手拼，也可以用 Blockbench 制作低分辨率静态模型。204 室和公路上的黑色肌肉车负责切换场景，货仓后门的皮卡用于撤离。三处共用[车辆过场音效](#车辆过场音效)中的两套录音。

---

## 三、第一章自制资产清单（轻量资源包）

单人地图只有一份资源包。贴图、模型和游戏用音频统一放在 [resourcepacks/gosh_assets/](../resourcepacks/gosh_assets/)，发布文件是 [saves/Gosh_main/resources.zip](../saves/Gosh_main/resources.zip)。玩家进入世界时自动加载，[升级旧存档](../saves/README.md#更新地图资源)只需替换这个 ZIP。

| 源码子目录 | 用途 |
|---|---|
| [assets/gosh/entity/enemy/](../resourcepacks/gosh_assets/assets/gosh/entity/enemy/) | 15 张敌人皮肤 |
| [assets/gosh/textures/item/](../resourcepacks/gosh_assets/assets/gosh/textures/item/) | 战地急救包。其余任务道具的专用贴图仍待制作 |
| [assets/minecraft/textures/painting/](../resourcepacks/gosh_assets/assets/minecraft/textures/painting/) | 8 幅 64× 德州公路海报，替换原版挂画。16× 版使用相同路径，不再叠装 |
| [assets/minecraft/shaders/core/](../resourcepacks/gosh_assets/assets/minecraft/shaders/core/) 和 [textures/environment/](../resourcepacks/gosh_assets/assets/minecraft/textures/environment/) | 「红沙落日」核心着色器与日月、云层贴图 |
| [assets/minecraft/blockstates/](../resourcepacks/gosh_assets/assets/minecraft/blockstates/) 和 [assets/mclean/models/block/](../resourcepacks/gosh_assets/assets/mclean/models/block/) | 204 室、废车场和货仓的车辆。保留主存档的轮胎、车灯和车门踏板，不再用深色橡木按钮替换车门装饰 |
| [assets/gosh/sounds/music/](../resourcepacks/gosh_assets/assets/gosh/sounds/music/) 和 [sounds.json](../resourcepacks/gosh_assets/assets/gosh/sounds.json) | [第一章配乐](#4-第一章配乐)的四首 V2 音轨与声音事件 |

### 打包与更新

在仓库根目录运行 [打包脚本](../resourcepacks/build.py)，需要 Python 3.8 或更高版本。玩家直接使用随存档提供的 ZIP 即可。

```powershell
python resourcepacks/build.py
python resourcepacks/build.py --check
```

第一条命令读取 `gosh_assets/` 中的 `pack.mcmeta`、`pack.png` 和 `assets/`，核对内容后替换仓库主存档的 `resources.zip`。第二条只检查 ZIP 内的文件名和内容是否与源码一致。脚本不改客户端。退出世界后，将打包产物复制到目标存档根目录，和美术源码一起提交仓库版 ZIP。勿直接改 ZIP 内的文件，下次打包会覆盖这些改动。

### 天空盒「红沙落日」

「红沙落日」用德州公路的红砂岩、沙尘暮光和霓虹路牌表现第一章的地点，保留《Sift Heads》的硬边剪影和红色点缀。西面是落日与水塔，西北是牧场风车，东北有抽油机，东面是工业区，东南公路上能看到汽车尾灯和 MOTEL 灯牌。地平线以下延伸为荒漠冲沟。远景固定在天空上，车和路牌只作背景，不提供交互或任务指引。

天空随存档自动加载，使用 Java 1.20.1 原版核心着色器，无需额外光影。若天空异常，检查其他资源包或光影是否也覆盖 `position`、`position_color`、日月或云层。

整合包使用已有的 KubeJS。将 [gosh_sky.js](../kubejs/client_scripts/gosh_sky.js) 放进实例的 `kubejs/client_scripts/`，重启客户端并进入世界后日月随世界时间移动，锁时则停在对应位置。晴天向西看 `12500` 和 `12700` 的落日，向东看 `14000` 的月升，午夜 `18000` 的月亮在北方高空。脚本不修改时间或天气。仅安装资源包时按天空亮度估计位置，清晨复用暮色，深夜月亮固定。

### 1. NPC 像素皮肤清单（64×64 标准皮肤）
- 敌人皮肤按[敌人皮肤规范](第一章/08-第一章敌人大全.md#六皮肤规范与统一资源包)命名。RS-01～RS-15 均已入包，实例模板绑定和游戏内外观另行验收。
- [ ] **主角参考外观（1 张）**：黑西装 + 墨镜 / 暗色风衣风格（致敬 *Sift Heads* 的 Vinnie 辨识度，供玩家自定义外观时参考）。
- [ ] **线人 / 汽车旅馆老板（0~2 张）**：可选的非战斗背景人物，主线通过简报与无线电推进。

### 2. 自定义物品贴图清单（4 张，16×16 像素）

资源包提供贴图，KubeJS 注册物品。复选框记录仓库资产是否齐备，游戏内显示另行验收。使用条件与进度由对应功能包管理，见[功能包架构](06-功能包架构.md#3-包之间怎么合作)。

- [ ] `keycard_warehouse`：**货仓门禁卡**（带红/蓝磁条的白色门禁卡片）
- [ ] `c4_charge`：**C4 炸药包**（军绿/深灰方块体带红灯计时器）
- [x] `gosh:medkit_field`　**战地急救包**。随存档提供 16×16 贴图 `resourcepacks/gosh_assets/assets/gosh/textures/item/medkit_field.png`，对应 `gosh:item/medkit_field`。见[注册与安装](06-功能包架构.md#医疗与配给的版本要求)和[使用条件](03-gdd.md#3-回血急救包与检查点系统)。
- [ ] `intel_briefcase`：**加密账本 / 情报公文包**（黑色金属手提箱或加密文件夹）

### 3. 自定义音效清单（6~8 个 `.ogg`，优先采用 CC0 / 免版权音效库如 Freesound）
- [ ] `radio_beep.ogg` 专用对讲机音效仍待制作，当前开麦和收尾复用两种音高的原版 `ui.button.click`。
- [x] [车辆过场音效](#车辆过场音效)已接入两次肌肉车出发和结尾皮卡撤离。
- [ ] `alarm_siren.ogg`：货仓/加油站区域警报拉响蜂鸣（轻潜行暴露时触发）
- [ ] `c4_beep.ogg`：C4 倒计时急促「嘀嘀」声
- [ ] `c4_explode.ogg`：震撼但不刺耳的定向爆破声
- [ ] `target_down.ogg`：冷酷低沉的目标击杀 / 任务更新提示音
- [ ] `keycard_ok.ogg`：电子门禁刷卡「滴——解锁」音效

#### 车辆过场音效

[车辆音频目录](../resourcepacks/gosh_assets/assets/gosh/sounds/vehicles/)中的三个 OGG 由 [sounds.json](../resourcepacks/gosh_assets/assets/gosh/sounds.json) 注册。车声走「方块」音量，配乐走「音乐」音量。游戏只加载存档内置资源包，完整试听文件放在 [music/过场音效](../music/过场音效/)。

| 声音事件 | 文件 | 时长 | 播放时机 |
|---|---|---|---|
| `gosh:car_start` | `car_start.ogg` | 3 秒 | 确认出车后关门、点火、怠速。取消倒计时会停声 |
| `gosh:car_start_drive` | `car_start_drive.ogg` | 2.4 秒 | 确认到达加油站或货仓后，加速声从近处远去 |
| `gosh:pickup_escape` | `pickup_escape.ogg` | 3 秒 | 账本撤离成功时，皮卡发动并驶过碎石路 |

[皮卡转场](../packs/gosh_chapter/README.md#皮卡撤离与旅馆结算)使用专用字体 [gosh:evac](../resourcepacks/gosh_assets/assets/gosh/font/evac.json)。标题把原版白色混凝土贴图染成黑色，覆盖画面后再淡出。更新时请一起打包这份字形定义，保留默认字体。

<a id="4-bgm-接入预留"></a>

### 4. 第一章配乐

统一资源包已收录[《红沙账本》完整 V2](../music/红沙账本-V2/OGG/) 的四首 OGG。[无线电包](../packs/gosh_radio/README.md#自动切歌)和两端脚本已接入自动播放、循环和切歌，实机效果待验收。声音事件仍可单独点播。

| 曲名 | 用途 | 声音事件 |
|---|---|---|
| 《204 室·只收现金》 | 安全屋、潜行 | `gosh:bgm_safehouse_stealth` |
| 《北院暗门》 | 车库至地下交易室、货仓内场（2B）的常态配乐 | `gosh:bgm_underground` |
| 《铁锈环》 | 警报、交火 | `gosh:bgm_combat_alert` |
| 《尾灯向西》 | 撤离、章节结算 | `gosh:bgm_chapter_clear` |

**试听**　在允许命令的独立测试存档中，若自动配乐已开启，可先执行 `/function gosh_radio:api/disable`，试听完执行 `/function gosh_radio:api/enable`。调高「音乐」音量，执行第一条命令播放《铁锈环》，第二条只停止这首。试听其他曲目时，两条命令都换用表中的对应事件。

```mcfunction
/playsound gosh:bgm_combat_alert music @s
/stopsound @s music gosh:bgm_combat_alert
```

**换曲**　将游戏用 OGG 放进 `assets/gosh/sounds/music/`。沿用事件名时，直接替换同名音轨。新增事件时，合并到 `assets/gosh/sounds.json` 顶层，保留其他音效。例如 `bgm_underground.ogg` 对应键 `bgm_underground`，声音的 `name` 为 `gosh:music/bgm_underground`，设置 `"stream": true`。保留统一包的 `pack.mcmeta` 和 `pack.png`，按[打包与更新](#打包与更新)同步。只改音乐工程不会更新存档。

---

## 相关文档导航
- 项目红线与决策总览见 [01-constitution.md](01-constitution.md)
- 玩法系统与关卡设计见 [03-gdd.md](03-gdd.md)
- 阶段开发计划与验收见 [04-mvp.md](04-mvp.md)
- 包职责与人物设定见 [功能包架构](06-功能包架构.md) 和 [第一章剧情](第一章/07-第一章剧情.md)
