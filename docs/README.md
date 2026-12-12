# 文档索引（找不到东西先看这里）

| 文档 | 用途 | 状态 |
| :--- | :--- | :--- |
| [01-constitution.md](01-constitution.md) | 项目宪法/总纲 | 定稿 |
| [02-style-guide.md](02-style-guide.md) | 美术与命名风格规范 | 定稿 |
| [03-gdd.md](03-gdd.md) | 游戏设计文档（章节、系统、关卡结构） | 草案/迭代中 |
| [04-mvp.md](04-mvp.md) | MVP 范围与验收 | 草案 |
| [05-action-plan.md](05-action-plan.md) | **主行动清单**（按阶段排期，含验收标准） | 执行中 |
| [06-reserve-plan.md](06-reserve-plan.md) | **预备功能文档**（设计储备、暂缓项及原测试用例） | 未排期 |
| [07-enemy-spawn-logic.md](07-enemy-spawn-logic.md) | **敌人生成逻辑**（生成点 / 潜行外10格 / 4人小队 / 布点规范） | 执行中 |
| [commands.md](commands.md) | **测试与调试命令手册**（每轮必翻） | 常用 |
| [dev-setup.md](dev-setup.md) | 开发环境搭建/复现 | 常用 |
| [collab.md](collab.md) | 协作大原则（Git/存档交接/结构文件） | 定稿 |
| [modlist.md](modlist.md) | Mod 下载台账（版本/用途） | 动态 |
| [bugs.md](bugs.md) | 已知问题与踩坑记录（B-xxx） | 动态 |
| [acceptance/phase1-rehearsal.md](acceptance/phase1-rehearsal.md) | 阶段 1 验收清单 | 动态 |

> 模块清单在仓库根 `module/INDEX.md`（不在 docs 里，因为它是可交付物的一部分）。

当前以单人流程为开发与验收范围，暂缓项目见 [06 预备功能文档](06-reserve-plan.md) RP-3、RP-4。

## 每轮迭代的固定动作
1. 看 `05-action-plan.md` 当前阶段 → 做一项 → 按验收标准验 → 勾选。
2. 遇到坑：先查 `bugs.md`，解决了就补一条。
3. 新想法/暂不排期：写进 `06-reserve-plan.md`，不要塞进主计划。
4. 每次提交前 `git add -A && git commit`，push 失败重试（网络抖动常见）。
