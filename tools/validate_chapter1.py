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
  7. `item replace ... container.N with <item>{...} <count>` 的 count 是否 ≤ 该物品
     的 stack_size（弹药 30_06=36 / 9mm=60 / 12g=36 / 762x39=60 …）。
     超了不是「少给几发」，而是整条命令报错、整个函数加载失败（bugs.md B-014）。
  8. 所有 NBT 里的 `Count:` 是否 ≤ 64。
  9. 数据包内所有 .json 是否可严格解析；function tag 指向的函数是否存在；
     loot_table 里的 AmmoId / AttachmentId 是否在枪包 index 里。
 10. KubeJS 脚本 lint：① 本版 Rhino 下「箭头函数体内 const/let」会抛
     `redeclaration of var xxx`（bugs.md B-013）；② ForgeEvents 只能在
     startup_scripts 用。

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


def _read_tag_json(p: Path):
    """枪包 tag 文件带 // 注释，先剥掉再解析。"""
    txt = re.sub(r"^\s*//.*$", "", p.read_text(encoding="utf-8", errors="ignore"), flags=re.MULTILINE)
    return json.loads(txt)


def load_attachment_allowed() -> dict[str, set[str]]:
    """枪 id → 它真正能装的配件 id 集合（allow_attachments/<枪>.json + 递归展开 #tacz:tag）。

    不校验这个的后果：给手枪插一个它标签里没有的消音器，游戏里不会报错，
    只是配件静默装不上（B-016）。
    """
    base = GUNPACK / "data" / "tacz" / "tacz_tags" / "attachments"
    allow_dir = base / "allow_attachments"
    out: dict[str, set[str]] = {}
    if not allow_dir.exists():
        return out

    def expand(name: str, seen: set[str]) -> set[str]:
        if name in seen:
            return set()
        seen.add(name)
        p = base / (name + ".json")
        got: set[str] = set()
        if not p.exists():
            return got
        try:
            values = _read_tag_json(p)
        except json.JSONDecodeError:
            return got
        for v in values:
            if v.startswith("#tacz:"):
                got |= expand(v[len("#tacz:"):], seen)
            elif v.startswith("tacz:"):
                got.add(v)
        return got

    for p in allow_dir.glob("*.json"):
        try:
            values = _read_tag_json(p)
        except json.JSONDecodeError:
            continue
        allowed: set[str] = set()
        for v in values:
            if v.startswith("#tacz:"):
                allowed |= expand(v[len("#tacz:"):], set())
            elif v.startswith("tacz:"):
                allowed.add(v)
        out["tacz:" + p.stem] = allowed
    return out


def check_gun_attachments(
    path: Path, lineno: int, line: str, allowed: dict[str, set[str]]
) -> None:
    if not allowed or "GunId:" not in line:
        return
    # 一行里可能有多个枪（展示柜 Items 列表），按 GunId 出现的位置切段逐把检查
    marks = [m for m in re.finditer(r'GunId:"([^"]+)"', line)]
    for i, g in enumerate(marks):
        gun = g.group(1)
        if gun not in allowed:
            continue
        end = marks[i + 1].start() if i + 1 < len(marks) else len(line)
        seg = line[g.start():end]
        for att in re.finditer(r'Attachment[A-Z_]+:\{[^}]*AttachmentId:"([^"]+)"', seg):
            aid = att.group(1)
            if aid not in allowed[gun]:
                err(
                    f"{path.name}:{lineno} {gun} 装不了 {aid}"
                    f"（不在 allow_attachments 的标签里，游戏里会静默装不上）"
                )


def load_ammo_stack_sizes() -> dict[str, int]:
    """弹药 index json 里 stack_size 就是单格上限（文件带 // 注释，先剥注释）。"""
    sizes: dict[str, int] = {}
    d = GUNPACK / "data" / "tacz" / "index" / "ammo"
    if not d.exists():
        return sizes
    for p in d.glob("*.json"):
        raw = p.read_text(encoding="utf-8", errors="ignore")
        raw = re.sub(r"^\s*//.*$", "", raw, flags=re.MULTILINE)
        try:
            data = json.loads(raw)
        except json.JSONDecodeError:
            continue
        ss = data.get("stack_size")
        if isinstance(ss, int):
            sizes["tacz:" + p.stem] = ss
    return sizes


ID_RE = re.compile(r'"(tacz:[a-z0-9_]+)"')


def check_item_replace_counts(
    path: Path, lineno: int, line: str, ammo_sizes: dict[str, int]
) -> None:
    """item replace ... with <item>{...} <count>：count 必须 ≤ stack_size。"""
    if not line.startswith("item replace "):
        return
    m = re.match(r"item replace block \S+ \S+ \S+ container\.(\d+) with (.+)$", line)
    if not m:
        return
    rest = m.group(2).strip()
    parts = rest.rsplit(" ", 1)
    if len(parts) != 2 or not parts[1].isdigit():
        return
    stack_nbt, count = parts[0], int(parts[1])
    item_id = stack_nbt.split("{", 1)[0]
    limit = 64
    if item_id == "tacz:ammo":
        am = re.search(r'AmmoId:"([^"]+)"', stack_nbt)
        if am:
            limit = ammo_sizes.get(am.group(1), 64)
    if count > limit:
        err(
            f"{path.name}:{lineno} container.{m.group(1)} 放了 {item_id} ×{count}，"
            f"超过单格上限 {limit}（整条命令会报错，整个函数加载失败）"
        )


