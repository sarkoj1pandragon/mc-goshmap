#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""文档引用检查：docs/*.md 里出现的 gosh:xxx / gosh_enemy_xxx:xxx 函数名，
必须在 module/*/data/(命名空间)/functions/ 下有同名 .mcfunction 文件。

用法：python tools/docref_check.py  （退出码 0 = 全绿）
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DOCS = ROOT / "docs"
MODULE = ROOT / "module"

RE = re.compile(r"function\s+(gosh(?:_enemy_[a-z]+)?):([a-z0-9_/]+)")
# 文档里合法的非「当前函数」引用：占位符、未实现（Phase 3 清单）、音效/结构/物品/成就 id
SKIP_PARTS = ("xxx", "*", "goto_", "escape", "keycard_", "scene/")


def collect_functions() -> set[str]:
    names: set[str] = set()
    for mcfunction in MODULE.glob("*/data/*/functions/**/*.mcfunction"):
        parts = mcfunction.relative_to(ROOT).parts  # module/<pack>/data/<ns>/functions/...
        ns = parts[3]
        rel = Path(*parts[5:]).with_suffix("").as_posix()
        names.add(ns + ":" + rel)
    return names


def main() -> int:
    known = collect_functions()
    missing: dict[str, list[str]] = {}
    checked = 0
    for doc in sorted(DOCS.rglob("*.md")):
        text = doc.read_text(encoding="utf-8")
        for m in RE.finditer(text):
            ns, path = m.group(1), m.group(2).rstrip("/")
            full = f"{ns}:{path}"
            if any(part in full for part in SKIP_PARTS) or path.endswith("_") or path.endswith("*"):
                continue
            checked += 1
            if full not in known:
                missing.setdefault(str(doc.relative_to(ROOT)), []).append(full)
    if missing:
        for doc, refs in missing.items():
            for ref in sorted(set(refs)):
                print(f"[FAIL] {doc} 引用了不存在的函数 {ref}")
        return 1
    print(f"[OK] 文档函数引用检查通过（{checked} 个引用，{len(known)} 个函数）")
    return 0


if __name__ == "__main__":
    sys.exit(main())
