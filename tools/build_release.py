# -*- coding: utf-8 -*-
"""把开发实例打包成「可发给别人玩」的发布包。

产出（默认 dist/ 下）：
  GoshMap-<ver>/                      # 实例目录形态：把里面的文件夹覆盖进任意 1.20.1 Forge 实例即可
    saves/GoshMap/                    # 真实文件（数据包已换成发布版，不再依赖 junction）
    config/ kubejs/ tacz/ resourcepacks/
    mods.json  fetch-mods.ps1  安装说明.txt
    modrinth.index.json
  GoshMap-<ver>.zip                   # 上面整个目录的压缩包（PCL 手动形态）
  GoshMap-<ver>.mrpack                # Modrinth 整合包（只含下载链接+哈希，不含 jar）

用法：
  python tools/build_release.py
  python tools/build_release.py --world "新的世界" --version 1.0.1
  python tools/build_release.py --instance "E:\\Games\\.minecraft\\versions\\1.20.1-Forge_47.4.29"
"""
from __future__ import annotations

import argparse
import json
import shutil
import subprocess
import sys
import urllib.request
import zipfile
from datetime import datetime, timezone
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
DEFAULT_INSTANCE = Path(r"E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29")
INSTANCE_DIRS = ["config", "kubejs", "tacz", "resourcepacks"]
INSTANCE_FILES = ["mods.json"]
API = "https://api.modrinth.com/v2"
GAME_VERSION = "1.20.1"
FORGE_VERSION = "47.4.29"
UA = {"User-Agent": "goshmap-release/1.0 (map packaging)"}


def log(msg: str) -> None:
    print(msg, flush=True)


def newest_world(instance: Path) -> Path:
    saves = instance / "saves"
    worlds = [p for p in saves.iterdir() if p.is_dir() and (p / "level.dat").exists()]
    if not worlds:
        raise SystemExit(f"实例里没有可用存档：{saves}")
    return max(worlds, key=lambda p: p.stat().st_mtime)


def copy_tree(src: Path, dst: Path, ignore_datapacks: bool = False) -> None:
    def ignore(dirpath, names):
        skip = set()
        # 游戏正在运行时 session.lock 会被占用，发布包里不需要它
        if "session.lock" in names:
            skip.add("session.lock")
        if ignore_datapacks and Path(dirpath).name == "datapacks":
            skip.update(names)
        return skip

    shutil.copytree(src, dst, ignore=ignore, dirs_exist_ok=True)
    log(f"  copy {src.name or src} -> {dst}")


def resolve_mods(mods_json: Path) -> list[dict]:
    """按 Modrinth API 解析每个 slug 的最新 forge/1.20.1 版本，返回 mrpack files 列表。"""
    data = json.loads(mods_json.read_text(encoding="utf-8"))
    files = []
    for mod in data["mods"]:
        if not mod.get("enabled", True):
            continue
        slug = mod["slug"]
        url = f"{API}/project/{slug}/version?game_versions=%5B%22{GAME_VERSION}%22%5D&loaders=%5B%22forge%22%5D"
        with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=30) as resp:
            versions = json.loads(resp.read().decode("utf-8"))
        if not versions:
            raise SystemExit(f"Modrinth 上没有 {slug} 的 {GAME_VERSION}/forge 版本")
        versions.sort(key=lambda v: v["date_published"], reverse=True)
        v = versions[0]
        main = next((f for f in v["files"] if f.get("primary")), v["files"][0])
        files.append(
            {
                "path": f"mods/{main['filename']}",
                "hashes": {"sha1": main["hashes"]["sha1"], "sha512": main["hashes"]["sha512"]},
                "env": {"client": "required", "server": "required"},
                "downloads": [main["url"]],
                "fileSize": main["size"],
            }
        )
        log(f"  mod {slug:<28} {v['version_number']:<18} {main['filename']}")
    return files


