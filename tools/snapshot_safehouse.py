#!/usr/bin/env python3
"""snapshot_safehouse.py —— 把存档里「安全屋」那一块的真实方块反解析成 mcfunction。

用途：玩家在游戏里手动改了安全屋（换墙、加家具、挪柜子……）之后，
用这个脚本从存档里读出当前形态，重新生成 `safehouse_kit.mcfunction`，
保证「生成脚本」和「你现在看到的安全屋」永远一致。

原理：直接读 region/*.mca（Anvil 格式），解区块的 sections -> block_states
（palette + packed long data），再按坐标范围收集方块与 block entity。

用法：
    tools\py.cmd tools\snapshot_safehouse.py                  # 打印统计 + 生成文件
    tools\py.cmd tools\snapshot_safehouse.py --dry-run        # 只打印统计
    tools\py.cmd tools\snapshot_safehouse.py --box -8,0,-8,8,8,7

输出：module/gosh_safehouse/data/gosh/functions/chapter1/safehouse_kit.mcfunction
"""

from __future__ import annotations

import datetime
import re
import struct
import sys
import zlib
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SAVE = Path(r"E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29\saves\新的世界")
OUT = ROOT / "module/gosh_safehouse/data/gosh/functions/chapter1/safehouse_kit.mcfunction"
BOX = (-8, 0, -8, 8, 8, 7)  # x0,y0,z0,x1,y1,z1 —— 比屋子大一圈


# ---------------------------------------------------------------- NBT
class NBTError(Exception):
    pass


class Num:
    """带 tag 类型的数字，保证生成的 SNBT 类型正确（1b / 1s / 1 / 1L / 1.0f / 1.0d）。"""

    __slots__ = ("v", "tag")

    def __init__(self, v, tag):
        self.v, self.tag = v, tag

    def __repr__(self):
        return f"Num({self.v},{self.tag})"


_TAG_END, _TAG_BYTE, _TAG_SHORT, _TAG_INT, _TAG_LONG = 0, 1, 2, 3, 4
_TAG_FLOAT, _TAG_DOUBLE, _TAG_BYTE_ARRAY, _TAG_STRING = 5, 6, 7, 8
_TAG_LIST, _TAG_COMPOUND, _TAG_INT_ARRAY, _TAG_LONG_ARRAY = 9, 10, 11, 12

_FMT = {_TAG_BYTE: ">b", _TAG_SHORT: ">h", _TAG_INT: ">i", _TAG_LONG: ">q",
        _TAG_FLOAT: ">f", _TAG_DOUBLE: ">d"}
_SIZE = {_TAG_BYTE: 1, _TAG_SHORT: 2, _TAG_INT: 4, _TAG_LONG: 8, _TAG_FLOAT: 4, _TAG_DOUBLE: 8}


def _read_nbt(buf: bytes, i: int = 0):
    tag = buf[i]
    i += 1
    name_len = struct.unpack_from(">H", buf, i)[0]
    i += 2
    name = buf[i : i + name_len].decode("utf-8", "replace")
    i += name_len
    val, i = _read_payload(buf, i, tag)
    return name, val, i


def _read_payload(buf: bytes, i: int, tag: int):
    if tag in _FMT:
        v = struct.unpack_from(_FMT[tag], buf, i)[0]
        return Num(v, tag), i + _SIZE[tag]
    if tag == _TAG_BYTE_ARRAY:
        n = struct.unpack_from(">i", buf, i)[0]
        i += 4
        return [Num(b, _TAG_BYTE) for b in struct.unpack_from(">%db" % n, buf, i)], i + n
    if tag == _TAG_STRING:
        n = struct.unpack_from(">H", buf, i)[0]
        i += 2
        return buf[i : i + n].decode("utf-8", "replace"), i + n
    if tag == _TAG_LIST:
        et = buf[i]
        n = struct.unpack_from(">i", buf, i + 1)[0]
        i += 5
        out = []
        for _ in range(n):
            v, i = _read_payload(buf, i, et)
            out.append(v)
        return out, i
    if tag == _TAG_COMPOUND:
        out = {}
        while True:
            t = buf[i]
            i += 1
            if t == _TAG_END:
                return out, i
            nl = struct.unpack_from(">H", buf, i)[0]
            i += 2
            k = buf[i : i + nl].decode("utf-8", "replace")
            i += nl
            v, i = _read_payload(buf, i, t)
            out[k] = v
    if tag == _TAG_INT_ARRAY:
        n = struct.unpack_from(">i", buf, i)[0]
        i += 4
        return [Num(x, _TAG_INT) for x in struct.unpack_from(">%di" % n, buf, i)], i + 4 * n
    if tag == _TAG_LONG_ARRAY:
        n = struct.unpack_from(">i", buf, i)[0]
        i += 4
        return [Num(x, _TAG_LONG) for x in struct.unpack_from(">%dq" % n, buf, i)], i + 8 * n
    raise NBTError("未知 tag %d" % tag)


