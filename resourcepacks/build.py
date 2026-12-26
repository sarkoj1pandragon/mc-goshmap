"""Build the single-player world pack from gosh_assets without editing the client."""

import argparse
import json
from pathlib import Path
import re
from tempfile import NamedTemporaryFile
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo


HERE = Path(__file__).resolve().parent
SOURCE = HERE / "gosh_assets"
TARGET = HERE.parent / "saves" / "Gosh_main" / "resources.zip"


def collect():
    entries = {name: (SOURCE / name).read_bytes() for name in ("pack.mcmeta", "pack.png")}
    if json.loads(entries["pack.mcmeta"])["pack"]["pack_format"] != 15:
        raise SystemExit("Minecraft 1.20.1 需要 pack_format 15")
    for path in sorted((SOURCE / "assets").rglob("*")):
        if not path.is_file() or path.name.startswith("."):
            continue
        name = path.relative_to(SOURCE).as_posix()
        if not re.fullmatch(r"assets/[a-z0-9_.-]+/[a-z0-9_./-]+", name):
            raise SystemExit(f"资源路径包含不支持的字符：{name}")
        data = path.read_bytes()
        if name.endswith((".json", ".mcmeta")):
            json.loads(data)
        entries[name] = data
    if not any(name.startswith("assets/") for name in entries):
        raise SystemExit("没有找到资源文件")
    return entries


def verify(archive, entries):
    with ZipFile(archive) as pack:
        if sorted(pack.namelist()) != sorted(entries):
            raise SystemExit("存档资源包的文件清单和源码不同")
        for name, data in entries.items():
            if pack.read(name) != data:
                raise SystemExit(f"存档资源与源码不同：{name}")


def main():
    parser = argparse.ArgumentParser(description="从 gosh_assets 生成仓库主存档的 resources.zip")
    parser.add_argument("--check", action="store_true", help="只核对存档内的资源，不写入文件")
    args = parser.parse_args()
    entries = collect()
    if args.check:
        verify(TARGET, entries)
    else:
        # Keep the old archive intact until the complete replacement passes verification.
        with NamedTemporaryFile(dir=TARGET.parent, delete=False) as tmp:
            staging = Path(tmp.name)
        try:
            with ZipFile(staging, "w") as pack:
                for name, data in entries.items():
                    pack.writestr(ZipInfo(name), data, compress_type=ZIP_DEFLATED)
            verify(staging, entries)
            staging.replace(TARGET)
        finally:
            staging.unlink(missing_ok=True)
    print(f"已核对 {len(entries)} 个文件：{TARGET}")


if __name__ == "__main__":
    main()