COUNT_RE = re.compile(r"Count:(\d+)b?")


def check_nbt_counts(path: Path, lineno: int, line: str) -> None:
    for c in COUNT_RE.finditer(line):
        if int(c.group(1)) > 64:
            err(f"{path.name}:{lineno} NBT Count:{c.group(1)} 超过 64")


def check_json_files(gun_ids: set[str], ammo_ids: set[str], att_ids: set[str]) -> None:
    for p in DP.rglob("*.json"):
        rel = p.relative_to(DP).as_posix()
        try:
            data = json.loads(p.read_text(encoding="utf-8"))
        except json.JSONDecodeError as e:
            err(f"{rel} JSON 解析失败（{e}）")
            continue
        # function tag 指向的函数必须存在
        if "/tags/functions/" in rel:
            head, _, _tail = rel.partition("/tags/functions/")
            if head.startswith("data/"):
                func_dir = DP / "data" / head[len("data/"):] / "functions"
                for name in data.get("values", []):
                    if name.startswith("#") or ":" not in name:
                        continue
                    ns, fn = name.split(":", 1)
                    fp = DP / "data" / ns / "functions" / (fn + ".mcfunction")
                    if not fp.exists():
                        err(f"{rel} 指向的函数 {name} 不存在")
        # loot table 里的 GunId / AmmoId / AttachmentId 必须真实存在（B-010 / B-015 都是这里漏的）
        text = p.read_text(encoding="utf-8")
        for gun in re.finditer(r'GunId[\\"]*\s*:\s*[\\"]*(tacz:[a-z0-9_]+)', text):
            if gun_ids and gun.group(1) not in gun_ids:
                err(f"{rel} 里的 GunId {gun.group(1)} 不在枪包 index 里")
        for amm in re.finditer(r'AmmoId[\\"]*:\s*[\\"]*(tacz:[a-z0-9_]+)', text):
            if ammo_ids and amm.group(1) not in ammo_ids:
                err(f"{rel} 里的 AmmoId {amm.group(1)} 不在枪包弹药 index 里")
        for att in re.finditer(r'AttachmentId[\\"]*:\s*[\\"]*(tacz:[a-z0-9_]+)', text):
            if att_ids and att.group(1) not in att_ids:
                err(f"{rel} 里的 AttachmentId {att.group(1)} 不在枪包配件 index 里")


def check_kill_filters(path: Path, lineno: int, line: str) -> None:
    """B-018：ItemEntity 自带 Health 字段，`if data entity @s Health` 会连掉落物一起 kill。

    安全屋的每 tick 清理命令一度把玩家丢在地上的东西、以及工作台造出来的成品
    （doCraft 是掉在脚下的）全部秒清，症状就是「工作台点制造没反应」。
    """
    if "kill @s" not in line:
        return
    if "if data entity @s Health" in line and "unless data entity @s Item" not in line:
        err(
            f"{path.name}:{lineno} kill 的筛选条件用了 Health 但没排除 Item："
            "掉落物（ItemEntity）也有 Health，会被一起清掉（B-018）"
        )


def check_kubejs() -> None:
    """B-013：箭头函数体内 const/let 会让本版 Rhino 抛 redeclaration 错误。"""
    kdir = ROOT / "kubejs"
    if not kdir.exists():
        return
    for p in kdir.rglob("*.js"):
        rel = p.relative_to(ROOT).as_posix()
        raw = p.read_text(encoding="utf-8", errors="ignore")
        # 去掉行注释再扫，避免注释里的示例代码被误判
        text = "\n".join(re.sub(r"//.*$", "", ln) for ln in raw.split("\n"))
        for m in re.finditer(r"=>\s*\{", text):
            i = m.end() - 1
            depth = 0
            while i < len(text):
                if text[i] == "{":
                    depth += 1
                elif text[i] == "}":
                    depth -= 1
                    if depth == 0:
                        break
                i += 1
            body = text[m.end():i]
            decl = re.search(r"(?m)^\s*(const|let)\s+", body)
            if decl:
                line = text.count("\n", 0, m.start()) + 1
                err(f"{rel}:{line} 箭头函数体内用了 {decl.group(1)}（Rhino 会抛 redeclaration，改用 function + var）")
        if "ForgeEvents" in text:
            scope = p.relative_to(kdir).parts[0]
            if scope != "startup_scripts":
                err(f"{rel} 用了 ForgeEvents，但它在 {scope}/（KubeJS 只在 startup_scripts 绑定 ForgeEvents）")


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
    ammo_sizes = load_ammo_stack_sizes()
    att_allowed = load_attachment_allowed()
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

            check_item_replace_counts(path, lineno, line, ammo_sizes)
            check_nbt_counts(path, lineno, line)
            check_gun_attachments(path, lineno, line, att_allowed)
            check_kill_filters(path, lineno, line)

    check_json_files(gun_ids, ammo_ids, att_ids)
    check_kubejs()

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