def write_mrpack_index(out: Path, mod_files: list[dict], version: str) -> Path:
    index = {
        "formatVersion": 1,
        "game": "minecraft",
        "versionId": version,
        "name": "GoshMap",
        "summary": "GoshMap Chapter 1 - a Sift Heads style top-down shooter map for Minecraft 1.20.1",
        "files": mod_files,
        "dependencies": {"minecraft": GAME_VERSION, "forge": FORGE_VERSION},
    }
    path = out / "modrinth.index.json"
    path.write_text(json.dumps(index, ensure_ascii=False, indent=2), encoding="utf-8")
    return path


def zip_dir(src: Path, dst: Path, base: str) -> int:
    if dst.exists():
        dst.unlink()
    count = 0
    with zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED, compresslevel=6) as zf:
        for p in sorted(src.rglob("*")):
            if p.is_file():
                zf.write(p, Path(base) / p.relative_to(src))
                count += 1
    log(f"  zip {dst.name}: {count} files, {dst.stat().st_size / 1024 / 1024:.1f} MB")
    return count


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--instance", type=Path, default=DEFAULT_INSTANCE)
    ap.add_argument("--world", default="")
    ap.add_argument("--map-name", default="GoshMap")
    ap.add_argument("--version", default="1.0.0")
    ap.add_argument("--out", type=Path, default=REPO / "dist")
    ap.add_argument("--no-mrpack", action="store_true")
    args = ap.parse_args()

    instance: Path = args.instance
    if not (instance / "mods").is_dir():
        raise SystemExit(f"不像一个 Forge 实例：{instance}")
    world = instance / "saves" / args.world if args.world else newest_world(instance)
    if not (world / "level.dat").exists():
        raise SystemExit(f"存档不存在：{world}")

    dest = args.out.resolve() / f"{args.map_name}-{args.version}"
    if dest.exists():
        shutil.rmtree(dest)
    dest.mkdir(parents=True)

    log(f"[1/5] 世界：{world.name}")
    saves_dest = dest / "saves" / args.map_name
    copy_tree(world, saves_dest, ignore_datapacks=True)

    log("[2/5] 发布版数据包")
    subprocess.run(
        [sys.executable, str(REPO / "tools" / "release_datapack.py"), str(saves_dest / "datapacks" / "gosh_chapter1")],
        check=True,
    )

    log("[3/5] 实例级目录")
    for name in INSTANCE_DIRS:
        src = instance / name
        if src.is_dir():
            copy_tree(src, dest / name)
    for name in INSTANCE_FILES:
        src = REPO / name
        if src.is_file():
            shutil.copy2(src, dest / name)
            log(f"  copy {name}")
    shutil.copy2(REPO / "tools" / "fetch-mods.ps1", dest / "fetch-mods.ps1")
    shutil.copy2(REPO / "docs" / "release" / "安装说明.txt", dest / "安装说明.txt")
    log("  copy fetch-mods.ps1, 安装说明.txt")

    log("[4/5] 解析 mod 版本（Modrinth API）")
    mod_files = resolve_mods(REPO / "mods.json")
    write_mrpack_index(dest, mod_files, args.version)

    log("[5/5] 打包")
    zip_dir(dest, args.out / f"{args.map_name}-{args.version}.zip", dest.name)
    if not args.no_mrpack:
        mr_work = args.out / f"_mrpack_{args.version}"
        if mr_work.exists():
            shutil.rmtree(mr_work)
        mr_work.mkdir(parents=True)
        (mr_work / "modrinth.index.json").write_text(
            (dest / "modrinth.index.json").read_text(encoding="utf-8"), encoding="utf-8"
        )
        overrides = mr_work / "overrides"
        overrides.mkdir()
        for name in ["config", "kubejs", "tacz", "resourcepacks", "saves"]:
            if (dest / name).is_dir():
                shutil.copytree(dest / name, overrides / name)
        zip_dir(mr_work, args.out / f"{args.map_name}-{args.version}.mrpack", "")
        shutil.rmtree(mr_work)

    log("")
    log(f"完成：{dest}")
    log(f"  {args.map_name}-{args.version}.zip / .mrpack 在 {args.out}")
    log(f"  mod 数量：{len(mod_files)}（{datetime.now(timezone.utc):%Y-%m-%d %H:%M} UTC 解析）")
    return 0


if __name__ == "__main__":
    sys.exit(main())
