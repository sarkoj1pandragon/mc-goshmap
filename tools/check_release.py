# -*- coding: utf-8 -*-
"""校验 dist 里的 .mrpack / .zip 结构（发布前自检）。"""
import json
import sys
import zipfile
from pathlib import Path

ver = sys.argv[1] if len(sys.argv) > 1 else "1.0.0"
root = Path(__file__).resolve().parents[1]
mr = root / "dist" / f"GoshMap-{ver}.mrpack"
zp = root / "dist" / f"GoshMap-{ver}.zip"
ok = True


def check(cond, msg):
    global ok
    print(("  OK   " if cond else "  FAIL ") + msg)
    ok = ok and cond


with zipfile.ZipFile(mr) as z:
    names = set(z.namelist())
    idx = json.loads(z.read("modrinth.index.json"))
print(f"{mr.name}: {len(names)} files")
check(idx["formatVersion"] == 1, "formatVersion == 1")
check(idx["dependencies"] == {"minecraft": "1.20.1", "forge": "47.4.29"}, "dependencies 1.20.1 / 47.4.29")
check(len(idx["files"]) == 14, f"mods == 14 (实际 {len(idx['files'])})")
check(all(f["downloads"][0].startswith("https://cdn.modrinth.com/") for f in idx["files"]), "下载链接全部指向 cdn.modrinth.com")
check(all(f["hashes"]["sha512"] for f in idx["files"]), "每个 mod 都有 sha512")
check("overrides/saves/GoshMap/level.dat" in names, "含世界 level.dat")
check("overrides/kubejs/startup_scripts/npc_balance.js" in names, "含 npc_balance.js")
check(any(n.startswith("overrides/tacz/tacz_default_gun/") for n in names), "含 tacz 枪包")
check(
    any(n.startswith("overrides/saves/GoshMap/datapacks/gosh_chapter1/") for n in names)
    and not any("/functions/debug/" in n for n in names),
    "发布版数据包无 debug/",
)
check(not any(n.endswith(".jar") for n in names), "包内没有 jar（只有下载链接）")

with zipfile.ZipFile(zp) as z:
    names2 = z.namelist()
print(f"{zp.name}: {len(names2)} files")
check(any(n.endswith("/saves/GoshMap/level.dat") for n in names2), "zip 含世界")
check(any(n.endswith("/安装说明.txt") for n in names2), "zip 含安装说明")
check(any(n.endswith("/fetch-mods.ps1") for n in names2), "zip 含 fetch-mods.ps1")

print("\nALL PASS" if ok else "\nHAS FAILURES")
sys.exit(0 if ok else 1)
