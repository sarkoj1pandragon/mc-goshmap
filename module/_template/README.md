# 新模块骨架（复制使用）

```powershell
Copy-Item module\_template module\gosh_<功能> -Recurse
```

改这几处：

1. `pack.mcmeta` → description 写模块名。
2. `module.json` → `id` / `name` / `version` / `namespace` / `commands` / `contains`。
3. `data\gosh_template\` → 目录名改成本模块的命名空间（如 `data\gosh_trap\`），函数内容改成你的功能。
4. `tools\phase1_audit.py` → 新用到的物品/方块 ID 加进白名单。
5. `module\INDEX.md` → 表格加一行。

## 约定

- 入口函数固定叫 `install`（`/function <ns>:install`），想给玩家更多开关就放 `place` / `toggle` / `remove` 之类，并在 `module.json.commands` 里登记。
- 放置类模块必须召唤锚点：`summon minecraft:marker ~ ~-1 ~ {Tags:["gosh.anchor"]}`，之后所有坐标相对它计算；重复放置前先 `kill @e[type=minecraft:marker,tag=gosh.anchor]`。
- 别写绝对坐标，审计会拦。
- 改完跑一遍：`python tools\phase1_audit.py` → 应 0 失败。
