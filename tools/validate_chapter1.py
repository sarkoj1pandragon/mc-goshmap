#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""静态校验 gosh_chapter1 数据包里的 mcfunction。

不能开游戏，所以只做「能确定性抓到」的检查：
  1. 每一行命令的 SNBT/JSON 括号是否配对（{}, [], "" 与 ''）。
  2. tellraw / sign 里的 JSON 是否可解析。
  3. 所有 tacz: 前缀的 item / block id 是否真的存在于 TaCZ jar。
  4. 所有 `function gosh:xxx` 引用的函数文件是否存在。
  5. 所有 `tacz:modern_kinetic_gun` 引用的 GunId 是否存在于枪包 index。
  6. 命令长度不超过 32500 字符（原版 32767 上限，留点余量）。

用法：
  python tools/validate_chapter1.py
退出码 0 = 全通过。
"""
from __future__ import annotations

import json
import re
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DP = ROOT / "datapacks" / "gosh_chapter1"
TACZ_JAR = Path(r"E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29\mods\tacz-forge-1.20.1-1.2.0-hotfix2.jar")
GUNPACK = Path(r"E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29\tacz\tacz_default_gun")
NPC_JAR = Path(r"E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29\mods\tacznpcs-2.1.0-1.20.1.jar")

errors: list[str] = []
warnings: list[str] = []


def err(msg: str) -> None:
    errors.append(msg)


def warn(msg: str) -> None:
    warnings.append(msg)


# ---------- 1. 括号 / 引号配对 ----------
def check_balance(path: Path, lineno: int, line: str) -> None:
    stack: list[str] = []
    i = 0
    n = len(line)
    pairs = {"}": "{", "]": "[", ")": "("}
    while i < n:
        c = line[i]
        if c == "\\" and i + 1 < n:
            i += 2
            continue
        if c in "\"'":
            quote = c
            i += 1
            while i < n:
                if line[i] == "\\" and i + 1 < n:
                    i += 2
                    continue
                if line[i] == quote:
                    break
                i += 1
            if i >= n:
                err(f"{path.name}:{lineno} 引号 {quote} 没有闭合：{line[:120]}")
                return
            i += 1
            continue
        if c in "{[(":
            stack.append(c)
        elif c in "}])":
            if not stack or stack[-1] != pairs[c]:
                err(f"{path.name}:{lineno} 括号不配对（遇到 {c}）：{line[:120]}")
                return
            stack.pop()
        i += 1
    if stack:
        err(f"{path.name}:{lineno} 括号没有闭合（还差 {len(stack)} 个）：{line[:120]}")


# ---------- 2. JSON 片段 ----------
def check_json_fragments(path: Path, lineno: int, line: str) -> None:
    if line.startswith("tellraw "):
        rest = line.split(" ", 2)
        if len(rest) < 3:
            err(f"{path.name}:{lineno} tellraw 参数不够：{line[:100]}")
            return
        try:
            json.loads(rest[2])
        except json.JSONDecodeError as e:
            err(f"{path.name}:{lineno} tellraw JSON 解析失败（{e}）：{rest[2][:120]}")
    if line.startswith("data merge block ") or line.startswith("data merge entity "):
        # 找到第一个 '{' 之后的整体 SNBT，这里只把 JSON 单引号里的双引号内容挑出来交给 json
        for m in re.finditer(r"'\s*(\{.*?\})\s*'", line):
            try:
                json.loads(m.group(1))
            except json.JSONDecodeError as e:
                err(f"{path.name}:{lineno} 内嵌 JSON 解析失败（{e}）：{m.group(1)[:120]}")


# ---------- 3/5. id 白名单 ----------
def load_tacz_ids() -> tuple[set[str], set[str]]:
    item_ids: set[str] = set()
    block_ids: set[str] = set()
    if TACZ_JAR.exists():
        with zipfile.ZipFile(TACZ_JAR) as z:
            for name in z.namelist():
                m = re.match(r"assets/tacz/blockstates/([a-z0-9_]+)\.json$", name)
                if m:
                    block_ids.add("tacz:" + m.group(1))
            # 物品模型 + 枪/配件/弹药都在 ModItems 里注册，这里用常见 id 兜底
            known_items = {
                "tacz:modern_kinetic_gun",
                "tacz:ammo",
                "tacz:attachment",
                "tacz:gun_display_case",
                "tacz:gun_pegboard",
                "tacz:glow_gun_pegboard",
                "tacz:ammo_storage",
                "tacz:ammo_storage_gold",
                "tacz:ammo_storage_diamond",
                "tacz:gun_smith_table",
                "tacz:target",
                "tacz:statue",
                "tacz:workbench_a",
                "tacz:workbench_b",
                "tacz:workbench_c",
            }
            item_ids |= known_items
    return item_ids, block_ids


def _ids_from(index_dir: Path) -> set[str]:
    """index/<type>/*.json 的文件名就是 id（文件里带 // 注释，不能严格 json 解析）。"""
    if not index_dir.exists():
        return set()
    return {"tacz:" + p.stem for p in index_dir.glob("*.json")}


def load_gun_ids() -> set[str]:
    return _ids_from(GUNPACK / "data" / "tacz" / "index" / "guns")


def load_ammo_ids() -> set[str]:
    return _ids_from(GUNPACK / "data" / "tacz" / "index" / "ammo")


def load_attachment_ids() -> set[str]:
    return _ids_from(GUNPACK / "data" / "tacz" / "index" / "attachments")


ID_RE = re.compile(r'"(tacz:[a-z0-9_]+)"')


def main() -> int:
    funcs = sorted(DP.glob("data/gosh/functions/**/*.mcfunction"))
    if not funcs:
        err("没有找到任何 mcfunction")
        return 1

    function_names = {
        "gosh:" + str(p.relative_to(DP / "data" / "gosh" / "functions")).replace("\\", "/")[:-len(".mcfunction")]
        for p in funcs
    }

    item_ids, block_ids = load_tacz_ids()
    gun_ids = load_gun_ids()
    ammo_ids = load_ammo_ids()
    att_ids = load_attachment_ids()
    if not gun_ids:
        warn("没读到枪包 index/guns，跳过 GunId 校验")

    for path in funcs:
        for lineno, raw in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            if len(line) > 32500:
                err(f"{path.name}:{lineno} 命令过长（{len(line)} 字符）")
            check_balance(path, lineno, line)
            check_json_fragments(path, lineno, line)

            m = re.match(r"^function\s+(\S+)$", line)
            if m and m.group(1) not in function_names:
                err(f"{path.name}:{lineno} function {m.group(1)} 不存在")

            for nsid in ID_RE.findall(line):
                if nsid in item_ids or nsid in block_ids:
                    continue
                if nsid in gun_ids or nsid in ammo_ids or nsid in att_ids:
                    continue
                if nsid.startswith("tacz:npc"):
                    continue
                err(f"{path.name}:{lineno} 未知 tacz id：{nsid}（{line[:100]}）")

            if line.startswith("give "):
                parts = line.split()
                if len(parts) < 3:
                    err(f"{path.name}:{lineno} give 参数不够")

            for gun in re.finditer(r'GunId:"([^"]+)"', line):
                gid = gun.group(1)
                if gun_ids and gid not in gun_ids:
                    err(f"{path.name}:{lineno} GunId {gid} 不在枪包 index 里")
            for ammo in re.finditer(r'AmmoId:"([^"]+)"', line):
                aid = ammo.group(1)
                if ammo_ids and aid not in ammo_ids:
                    err(f"{path.name}:{lineno} AmmoId {aid} 不在枪包弹药 index 里")
            for att in re.finditer(r'AttachmentId:"([^"]+)"', line):
                aid = att.group(1)
                if att_ids and aid not in att_ids:
                    err(f"{path.name}:{lineno} AttachmentId {aid} 不在枪包配件 index 里")

    print(f"检查 {len(funcs)} 个 mcfunction：")
    for p in funcs:
        print("  -", p.relative_to(DP).as_posix())
    if warnings:
        print("\n警告 %d 条：" % len(warnings))
        for w in warnings:
            print("  !", w)
    if errors:
        print("\n错误 %d 条：" % len(errors))
        for e in errors:
            print("  x", e)
        return 1
    print("\n全部通过。")
    return 0


if __name__ == "__main__":
    sys.exit(main())
