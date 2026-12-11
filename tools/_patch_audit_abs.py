# -*- coding: utf-8 -*-
"""给 phase1_audit 加「硬编码绝对坐标」规则：模块必须锚点相对，除 goto_10..50 场景跳点外。"""
from pathlib import Path

p = Path("tools/phase1_audit.py")
t = p.read_text(encoding="utf-8")
nl = "\r\n" if "\r\n" in t else "\n"

anchor = "    for m in WITH_RE.finditer(text):"
assert anchor in t

rule = f'''    # 模块化要求：场景/逻辑函数必须是锚点相对（~），不允许写死绝对坐标
    if not ALLOW_ABSOLUTE.match(rel):
        for i, line in enumerate(text.splitlines(), 1):
            if line.lstrip().startswith("#"):
                continue
            if ABS_COORD_RE.search(line):
                fail(f"{{rel}}:{{i}} 硬编码绝对坐标（模块化要求用 ~ 相对锚点）：{{line.strip()[:70]}}")
                problems += 1
'''

defs = (
    nl
    + 'ABS_COORD_RE = re.compile(r"\\b(?:setblock|fill|tp|positioned)\\s+-?\\d")' + nl
    + 'ALLOW_ABSOLUTE = re.compile(r"^debug/goto_(?:10|20|30|40|50)\\.mcfunction$")' + nl
)
anchor2 = 'WITH_RE = re.compile(r"item replace (?:block|entity)\\s+\\S+\\s+container\\.\\d+\\s+with\\s+(tacz:[a-z0-9_]+)\\s+(\\d+)")'
assert anchor2 in t

t = t.replace(anchor, rule + anchor, 1)
t = t.replace(anchor2, anchor2 + defs, 1)
p.write_text(t, encoding="utf-8")
print("patched")
