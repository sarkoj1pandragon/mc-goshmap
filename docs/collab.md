> **交接/自查入口：[docs/08-交接清单.md](08-交接清单.md)**（环境→装包→验收→命令→限制，一份看完）。

# 协作说明（Git + 存档同步）

> 本项目是「代码化地图」：**世界 = 数据包函数 / 结构文件生成的结果**，
> 存档只是产物。所以 Git 只管文本，存档走备份共享。

## 一、仓库里放什么、不放什么

| 放（进 Git） | 不放（.gitignore 已排除） |
| :--- | :--- |
| `module/` 全部（mcfunction / json / structures/*.nbt） | `saves/`、`world/`（存档本体，GB 级二进制） |
| `kubejs/` 脚本 | `logs/`、`crash-reports/` |
| `docs/`、`mods.json`、`tools/` | `mods/*.jar`（用 `fetch-mods.ps1` 还原） |
| `config/` 中需要共享的配置 | `options.txt`、账号文件等本机差异 |

## 二、两个人的日常流程

### 每天开始

```powershell
git pull --rebase        # 先拉，避免分叉
```

### 写功能（开分支，别直接改 main）

```powershell
git switch -c feat/level1          # 一次任务一个分支
# …改文件…
git add -A
git commit -m "feat(level1): 加油站外景 + 第一波敌人"
git push -u origin feat/level1
```

然后在 GitHub 上开 Pull Request → 对方看一眼 → 合并进 `main`。

### 冲突处理

文本文件冲突直接在编辑器里解；**mcfunction 冲突几乎都是"两人改了同一个函数"**，解决办法：
- 一个函数只归一个人维护；
- 或者拆文件：`level1_p1` / `level1_p2`，再写一个 `level1` 顺序调用。

## 三、存档怎么同步（关键）

存档 `saves/<世界名>` 是二进制，**不要进 Git**。按下面三层来：

1. **谁主建，谁持有存档**：同一时间只允许一个人在游戏里改存档（另一个改代码时先退出）。
2. **交接时传 zip**：把整个世界文件夹压缩，发群文件/网盘，命名 `goshmap_YYYYMMDD.zip`。收到的人解压到 `saves/`，名字保持一致，否则数据包链接会断。
3. **长期备份**：每周一份，放进 `backups/`（已 gitignore），或网盘保留 3 份。

> 数据包、KubeJS 脚本通过 junction 指向仓库，所以**这些内容改了立刻生效，不需要传 zip**。

## 四、两人都想要盖楼时：用结构文件协作

MC 的 `/structure` 可以把建筑导出成 `.nbt`，这是"建筑进 Git"的正确姿势：

```mcfunction
# 建筑者在游戏里选中区域导出
/structure save gas_station 0 0 -400 40 20 40
# 导出位置：<存档>/generated/minecraft/structures/gas_station.nbt
# 复制到仓库：module/gosh_safehouse/data/gosh/structures/gas_station.nbt
```

```mcfunction
# 任何人在任何存档里放置（函数里调用）
place structure gosh:gas_station 0 0 -400
```

`.nbt` 是二进制但只有几十 KB，Git 能存，冲突概率低。
**推荐分工：建筑手用 structure 交付，逻辑手用 kubejs/datapack 交付，两边互不阻塞。**

## 五、新成员上手 5 步

1. 装 Java 17 + PCL2，建 1.20.1-Forge 47.4.29 实例（开版本隔离）。
2. `git clone https://github.com/sarkoj1pandragon/mc-goshmap.git`
3. 在仓库根跑 `powershell -ExecutionPolicy Bypass -File tools/fetch-mods.ps1 -ModsDir "<实例>\mods"`。
4. 按 `docs/dev-setup.md` 建 3 个 junction（kubejs / resourcepacks / 存档 datapacks）。
5. 进游戏 `/reload`，看到 `[gosh] 第一章数据包已加载` 即成功。

## 六、提交信息规范

```
phase0: 骨架搭建
feat(level1): 新功能
fix: 修 bug
docs: 文档
refactor: 重构（不改行为）
content: 建筑/贴图/音效资源
```

## 七、当前分工建议

| 角色 | 负责 | 交付物 |
| :--- | :--- | :--- |
| 逻辑手 | 数据包函数、KubeJS、阶段机、AI 行为 | `module/`、`kubejs/` |
| 建筑手 | 关卡场景、安全屋、掩体布置 | `structures/*.nbt` + 少量函数调用 |
| 共同 | 单人流程回归、发布打包 | 每周一次 zip 备份 |
