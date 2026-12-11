# -*- coding: utf-8 -*-
"""把 safehouse_kit（绝对坐标）改写成「相对锚点」版本，供模块化拼装。

约定：模块局部原点 = 旧世界坐标 (0,0,0)。
     放置时先在玩家脚下 summon 一个 marker（tag=gosh.anchor），
     之后所有 build 命令都在 `execute at @e[tag=gosh.anchor,limit=1]` 里执行，
     所以 `~` 就是「锚点 + 旧绝对坐标」。

用法：
  tools\py.cmd tools\make_module.py --check   # 只看还剩多少绝对坐标
  tools\py.cmd tools\make_module.py --fix     # 就地改写
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

KIT = Path(__file__).resolve().parents[1] / "module/gosh_safehouse/data/gosh/functions/chapter1/safehouse_kit.mcfunction"

# 形如 `setblock -3 5 -2 minecraft:...` / `fill -6 1 -6 6 5 -6 ...` / `data merge block 5 1 3 {...}`
NUM = r"(-?\d+)"
SETBLOCK = re.compile(rf"^setblock {NUM} {NUM} {NUM} ")
FILL = re.compile(rf"^fill {NUM} {NUM} {NUM} {NUM} {NUM} {NUM} ")
DATA = re.compile(rf"^data merge block {NUM} {NUM} {NUM} ")


def rel(n: str) -> str:
    return "~" if n == "0" else f"~{n}"


def convert_line(line: str) -> tuple[str, bool]:
    stripped = line.rstrip("\n")
    if not stripped or stripped.lstrip().startswith("#"):
        return line, False
    m = SETBLOCK.match(stripped)
    if m:
        a, b, c = m.groups()
        return line.replace(m.group(0), f"setblock {rel(a)} {rel(b)} {rel(c)} ", 1), True
    m = FILL.match(stripped)
    if m:
        g = m.groups()
        new = "".join(f"{rel(x)} " for x in g)
        return line.replace(m.group(0), f"fill {new}", 1), True
    m = DATA.match(stripped)
    if m:
        a, b, c = m.groups()
        return line.replace(m.group(0), f"data merge block {rel(a)} {rel(b)} {rel(c)} ", 1), True
    return line, False


def main() -> int:
    fix = "--fix" in sys.argv
    text = KIT.read_text(encoding="utf-8")
    out, changed = [], 0
    for line in text.splitlines(keepends=True):
        new, hit = convert_line(line)
        changed += int(hit)
        out.append(new)
    print(f"{KIT.name}: {changed} 条命令转为相对坐标")
    if fix and changed:
        KIT.write_text("".join(out), encoding="utf-8", newline="")
        print("已写入")
    return 0


if __name__ == "__main__":
    sys.exit(main())
