# release_datapack.py - build the release variant of the datapack.
#
# Copies datapacks/gosh_chapter1 and strips debug/cheat functions:
#   data/gosh/functions/debug/          (build_safehouse, goto_*, give_*, repair_table, spawn_test_range)
#   chapter1/give_kit.mcfunction        (one-command 5-gun handout)
# and rewrites pack.mcmeta description.
#
# Usage: python tools/release_datapack.py <out_dir>
import json
import shutil
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
SRC = REPO / "datapacks" / "gosh_chapter1"
DROP_FILES = [Path("data/gosh/functions/chapter1/give_kit.mcfunction")]
DROP_DIRS = [Path("data/gosh/functions/debug")]


def main() -> int:
    if len(sys.argv) != 2:
        print("usage: python tools/release_datapack.py <out_dir>")
        return 2
    out = Path(sys.argv[1]).resolve()
    if out.exists():
        shutil.rmtree(out)
    shutil.copytree(SRC, out)

    for d in DROP_DIRS:
        if (out / d).is_dir():
            shutil.rmtree(out / d)
            print(f"- removed dir  {d.as_posix()}")
    for f in DROP_FILES:
        if (out / f).is_file():
            (out / f).unlink()
            print(f"- removed file {f.as_posix()}")

    meta_path = out / "pack.mcmeta"
    meta = json.loads(meta_path.read_text(encoding="utf-8"))
    meta.setdefault("pack", {})["description"] = "GoshMap Chapter 1 (release build, no debug commands)"
    meta_path.write_text(json.dumps(meta, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    funcs = sorted(p.relative_to(out).as_posix() for p in out.rglob("*.mcfunction"))
    print(f"release datapack -> {out}")
    print(f"{len(funcs)} functions:")
    for f in funcs:
        print("  " + f)
    return 0


if __name__ == "__main__":
    sys.exit(main())
