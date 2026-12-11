# -*- coding: utf-8 -*-
"""修复 .mcfunction 里 SNBT 的未加引号命名空间值（如 id:tacz:m700 -> id:"tacz:m700"）。

背景：1.20.1 的 SNBT 无引号字符串只允许 `[A-Za-z0-9_.+-]`，**冒号不在其中**，
所以 `id:tacz:m700` 会在 `tacz` 处断开，整个函数加载失败
（日志：Whilst parsing command on line N: 缺少 } at position ...）。

用法：tools\py.cmd tools\fix_snbt_quotes.py --check|--fix <file...>
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

# key:value 里 value 是形如 ns:path 的裸字符串
BARE_NS = re.compile(r'(?<!["\'])(?P<key>[A-Za-z_][A-Za-z0-9_]*):(?P<val>[a-z0-9_.+-]+:[a-z0-9_./+-]+)')


def process(path: Path, fix: bool) -> int:
    text = path.read_text(encoding="utf-8")
    hits = 0
    out_lines = []
    for lineno, line in enumerate(text.splitlines(keepends=True), 1):
        new = BARE_NS.sub(lambda m: f'{m.group("key")}:"{m.group("val")}"', line)
        if new != line:
            hits += len(BARE_NS.findall(line))
            print(f"{path}:{lineno}: {hits} 处 -> {new.strip()[:120]}")
        out_lines.append(new)
    if fix and hits:
        path.write_text("".join(out_lines), encoding="utf-8", newline="")
    return hits


def main() -> int:
    args = sys.argv[1:]
    fix = "--fix" in args
    files = [a for a in args if not a.startswith("--")]
    if not files:
        print(__doc__)
        return 2
    total = 0
    for f in files:
        total += process(Path(f), fix)
    print(f"{'已修复' if fix else '发现'} {total} 处")
    return 0 if (not fix or total >= 0) else 1


if __name__ == "__main__":
    sys.exit(main())
