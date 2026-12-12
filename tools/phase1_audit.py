# -*- coding: utf-8 -*-
"""阶段1交付前的统一校验（只读，不改文件）。
用法：
    tools\py.cmd tools\phase1_audit.py
退出码：0 全部通过；1 存在 FAIL。
"""
import json
import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PACK = ROOT / "module" / "gosh_safehouse"
MODDIR = ROOT / "module"
INST = Path(os.environ.get(
    "MC_INSTANCE",
    r"E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29"))
GUNPACK = INST / "tacz" / "tacz_default_gun"

fails: list[str] = []
warns: list[str] = []
oks: list[str] = []


def ok(msg: str) -> None:
    oks.append(msg)


def fail(msg: str) -> None:
    fails.append(msg)


def warn(msg: str) -> None:
    warns.append(msg)


def load_json(path: Path):
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except Exception as e:  # noqa: BLE001
        fail(f"JSON 解析失败 {path}: {e}")
        return None


def pack_index(kind: str) -> set[str]:
    d = GUNPACK / "data" / "tacz" / "index" / kind
    if not d.is_dir():
        return set()
    return {p.stem for p in d.glob("*.json")}


GUNS = pack_index("guns")
ATTACHMENTS = pack_index("attachments")
AMMO = pack_index("ammo")
BLOCKS_STATES = set()
assets_zips = [INST / "mods" / f for f in os.listdir(INST / "mods")] if (INST / "mods").is_dir() else []


def tacz_blocks() -> set[str]:
    jar = next((p for p in assets_zips if re.match(r"tacz-forge-", p.name)), None)
    if not jar:
        return set()
    import zipfile
    names = set()
    with zipfile.ZipFile(jar) as z:
        for n in z.namelist():
            m = re.match(r"assets/tacz/blockstates/(.+)\.json", n)
            if m:
                names.add(m.group(1).split("/")[-1])
    return names


BLOCK_IDS = tacz_blocks()

# ---------- 1. 数据包基本结构 ----------
mcmeta = load_json(PACK / "pack.mcmeta")
if mcmeta:
    fmt = mcmeta.get("pack", {}).get("pack_format")
    if fmt == 15:
        ok("pack.mcmeta pack_format=15（1.20.1）")
    else:
        fail(f"pack.mcmeta pack_format={fmt}，1.20.1 应为 15")

for tag, fn in (("load", "gosh:load"), ("tick", "gosh:tick")):
    f = PACK / "data" / "minecraft" / "tags" / "functions" / f"{tag}.json"
    data = load_json(f) if f.exists() else None
    if not data:
        fail(f"缺少函数标签 {f.relative_to(ROOT)}")
        continue
    target = next(iter(data.get("values", [])), None)
    if target != fn:
        fail(f"{tag}.json 指向 {target}，应为 {fn}")
    elif not (PACK / "data" / f"{fn.split(':')[0]}/functions/{fn.split(':')[1]}.mcfunction").exists():
        fail(f"{tag}.json 指向的函数不存在：{fn}")
    else:
        ok(f"{tag}.json → {fn}（存在）")

# ---------- 2. 逐条命令静态检查 ----------
FUNC_RE = re.compile(r"\bfunction\s+(gosh:[a-z0-9_/]+)")
ID_RE = re.compile(r"\b(tacz:[a-z0-9_]+)")
GUNID_RE = re.compile(r"GunId\s*:\s*\"(tacz:[a-z0-9_]+)\"")
AMMOID_RE = re.compile(r"AmmoId\s*:\s*\"(tacz:[a-z0-9_]+)\"")
ATT_RE = re.compile(r"AttachmentId\s*:\s*\"(tacz:[a-z0-9_]+)\"")
BLOCK_RE = re.compile(r"\b(?:setblock\s+[-\d]+\s+[-\d]+\s+[-\d]+\s+|fill\s+[-\d]\S*\s+[-\d]+\s+[-\d]+\s+[-\d]+\s+[-\d]+\s+[-\d]+\s+)(tacz:[a-z0-9_]+)")
WITH_RE = re.compile(r"item replace (?:block|entity)\s+\S+\s+container\.\d+\s+with\s+(tacz:[a-z0-9_]+)\s+(\d+)")
ABS_COORD_RE = re.compile(r"\b(?:setblock|fill|tp|positioned)\s+-?\d")
ALLOW_ABSOLUTE = re.compile(r"^debug/goto_(?:10|20|30|40|50)\.mcfunction$")

BARE_NS_RE = re.compile('(?<!["\'])([A-Za-z_][A-Za-z0-9_]*):([a-z0-9_.+-]+:[a-z0-9_./+-]+)')
SCORE_CMP_RE = re.compile(r"\bif score \S+ \S+ [<>] ")


