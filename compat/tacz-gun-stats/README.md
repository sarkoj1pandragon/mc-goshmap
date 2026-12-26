# GOSH 枪械和配件数值

这份配置覆盖 TaCZ 默认枪包中的同名文件，**会影响当前游戏实例里的所有存档，以及使用这些枪械的玩家和 NPC**。如果只想调敌人的精准度、开火间隔或伤害倍率，直接看[敌人包的枪械战斗参数](../../packs/gosh_enemy/README.md#枪械战斗参数)。

## 安装到游戏实例

以下步骤适用于[模组清单](../../docs/modlist.md#发布模组一览)中的 TaCZ 1.2.0-hotfix2。游戏目录是启动器当前实例实际使用的文件夹，里面能看到 `mods/` 和 `saves/`。使用版本隔离时，常见位置是 `.minecraft/versions/<实例名>/`。

1. **生成默认枪包。** 安装 TaCZ 和前置模组，启动到主菜单后完全退出。确认游戏目录下有 `tacz/tacz_default_gun/gunpack.meta.json` 和 `tacz/tacz-pre.toml`。已有这两个文件就跳过启动步骤。
2. **备份。** 把整个 `tacz_default_gun/` 和 `tacz-pre.toml` 复制到游戏目录的 `tacz/` 之外。保留原来的目录结构，方便回退。
3. **保留本地修改。** 用文本编辑器打开 `tacz/tacz-pre.toml`，在已有的 `[gunpack]` 段把 `DefaultPackDebug` 改成 `true`。关闭此选项时，TaCZ 版本或内置资源发生变化，启动游戏可能会覆盖本地改动。
4. **合并文件。** 从仓库的 [`compat/tacz-gun-stats/`](./) 复制 [`data/`](data/) 文件夹，粘贴到游戏目录的 `tacz/tacz_default_gun/` 里面。选择合并文件夹、覆盖同名文件。保留原有的 `assets/`、`gunpack.meta.json` 和其余文件。已有自定义枪械时，建议改用下方的[按文件安装](#按文件安装)。
5. **重新启动游戏。** 进入独立测试存档，按[验证方法](#验证与回退)检查。换过模组 JAR 或修改过 `tacz-pre.toml` 时需要彻底重启。

以 AK-47 为例，安装前后应是这两条路径。路径中两层 `data` 之间隔着 `tacz`。

```text
仓库    compat/tacz-gun-stats/data/tacz/data/guns/ak47_data.json
实例    tacz/tacz_default_gun/data/tacz/data/guns/ak47_data.json
```

这里采用合并默认枪包的方式。只复制 `data/`，不需要复制 `pack.mcmeta`，也不用把整个 `tacz-gun-stats/` 放进 `mods/`、`resourcepacks/` 或存档的 `datapacks/`。拉取仓库更新后，已安装的副本需要手动同步。

## 按文件安装

对照上述版本内置的默认枪包，忽略注释和排版后，本次有以下五个文件的数值不同。只想装这批改动时，按相同的相对路径把它们逐个复制到 `tacz/tacz_default_gun/` 下。若你也改过其中某个文件，先比较差异，保留自己的改动。

| 文件 | 相对默认枪包的改动 |
|---|---|
| [AK-47](data/tacz/data/guns/ak47_data.json) | 基础伤害、距离分段、爆头倍率 |
| [M9A4](data/tacz/data/guns/m9a4_data.json) | 基础伤害、距离分段、爆头倍率 |
| [MP5A5](data/tacz/data/guns/hk_mp5a5_data.json) | 基础伤害、距离分段 |
| [M870](data/tacz/data/guns/m870_data.json) | 基础伤害、距离分段、爆头倍率 |
| [幽灵手枪消音器](data/tacz/data/attachments/muzzle_silencer_wraith_data.json) | 将 `head_shot.addend` 从 `0.25` 调为 `0`，移除这件配件提供的额外爆头加成 |

## 调整数值

先改仓库里的文件，再把同一份文件复制到实例的对应位置。只改实例也能试数值，确定后记得把改动带回仓库。配置文件允许 `//` 注释，建议用支持带注释 JSON 的编辑器，保存为 UTF-8。

- 枪械参数在 [`data/tacz/data/guns/`](data/tacz/data/guns/)，配件参数在 [`data/tacz/data/attachments/`](data/tacz/data/attachments/)。更多字段见[字段翻译](字段翻译.md)。
- 不清楚注册 ID 对应哪个文件时，先查 [`data/tacz/index/`](data/tacz/index/)。例如 `tacz:ak47` 对应[枪械索引](data/tacz/index/guns/ak47.json)，其中 `"data": "tacz:ak47_data"` 指向 [`ak47_data.json`](data/tacz/data/guns/ak47_data.json)。只改数值时保留原来的文件名和索引。

### 如何只调整 AK 的近距离伤害

在 [AK 配置](data/tacz/data/guns/ak47_data.json)里，`bullet.damage` 是 `12`，但这把枪还定义了 `bullet.extra_damage.damage_adjust`。**有分段表时，TaCZ 用表内对应距离的伤害计算命中。只改 `bullet.damage` 不会改掉表里的数值。** 没有分段表时才用基础伤害。

例如只想把第一段伤害从 `9` 调到 `10`，在原来的 `damage_adjust` 数组中只改第一行的 `damage`。改完后的数组如下，保留外层字段和原有逗号。

```json
[
  { "distance": 20, "damage": 10 },
  { "distance": 40, "damage": 6 },
  { "distance": "infinite", "damage": 3 }
]
```

把各段按距离从近到远排列，最后保留字符串 `"infinite"`。无配件时，这个例子在 10、30、50 格分别取 10、6、3。配件可能改变有效距离，爆头、护甲和敌人专属倍率也会影响最终扣血。

### 常用字段

| 想调整什么 | 改哪里 | 注意事项 |
|---|---|---|
| 射速 | `rpm` | 单位为发/分钟。600 发/分钟对应理论每秒 10 发。敌人还受射击间隔和连射设置限制 |
| 弹匣 | `ammo_amount`、`extended_mag_ammo_amount` | 前者是标准容量，后者是各级扩容后的总容量。改容量后还要核对[配装包](../../packs/gosh_loadout/README.md)和[敌人的初始装弹量](../../packs/gosh_enemy/README.md#统一调整敌人数值) |
| 爆头与穿甲 | `bullet.extra_damage.head_shot_multiplier`、`bullet.extra_damage.armor_ignore` | 爆头用倍率，穿甲用比例。`0.25` 表示 25% |
| 霰弹 | `bullet.bullet_amount`、`bullet.extra_damage.damage_adjust` | TaCZ 会把一发的伤害分摊到弹丸。以 [M870](data/tacz/data/guns/m870_data.json) 为例，9 颗弹丸只命中一部分时，扣血会更少 |
| 换弹与上膛 | `reload.feed`、`reload.cooldown`、`script_param` | 先查枪上有没有 `script`。AK 有扩容弹匣的独立时间，M870 的逐发装填由脚本参数 `intro`、`loop`、`ending` 等控制 |
| 后坐与散布 | `recoil.pitch`、`recoil.yaw`、`inaccuracy` | 分别检查垂直后坐、水平后坐和各姿态散布。测试时固定姿态与配件 |

配件里的 `addend` 是加数，`multiplier` 是乘数。比如把[幽灵手枪消音器](data/tacz/data/attachments/muzzle_silencer_wraith_data.json)的 `head_shot.addend` 设为 `0`，仍会保留枪本身的爆头倍率。想改 GOSH 是否因枪声报警，还要看[警报包识别的枪口配件](../../packs/gosh_alarm/README.md#枪声怎么识别)，调小声音传播距离不会自动改变报警规则。

## 验证与回退

1. 先核对**实例里的文件**。按本仓库原样安装时，AK 的 `bullet.extra_damage.head_shot_multiplier` 为 `2`，第一段是 20 格、伤害 9。默认枪包的爆头倍率为 `1.5`。如果仍是默认值，检查实例目录、文件层级和启动时是否被覆盖。
2. 只改了枪包 JSON 时，可在允许使用命令的独立测试存档执行 `/tacz reload`。没有权限或加载失败时，退出游戏，检查 `logs/latest.log` 中的文件名和解析错误，修好后完整重启。单独修改敌人包时按[敌人配置说明](../../packs/gosh_enemy/README.md#统一调整敌人数值)执行 `/reload`。
3. 在独立测试存档用同一把无配件的枪，对相同条件、无护甲的目标打身体，分别在距离阈值前后测试。一次只改一个字段。对照上面的例子，10 格的命中应有变化，30 格和 50 格保持不变。
4. 要撤销这次安装，退出游戏，用备份恢复改过的文件和 `tacz-pre.toml`，再启动。升级 TaCZ 时先保留旧配置，核对新版默认枪包的字段后再合并需要的改动。
