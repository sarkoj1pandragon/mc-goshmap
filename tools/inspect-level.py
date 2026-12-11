"""inspect-level.py — 读取 level.dat，打印世界生成器与存档关键字段。

用法：
    tools\py.cmd tools\inspect-level.py "E:\\Games\\.minecraft\\versions\\1.20.1-Forge_47.4.29\\saves\\新的世界\\level.dat"

为什么需要它：白盒阶段要确认「超平坦沙漠的顶层在哪个 Y」，才能决定 goto_XX 的传送高度；
另外确认 gamemode / allowCommands / 生成器类型是否符合预期。
"""
import gzip
import json
import struct
import sys


class Reader:
    def __init__(self, data: bytes):
        self.b = data
        self.i = 0

    def u1(self):
        v = self.b[self.i]
        self.i += 1
        return v

    def i1(self):
        v = struct.unpack_from(">b", self.b, self.i)[0]
        self.i += 1
        return v

    def i2(self):
        v = struct.unpack_from(">h", self.b, self.i)[0]
        self.i += 2
        return v

    def i4(self):
        v = struct.unpack_from(">i", self.b, self.i)[0]
        self.i += 4
        return v

    def i8(self):
        v = struct.unpack_from(">q", self.b, self.i)[0]
        self.i += 8
        return v

    def f4(self):
        v = struct.unpack_from(">f", self.b, self.i)[0]
        self.i += 4
        return v

    def f8(self):
        v = struct.unpack_from(">d", self.b, self.i)[0]
        self.i += 8
        return v

    def string(self):
        n = struct.unpack_from(">H", self.b, self.i)[0]
        self.i += 2
        v = self.b[self.i:self.i + n].decode("utf-8", "replace")
        self.i += n
        return v

    def payload(self, t):
        if t == 1:
            return self.i1()
        if t == 2:
            return self.i2()
        if t == 3:
            return self.i4()
        if t == 4:
            return self.i8()
        if t == 5:
            return self.f4()
        if t == 6:
            return self.f8()
        if t == 7:
            n = self.i4()
            v = list(self.b[self.i:self.i + n])
            self.i += n
            return v
        if t == 8:
            return self.string()
        if t == 9:
            et = self.u1()
            n = self.i4()
            return [self.payload(et) for _ in range(n)]
        if t == 10:
            out = {}
            while True:
                tt = self.u1()
                if tt == 0:
                    return out
                name = self.string()
                out[name] = self.payload(tt)
        if t == 11:
            n = self.i4()
            return [self.i4() for _ in range(n)]
        if t == 12:
            n = self.i4()
            return [self.i8() for _ in range(n)]
        raise ValueError(f"unknown tag type {t}")


def main(path: str):
    with gzip.open(path, "rb") as f:
        raw = f.read()
    t = raw[0]
    r = Reader(raw[1:])
    name = r.string()
    root = r.payload(t)
    data = root.get("Data", {})

    print("=== 存档基本信息 ===")
    print(f"LevelName       : {data.get('LevelName')}")
    print(f"GameType        : {data.get('GameType')}  (0=生存 1=创造 2=冒险 3=旁观)")
    print(f"Difficulty      : {data.get('Difficulty')}  (0=和平 1=简单 2=普通 3=困难)")
    print(f"allowCommands   : {data.get('allowCommands')}")
    print(f"Spawn           : x={data.get('SpawnX')} y={data.get('SpawnY')} z={data.get('SpawnZ')}")
    print(f"raining/thunder : {data.get('raining')} / {data.get('thundering')}")

    wg = data.get("WorldGenSettings", {})
    dims = wg.get("dimensions", {})
    ow = dims.get("minecraft:overworld", {})
    gen = ow.get("generator", {})
    print("=== 生成器 ===")
    print(f"generator.type  : {gen.get('type')}")
    settings = gen.get("settings", {})
    print("settings        : " + json.dumps(settings, ensure_ascii=False)[:1200])
    dim_type = ow.get("type")
    print(f"dimension type  : {json.dumps(dim_type, ensure_ascii=False)[:600]}")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("usage: tools\py.cmd tools\inspect-level.py <path-to-level.dat>")
        raise SystemExit(1)
    main(sys.argv[1])
