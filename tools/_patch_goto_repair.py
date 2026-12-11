# -*- coding: utf-8 -*-
from pathlib import Path

R = Path("datapacks/gosh_chapter1/data/gosh/functions")
A = "@e[type=minecraft:marker,tag=gosh.anchor,limit=1]"
edits = {
    "debug/goto_0.mcfunction": [
        ("tp @a 0.5 1 0.5 0 0", f"execute at {A} run tp @a ~0.5 ~1 ~0.5 0 0"),
    ],
    "debug/repair_table.mcfunction": [
        (
            'setblock -3 1 3 tacz:gun_smith_table[facing=north,part=foot]{BlockId:"tacz:gun_smith_table"} replace',
            f'execute at {A} run setblock ~-3 ~1 ~3 tacz:gun_smith_table[facing=north,part=foot]{{BlockId:"tacz:gun_smith_table"}} replace',
        ),
        (
            'setblock -3 1 4 tacz:gun_smith_table[facing=north,part=head]{BlockId:"tacz:gun_smith_table"} replace',
            f'execute at {A} run setblock ~-3 ~1 ~4 tacz:gun_smith_table[facing=north,part=head]{{BlockId:"tacz:gun_smith_table"}} replace',
        ),
    ],
}
for rel, pairs in edits.items():
    p = R / rel
    t = p.read_text(encoding="utf-8")
    for old, new in pairs:
        if old in t:
            t = t.replace(old, new, 1)
            print("ok", rel)
        else:
            print("MISS", rel, old[:50])
    p.write_text(t, encoding="utf-8", newline="")