mcfuncs = sorted(PACK.rglob("*.mcfunction"))
names = {f.relative_to(PACK).as_posix() for f in mcfuncs}
problems = 0
for f in mcfuncs:
    rel = f.relative_to(PACK).as_posix()
    text = f.read_text(encoding="utf-8")
    # 括号平衡（跳过注释行）
    depth = 0
    for i, line in enumerate(text.splitlines(), 1):
        if line.lstrip().startswith("#"):
            continue
        for ch in line:
            if ch in "{[":
                depth += 1
            elif ch in "}]":
                depth -= 1
        if depth < 0:
            fail(f"{rel}:{i} 括号提前闭合")
            problems += 1
            break
    if depth != 0:
        fail(f"{rel} 括号不平衡（剩余 {depth}）")
        problems += 1
    for m in FUNC_RE.finditer(text):
        target = m.group(1).replace("gosh:", "")
        if not (PACK / "data" / "gosh" / "functions" / f"{target}.mcfunction").exists():
            fail(f"{rel} 引用了不存在的函数 {m.group(1)}")
            problems += 1
    for m in GUNID_RE.finditer(text):
        gid = m.group(1)
        if gid.replace("tacz:", "") not in GUNS:
            fail(f"{rel} 枪 id 不在枪包 {gid}")
            problems += 1
    for m in AMMOID_RE.finditer(text):
        aid = m.group(1)
        if aid.replace("tacz:", "") not in AMMO:
            fail(f"{rel} 弹药 id 不在枪包 {aid}")
            problems += 1
    for m in ATT_RE.finditer(text):
        tid = m.group(1)
        if tid.replace("tacz:", "") not in ATTACHMENTS:
            fail(f"{rel} 配件 id 不在枪包 {tid}")
            problems += 1
    for m in BLOCK_RE.finditer(text):
        bid = m.group(1)
        if bid.replace("tacz:", "") not in BLOCK_IDS:
            fail(f"{rel} 方块 id 不存在 {bid}")
            problems += 1
    # SNBT 无引号字符串不允许冒号（1.20.1 解析到冒号就断），否则整个函数加载失败
    for i, line in enumerate(text.splitlines(), 1):
        if line.lstrip().startswith("#"):
            continue
        for m in BARE_NS_RE.finditer(line):
            fail(f"{rel}:{i} SNBT 未加引号：{m.group(0)}（应写 {m.group(1)}:\"{m.group(2)}\"）")
            problems += 1
    # 1.20.1 的 execute if score 不支持 < > 比较符，改用 gosh.diff 差值
    for i, line in enumerate(text.splitlines(), 1):
        if line.lstrip().startswith("#"):
            continue
        if SCORE_CMP_RE.search(line):
            fail(f"{rel}:{i} execute if score 用了比较符（1.20.1 不支持），改用差值 + matches 区间")
            problems += 1
    # 模块化要求：场景/逻辑函数必须是锚点相对（~），不允许写死绝对坐标
    if not ALLOW_ABSOLUTE.match(rel):
        for i, line in enumerate(text.splitlines(), 1):
            if line.lstrip().startswith("#"):
                continue
            if ABS_COORD_RE.search(line):
                fail(f"{rel}:{i} 硬编码绝对坐标（模块化要求用 ~ 相对锚点）：{line.strip()[:70]}")
                problems += 1
    for m in WITH_RE.finditer(text):
        if int(m.group(2)) > 64:
            fail(f"{rel} 单格数量超过 64：{m.group(1)} x{m.group(2)}")
            problems += 1
if problems == 0:
    ok(f"{len(mcfuncs)} 个 mcfunction 全部通过静态检查（括号/函数引用/id/单格数量）")

# ---------- 3. 战利品表 ----------
lt_files = []
for mdir in sorted(MODDIR.iterdir()):
    if mdir.is_dir():
        lt_files += sorted((mdir / "data" / "gosh" / "loot_tables" / "loadout").glob("*.json"))
for f in lt_files:
    data = load_json(f)
    if not data:
        continue
    text = f.read_text(encoding="utf-8")
    # 战利品表里的 id 既可能是「枪包索引 id」（枪/配件/弹药），也可能是「物品 id」
    ITEM_IDS = {"tacz:modern_kinetic_gun", "tacz:ammo", "tacz:attachment"}
    bad = [i for i in ID_RE.findall(text)
           if i not in ITEM_IDS
           and i.replace("tacz:", "") not in (GUNS | ATTACHMENTS | AMMO | BLOCK_IDS)]
    if bad:
        fail(f"{f.name} 含未知 id: {sorted(set(bad))}")
    else:
        ok(f"{f.name} 战利品表 id 合法")