# ---------------------------------------------------------------- region
def region_chunks(rx: int, rz: int):
    """yield (chunk_x, chunk_z, chunk_nbt_dict)"""
    path = SAVE / "region" / f"r.{rx}.{rz}.mca"
    if not path.exists():
        return
    raw = path.read_bytes()
    if len(raw) < 8192:
        return
    for idx in range(1024):
        head = struct.unpack_from(">I", raw, idx * 4)[0]
        offset = head >> 8
        sectors = head & 0xFF
        if offset == 0 or sectors == 0:
            continue
        start = offset * 4096
        if start + 5 > len(raw):
            continue
        length = struct.unpack_from(">I", raw, start)[0]
        if length == 0 or start + 4 + length > len(raw):
            continue
        comp = raw[start + 4]
        payload = raw[start + 5 : start + 4 + length]
        try:
            if comp == 2:
                data = zlib.decompress(payload)
            elif comp == 1:
                data = zlib.decompress(payload, 16 + zlib.MAX_WBITS)
            elif comp == 3:
                data = payload
            else:
                continue
        except zlib.error:
            continue
        try:
            _, nbt, _ = _read_nbt(data, 0)
        except (NBTError, struct.error, IndexError):
            continue
        if not isinstance(nbt, dict):
            continue
        if nbt.get("Status") is not None and nbt["Status"] != "minecraft:full":
            continue
        yield (rx * 32 + idx % 32, rz * 32 + idx // 32, nbt)


def iter_chunks(box):
    """遍历覆盖 box 的所有 region 文件里的区块。"""
    x0, _, z0, x1, _, z1 = box
    for rx in range(x0 // 32, x1 // 32 + 1):
        for rz in range(z0 // 32, z1 // 32 + 1):
            yield from region_chunks(rx, rz)


def bits_for(n: int) -> int:
    return max(4, (n - 1).bit_length())


def unpack_indices(longs, bits: int, count: int) -> list[int]:
    per = 64 // bits
    mask = (1 << bits) - 1
    vals = [int(x.v) if isinstance(x, Num) else int(x) for x in longs]
    out = []
    for i in range(count):
        word = vals[i // per]
        shift = (i % per) * bits
        out.append((word >> shift) & mask)
    return out


def snap(box) -> tuple[dict, dict]:
    x0, y0, z0, x1, y1, z1 = box
    blocks: dict[tuple[int, int, int], tuple[str, dict]] = {}
    bes: dict[tuple[int, int, int], dict] = {}

    for (cx, cz, nbt) in iter_chunks(box):
        base_x, base_z = cx * 16, cz * 16
        if base_x > x1 or base_x + 15 < x0 or base_z > z1 or base_z + 15 < z0:
            continue
        for sec in nbt.get("sections", []):
            sy = sec.get("Y")
            sy = sy.v if isinstance(sy, Num) else (sy or 0)
            if sy * 16 + 15 < y0 or sy * 16 > y1:
                continue
            bs = sec.get("block_states")
            if not bs:
                continue
            palette = bs.get("palette", [])
            data = bs.get("data")
            if not palette:
                continue
            bits = bits_for(len(palette))
            idxs = unpack_indices(data, bits, 4096) if data else [0] * 4096
            for ly in range(16):
                y = sy * 16 + ly
                if y < y0 or y > y1:
                    continue
                for lz in range(16):
                    z = base_z + lz
                    if z < z0 or z > z1:
                        continue
                    row = (ly * 16 + lz) * 16
                    for lx in range(16):
                        x = base_x + lx
                        if x < x0 or x > x1:
                            continue
                        e = palette[idxs[row + lx]]
                        name = e.get("Name", "minecraft:air")
                        if name == "minecraft:air":
                            continue
                        blocks[(x, y, z)] = (name, dict(e.get("Properties", {})))
        for be in nbt.get("block_entities", []):
            bx = be.get("x")
            by = be.get("y")
            bz = be.get("z")
            if not all(isinstance(v, Num) for v in (bx, by, bz)):
                continue
            pos = (int(bx.v), int(by.v), int(bz.v))
            if not (x0 <= pos[0] <= x1 and y0 <= pos[1] <= y1 and z0 <= pos[2] <= z1):
                continue
            clean = {k: v for k, v in be.items() if k not in ("x", "y", "z", "id", "keepPacked")}
            if clean:
                bes[pos] = clean
    return blocks, bes


# ---------------------------------------------------------------- SNBT
_BARE = re.compile(r"^[A-Za-z0-9_.+-]+$")  # 注意：不能含 `:`，SNBT 里带冒号的名字必须加引号
_SUFFIX = {_TAG_BYTE: "b", _TAG_SHORT: "s", _TAG_INT: "", _TAG_LONG: "L",
           _TAG_FLOAT: "f", _TAG_DOUBLE: "d"}


def snbt(v) -> str:
    if isinstance(v, Num):
        if v.tag == _TAG_FLOAT:
            return repr(float(v.v)) + "f"
        if v.tag == _TAG_DOUBLE:
            return repr(float(v.v)) + "d"
        return f"{int(v.v)}{_SUFFIX[v.tag]}"
    if isinstance(v, str):
        if _BARE.match(v):
            return v
        return "'" + v.replace("\\", "\\\\").replace("'", "\\'") + "'"
    if isinstance(v, list):
        return "[" + ",".join(snbt(x) for x in v) + "]"
    if isinstance(v, dict):
        parts = []
        for k, x in v.items():
            key = k if _BARE.match(k) else "'" + k.replace("'", "\\'") + "'"
            parts.append(f"{key}:{snbt(x)}")
        return "{" + ",".join(parts) + "}"
    raise TypeError(type(v))


def block_id(entry: tuple[str, dict]) -> str:
    name, props = entry
    if not props:
        return name
    inner = ",".join(f"{k}={v}" for k, v in sorted(props.items()))
    return f"{name}[{inner}]"


# ---------------------------------------------------------------- mcfunction
def emit(blocks, bes, box) -> list[str]:
    x0, y0, z0, x1, y1, z1 = box
    spans = set()
    for y in range(y0, y1 + 1):
        for z in range(z0, z1 + 1):
            x = x0
            while x <= x1:
                e = blocks.get((x, y, z))
                if e is None:
                    x += 1
                    continue
                bid = block_id(e)
                ex = x
                while ex + 1 <= x1:
                    ne = blocks.get((ex + 1, y, z))
                    if ne is None or block_id(ne) != bid:
                        break
                    ex += 1
                spans.add((x, ex, y, z, bid))
                x = ex + 1

    merged = []
    used = set()
    for span in sorted(spans, key=lambda s: (s[2], s[3], s[0], -s[1])):
        if span in used:
            continue
        sx, ex, y, z, bid = span
        ez = z
        while (sx, ex, y, ez + 1, bid) in spans and (sx, ex, y, ez + 1, bid) not in used:
            ez += 1
            used.add((sx, ex, y, ez, bid))
        used.add(span)
        merged.append((sx, ex, y, z, ez, bid))

    lines = []
    for sx, ex, y, z, ez, bid in merged:
        if sx == ex and z == ez:
            lines.append(f"setblock {sx} {y} {z} {bid}")
        else:
            lines.append(f"fill {sx} {y} {z} {ex} {y} {ez} {bid}")

    for (bx, by, bz), nbt in sorted(bes.items()):
        if (bx, by, bz) not in blocks:
            continue
        lines.append(f"data merge block {bx} {by} {bz} {snbt(nbt)}")
    return lines


HEADER = """# ============================================================
# gosh:chapter1/safehouse_kit —— 安全屋（自动生成，方块部分请勿手改）
#
# 由 `tools/snapshot_safehouse.py` 从存档里「你现在看到的安全屋」快照生成：
#   存档：{save}
#   范围：x {x0}..{x1}, y {y0}..{y1}, z {z0}..{z1}
#   生成：{when}
#   统计：{count} 个非空气方块 / {be_count} 个方块实体 / {cmd_count} 条命令
#
# 调用：/function gosh:debug/build_safehouse  （会先清空再重建，请站远点）
# 手改安全屋之后重新生成：
#   tools\py.cmd tools\snapshot_safehouse.py
# ============================================================

# --- 1. 清场（比快照范围大一圈，避免残留）---
fill {cx0} {cy0} {cz0} {cx1} {cy1} {cz1} minecraft:air

"""


def main() -> int:
    box = BOX
    args = sys.argv[1:]
    dry = "--dry-run" in args
    if "--save" in args:
        global SAVE
        SAVE = Path(args[args.index("--save") + 1]).resolve()
    if "--box" in args:
        raw = args[args.index("--box") + 1]
        box = tuple(int(p) for p in raw.split(","))
    if len(box) != 6:
        print("--box 需要 6 个整数：x0,y0,z0,x1,y1,z1")
        return 2
    if not SAVE.exists():
        print(f"找不到存档：{SAVE}")
        return 2

    blocks, bes = snap(box)
    cmds = emit(blocks, bes, box)
    print(f"快照方块：{len(blocks)}，方块实体：{len(bes)}，命令：{len(cmds)}")
    for name, n in Counter(v[0] for v in blocks.values()).most_common(12):
        print(f"  {n:4d}  {name}")
    if dry:
        for c in cmds[:25]:
            print("   ", c)
        return 0

    x0, y0, z0, x1, y1, z1 = box
    header = HEADER.format(
        save=SAVE,
        x0=x0, y0=y0, z0=z0, x1=x1, y1=y1, z1=z1,
        when=datetime.datetime.now().strftime("%Y-%m-%d %H:%M"),
        count=len(blocks), be_count=len(bes), cmd_count=len(cmds),
        cx0=x0 - 2, cy0=max(0, y0 - 1), cz0=z0 - 2, cx1=x1 + 2, cy1=y1 + 2, cz1=z1 + 2,
    )
    OUT.write_text(header + "\n".join(cmds) + "\n", encoding="utf-8")
    print(f"已写入 {OUT}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
