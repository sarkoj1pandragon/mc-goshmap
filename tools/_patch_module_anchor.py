# -*- coding: utf-8 -*-
"""把安全屋相关函数改成「锚点相对」：tick 安全区、警报灯/增援、检查点重置、debug 入口。"""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "datapacks/gosh_chapter1/data/gosh/functions"
ANCHOR = '@e[type=minecraft:marker,tag=gosh.anchor,limit=1]'

repl = {
    "tick.mcfunction": [
        (
            "@a[x=-6,y=0,z=-6,dx=13,dy=7,dz=13] run effect give @s minecraft:resistance",
            "@a[x=~-6,y=~0,z=~-6,dx=13,dy=7,dz=13] run effect give @s minecraft:resistance",
        ),
        (
            "@a[x=-6,y=0,z=-6,dx=13,dy=7,dz=13] run effect give @s minecraft:regeneration",
            "@a[x=~-6,y=~0,z=~-6,dx=13,dy=7,dz=13] run effect give @s minecraft:regeneration",
        ),
        (
            "@e[x=-6,y=0,z=-6,dx=13,dy=7,dz=13] if data entity",
            "@e[x=~-6,y=~0,z=~-6,dx=13,dy=7,dz=13] if data entity",
        ),
    ],
    "chapter1/_alarm_start.mcfunction": [
        (
            "playsound minecraft:event.raid.horn master @a 0 1 1 1",
            "execute at " + ANCHOR + " run playsound minecraft:event.raid.horn master @a ~ ~ ~ 1",
        ),
        (
            "setblock -3 5 -2 minecraft:redstone_lamp[lit=true]",
            "execute at " + ANCHOR + " run setblock ~-3 ~5 ~-2 minecraft:redstone_lamp[lit=true]",
        ),
        (
            "setblock 0 5 -2 minecraft:redstone_lamp[lit=true]",
            "execute at " + ANCHOR + " run setblock ~ ~5 ~-2 minecraft:redstone_lamp[lit=true]",
        ),
        (
            "setblock 3 5 -2 minecraft:redstone_lamp[lit=true]",
            "execute at " + ANCHOR + " run setblock ~3 ~5 ~-2 minecraft:redstone_lamp[lit=true]",
        ),
        (
            "execute positioned -2 1 -8 run function",
            "execute at " + ANCHOR + " positioned ~-2 ~1 ~-8 run function",
        ),
        (
            "execute positioned 0 1 -8 run function",
            "execute at " + ANCHOR + " positioned ~ ~1 ~-8 run function",
        ),
        (
            "execute positioned 2 1 -8 run function",
            "execute at " + ANCHOR + " positioned ~2 ~1 ~-8 run function",
        ),
    ],
    "chapter1/alarm_reset.mcfunction": [
        (
            "setblock -3 5 -2 minecraft:sea_lantern",
            "execute at " + ANCHOR + " run setblock ~-3 ~5 ~-2 minecraft:sea_lantern",
        ),
        (
            "setblock 0 5 -2 minecraft:sea_lantern",
            "execute at " + ANCHOR + " run setblock ~ ~5 ~-2 minecraft:sea_lantern",
        ),
        (
            "setblock 3 5 -2 minecraft:sea_lantern",
            "execute at " + ANCHOR + " run setblock ~3 ~5 ~-2 minecraft:sea_lantern",
        ),
    ],
    "chapter1/spawn_stage0.mcfunction": [
        (
            "execute positioned -2 1 -8 run function",
            "execute at " + ANCHOR + " positioned ~-2 ~1 ~-8 run function",
        ),
        (
            "execute positioned 2 1 -8 run function",
            "execute at " + ANCHOR + " positioned ~2 ~1 ~-8 run function",
        ),
        (
            "execute positioned 0 1 -8 run function",
            "execute at " + ANCHOR + " positioned ~ ~1 ~-8 run function",
        ),
    ],
    "system/_reset_body.mcfunction": [
        (
            "tp @a 0.5 1.0 0.5",
            "execute at " + ANCHOR + " run tp @a ~0.5 ~1.0 ~0.5",
        ),
    ],
    "init.mcfunction": [
        ("# 出生点定在安全屋门口（x=0,z=4，朝 +z 看着屋门）\nsetworldspawn 0 1 4\n", ""),
        ('data merge storage gosh:meta {init:1b,version:3}', 'data merge storage gosh:meta {init:1b,version:4}'),
    ],
    "load.mcfunction": [
        ("version:3", "version:4"),
    ],
}

for rel, pairs in repl.items():
    p = ROOT / rel
    text = p.read_text(encoding="utf-8")
    for old, new in pairs:
        # 兼容 CRLF：统一用 \n 比对再按原换行写回
        if old not in text:
            alt_old = old.replace("\n", "\r\n")
            alt_new = new.replace("\n", "\r\n")
            if alt_old in text:
                text = text.replace(alt_old, alt_new, 1)
                print(f"[ok/CRLF] {rel}: {old.splitlines()[0][:60]}")
                continue
            print(f"[MISS] {rel}: {old.splitlines()[0][:60]}")
            continue
        text = text.replace(old, new, 1)
        print(f"[ok] {rel}: {old.splitlines()[0][:60]}")
    p.write_text(text, encoding="utf-8", newline="")

# tick 的三行需要加 `execute at anchor as` 前缀
p = ROOT / "tick.mcfunction"
text = p.read_text(encoding="utf-8")
text = text.replace("execute as @a[x=~", "execute at " + ANCHOR + " as @a[x=~", 1)
text = text.replace("\nexecute as @a[x=~", "\nexecute at " + ANCHOR + " as @a[x=~", 1)
text = text.replace("execute as @e[x=~", "execute at " + ANCHOR + " as @e[x=~", 1)
text = text.replace("\nexecute as @e[x=~", "\nexecute at " + ANCHOR + " as @e[x=~", 1)
p.write_text(text, encoding="utf-8", newline="")
print("tick prefix done")