npc_lt = PACK / "data" / "tacznpcs" / "loot_tables" / "entities" / "npc.json"
if npc_lt.exists():
    load_json(npc_lt)
    ok("tacznpcs:entities/npc 掉落表可解析")

# ---------- 4. 配置与模板 ----------
loadouts = load_json(ROOT / "instance" / "config" / "tacznpc_loadouts.json") or {}
for tname, t in loadouts.items():
    if tname == "default":
        continue
    table = (t.get("equipment") or {}).get("table")
    primary = t.get("primary")
    # TACZ: Npcs 只有 primary/secondary 会「拿在手里」，只配 equipment 表会让 NPC 空手只能近战
    if not table and not primary:
        if not tname.startswith("gosh_civilian"):
            warn(f"模板 {tname} 既没有 primary 也没有 equipment.table，NPC 会空手只能近战")
        continue
    if primary:
        if not primary.startswith("%"):
            fail(f"模板 {tname} 的 primary 要写成 %tacz:xxx（`%` 前缀才会变成枪），实际 {primary}")
        elif primary[1:].split(":", 1)[-1] not in GUNS:
            fail(f"模板 {tname} 的 primary 枪 id 不在枪包 {primary}")
    if table:
        ns, path = table.split(":", 1)
        rel = Path("data") / ns / "loot_tables" / f"{path}.json"
        if not any((m / rel).exists() for m in MODDIR.iterdir() if m.is_dir()):
            fail(f"模板 {tname} 引用的战利品表不存在 {table}")
if not any("primary 要写成" in f or "primary 枪 id" in f or "战利品表不存在" in f for f in fails):
    ok(f"{len(loadouts)} 个 NPC 模板的 primary / 战利品表引用合法")

# 每个兵种模块的 spawn.mcfunction：模板名存在 + 手上真给枪（item replace ... modern_kinetic_gun）
before = len(fails)
for spawn in sorted(MODDIR.glob("gosh_enemy_*/data/gosh_enemy_*/functions/spawn.mcfunction")):
    text = spawn.read_text(encoding="utf-8")
    mod = spawn.parent.parent.parent.name
    m = re.search(r'template:"([a-z0-9_]+)"', text)
    if not m:
        fail(f"{mod}/spawn 没有 template")
        continue
    tname = m.group(1)
    if tname not in loadouts:
        fail(f"{mod}/spawn 模板 {tname} 不在配置里")
        continue
    gun = (loadouts[tname].get("primary") or "")[1:]
    if "modern_kinetic_gun" not in text or (gun and f'GunId:"{gun}"' not in text):
        fail(f"{mod}/spawn 没给 NPC 装枪（缺 item replace ... GunId:\"{gun}\"）")
if len(fails) == before:
    ok("4 个兵种 spawn 函数都给了枪，模板名与配置一致")

factions = load_json(ROOT / "instance" / "config" / "tacznpc_factions.json") or {}
for tname, t in loadouts.items():
    for key in ("aligned", "opposed"):
        for fac in t.get(key, []):
            if fac not in factions:
                fail(f"模板 {tname} 的 {key} 用了未定义势力 {fac}")
if not any("未定义势力" in f for f in fails):
    ok("模板里的势力名都在 tacznpc_factions.json 中")

# ---------- 5. KubeJS 语法 ----------
kjs = sorted((ROOT / "kubejs").rglob("*.js"))
node = None
for cand in ("node", "node.exe"):
    try:
        subprocess.run([cand, "--version"], capture_output=True, check=True)
        node = cand
        break
    except Exception:  # noqa: BLE001
        continue
if node:
    bad = 0
    for f in kjs:
        r = subprocess.run([node, "--check", str(f)], capture_output=True, text=True)
        if r.returncode != 0:
            fail(f"KubeJS 语法错误 {f.relative_to(ROOT)}: {r.stderr.strip().splitlines()[-1] if r.stderr else ''}")
            bad += 1
    if bad == 0:
        ok(f"{len(kjs)} 个 KubeJS 脚本语法检查通过")
else:
    warn("未找到 node，跳过 KubeJS 语法检查")

# ---------- 6. 实例侧部署 ----------
inst_kjs = INST / "kubejs"
if inst_kjs.exists():
    ok("实例 kubejs/ 存在（startup 脚本需重启游戏生效）")
else:
    fail("实例没有 kubejs/ 目录，npc_balance.js 不会加载")

saves = INST / "saves"
worlds = [p for p in saves.glob("*") if (p / "level.dat").exists()] if saves.is_dir() else []
if not worlds:
    warn("实例 saves/ 下没有可用世界：启动客户端后需先建世界并把数据包装进 <世界>/datapacks/")
