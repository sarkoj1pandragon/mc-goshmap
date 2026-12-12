# gosh_safehouse — 汽车旅馆 204 室安全屋功能包

严格遵循 `docs/02-style-guide.md` 美术风格与 `docs/06-功能包架构.md` 规范制作（MC 1.20.1 纯原版 16×16 像素风，零重光影与额外装饰 Mod 依赖）。

## 美术与场景元素
- **荒漠地表与公路**：红沙 / 红砂岩 / 粗泥 / 枯萎灌木 / 仙人掌 + 深灰柏油双车道公路、黄色双实线、金属防撞护栏与高杆路灯。
- **汽车旅馆 204 室**：风化陶瓦与平滑砂岩立面、锈铜/深板岩波纹金属屋顶、屋顶空调外机、百叶窗、褪色青/品红/暖黄霓虹檐带与路边 `ROUTE 66 MOTEL` 高架霓虹招牌。
- **室内整备区**：独立隔断卫生间、旧双人床、复古小电视、讲台《悬赏档案 #01》成书、东墙武器选配架（预留 `gosh_loadout` 交互）、弹药急救补给桌与无线电。
- **门口静态肌肉车**：纯原版 16×16 手拼黑色美式肌肉车（预留 `gosh_chapter` 出击交互）。

## 依赖关系
- **必选依赖**：`gosh_core`
- **可选依赖**：`gosh_enemy`、`gosh_loadout`、`gosh_chapter`（未安装时安全屋照常运行，并在状态里注明可选缺失）

## 公开命令（`gosh_safehouse:api/*`）
- `/function gosh_safehouse:api/install_origin` — 在 `world` 默认出生点 `(0, 0, 0)` 建造安全屋（地表层 `y=-1`，站立面 `y=0`）
- `/execute positioned <x> <y> <z> run function gosh_safehouse:api/install` — 在任意坐标建造安全屋（`y` 为站立地面高度）
- `/function gosh_safehouse:api/tp` — 传送回 204 室安全屋内部
- `/function gosh_safehouse:api/briefing` — 领取《悬赏档案 #01》成书
- `/function gosh_safehouse:api/atmosphere` — 锁定美西荒漠黄昏氛围（突出红沙与霓虹对比）
- `/function gosh_safehouse:api/rebuild` / `remove` — 原地重建 / 移除安全屋
- `/function gosh_safehouse:api/enable` / `disable` / `status` — 启用 / 暂停 / 查询状态