for w in worlds:
    dp = w / "datapacks" / "gosh_safehouse"
    if not dp.exists():
        warn(f"世界 {w.name} 里没有数据包 gosh_safehouse（跑 tools\\install_module.ps1 -World \"{w.name}\"）")
    else:
        ok(f"世界 {w.name} 已挂载安全屋模块")

mods = sorted(p.name for p in (INST / "mods").glob("*.jar"))
manifest = load_json(ROOT / "mods.json") or {}
enabled_count = sum(1 for mod in manifest.get("mods", []) if mod.get("enabled", True))
if len(mods) >= enabled_count:
    ok(f"实例 mods/ 有 {len(mods)} 个 jar")
else:
    warn(f"实例 mods/ 只有 {len(mods)} 个 jar，mods.json 启用了 {enabled_count} 项")

# 配置与实例一致性
import hashlib
for name in ("tacz-common.toml", "tacz-client.toml", "tacznpc_loadouts.json", "tacznpc_factions.json"):
    a = ROOT / "instance" / "config" / name
    b = INST / "config" / name
    if a.exists() and b.exists():
        if hashlib.sha256(a.read_bytes()).hexdigest() == hashlib.sha256(b.read_bytes()).hexdigest():
            ok(f"config/{name} 与实例一致")
        else:
            warn(f"config/{name} 与实例不一致（改完没同步）")

# ---------- 模块目录结构（module/ 是唯一导入目录） ----------
MODDIR = ROOT / "module"
index_md = MODDIR / "INDEX.md"
if index_md.exists():
    ok("module/INDEX.md 使用清单存在")
else:
    fail("module/INDEX.md 缺失（模块使用清单）")

if (ROOT / "datapacks").exists():
    fail("根目录仍有 datapacks/（应只剩 module/<模块>，避免两套结构）")

INDEX_TXT = index_md.read_text(encoding="utf-8") if index_md.exists() else ""
mod_dirs = sorted(p for p in MODDIR.iterdir() if p.is_dir()) if MODDIR.is_dir() else []
for mdir in mod_dirs:
    name = mdir.name
    if name.startswith("_"):
        continue  # _template 骨架
    if name not in INDEX_TXT:
        fail(f"模块 {name} 没有登记到 module/INDEX.md")
    meta = load_json(mdir / "pack.mcmeta")
    if meta:
        if meta.get("pack", {}).get("pack_format") == 15:
            ok(f"模块 {name} pack_format=15")
        else:
            fail(f"模块 {name} pack_format 不是 15")
    mj = load_json(mdir / "module.json")
    if mj:
        if mj.get("id") == name:
            ok(f"模块 {name} module.json 的 id 与目录名一致")
        else:
            fail(f"模块 {name} module.json 的 id={mj.get('id')!r} 与目录名不一致")
        for k in ("name", "version", "entrypoint", "commands"):
            if not mj.get(k):
                fail(f"模块 {name} module.json 缺字段 {k}")
        ep = str(mj.get("entrypoint", ""))
        if ":" in ep:
            ns, fn = ep.split(":", 1)
            if not (mdir / "data" / ns / "functions" / f"{fn}.mcfunction").exists():
                fail(f"模块 {name} 的 entrypoint {ep} 指向不存在的函数文件")
            else:
                ok(f"模块 {name} entrypoint 存在：{ep}")
    else:
        fail(f"模块 {name} 缺 module.json")
    if not (mdir / "README.md").exists():
        warn(f"模块 {name} 缺 README.md（怎么装、怎么用）")

tmpl = MODDIR / "_template"
if (tmpl / "pack.mcmeta").exists() and (tmpl / "module.json").exists():
    ok("module/_template 骨架可用")
else:
    warn("module/_template 骨架不完整")

for d in ("instance/config", "instance/resourcepacks"):
    if (ROOT / d).exists():
        ok(f"{d} 存在")
    else:
        warn(f"{d} 缺失（实例级资源）")
# kubejs 允许放在根目录（实例 junction 指向它，游戏运行时挪不动）
if (ROOT / "kubejs").exists() or (ROOT / "instance" / "kubejs").exists():
    ok("kubejs/ 存在")
else:
    warn("kubejs/ 缺失（NPC 伤害倍率脚本不会加载）")

# ---------- 输出 ----------
print("=" * 62)
print("PASS")
for m in oks:
    print("  [OK]  " + m)
if warns:
    print("WARN")
    for m in warns:
        print("  [WARN] " + m)
if fails:
    print("FAIL")
    for m in fails:
        print("  [FAIL] " + m)
print("=" * 62)
print(f"结果：{len(oks)} 通过 / {len(warns)} 警告 / {len(fails)} 失败")
sys.exit(1 if fails else 0)
