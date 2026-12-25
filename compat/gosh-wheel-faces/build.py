"""Build the client mod using the project's local Forge 47.4.29 SRG libraries."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import tempfile
import zipfile


HERE = Path(__file__).resolve().parent
MC = HERE.parents[1] / ".minecraft"
VERSION = "1.20.1-Forge_47.4.29"
NAME = "gosh_wheel_faces-1.0.0.jar"


def compiler():
    exe = "java.exe" if os.name == "nt" else "java"
    homes = [os.environ.get("GOSH_JDK")]
    if "APPDATA" in os.environ:
        homes.append(Path(os.environ["APPDATA"]) / ".hmcl/java/windows-x86_64/mojang-java-runtime-gamma")
    homes.append(os.environ.get("JAVA_HOME"))
    for home in homes:
        if home and (Path(home) / "bin" / exe).is_file():
            return Path(home) / "bin" / exe
    return exe


def classpath():
    lib = MC / "libraries"
    paths = []
    for pattern in (
        "net/minecraftforge/forge/1.20.1-47.4.29/*.jar",
        "net/minecraft/client/1.20.1-20230612.114412/*-srg.jar",
        "net/minecraftforge/javafmllanguage/1.20.1-47.4.29/*.jar",
        "net/minecraftforge/fmlcore/1.20.1-47.4.29/*.jar",
    ):
        paths.extend(sorted(lib.glob(pattern)))
    profile = MC / "versions" / VERSION / (VERSION + ".json")
    for item in json.loads(profile.read_text("utf-8-sig"))["libraries"]:
        artifact = item.get("downloads", {}).get("artifact")
        if artifact:
            paths.append(lib / artifact["path"])
    return os.pathsep.join(p.as_posix() for p in dict.fromkeys(paths) if p.is_file())


def build(output):
    output.mkdir(parents=True, exist_ok=True)
    mixins = {
        "required": True, "minVersion": "0.8", "package": "gosh.wheelfaces.mixin",
        "compatibilityLevel": "JAVA_17", "client": ["VanillaFaces", "RenderShape"],
        "injectors": {"defaultRequire": 1},
    }
    with tempfile.TemporaryDirectory(dir=output) as folder:
        tmp = Path(folder)
        args = tmp / "classpath.txt"
        args.write_text(f'-cp "{classpath()}"', encoding="utf-8")
        subprocess.run([
            compiler(), "-Duser.language=en", "-Dfile.encoding=UTF-8",
            "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
            "--release", "17", "-encoding", "UTF-8", "@" + str(args), "-d", tmp,
            *sorted(HERE.glob("*.java")),
        ], check=True)
        with zipfile.ZipFile(tmp / NAME, "x", zipfile.ZIP_DEFLATED) as jar:
            jar.writestr("META-INF/MANIFEST.MF",
                         "Manifest-Version: 1.0\r\nMixinConfigs: gosh_wheel_faces.mixins.json\r\n\r\n")
            jar.writestr("META-INF/mods.toml", (HERE / "mods.toml").read_text("utf-8"))
            jar.writestr("gosh_wheel_faces.mixins.json", json.dumps(mixins))
            jar.writestr("pack.mcmeta", json.dumps({"pack": {"pack_format": 15, "description": "GOSH Wheel Faces"}}))
            for f in sorted(tmp.rglob("*.class")):
                jar.write(f, f.relative_to(tmp).as_posix())
        os.replace(tmp / NAME, output / NAME)
    print(output / NAME)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out-dir", type=Path, default=HERE)
    build(parser.parse_args().out_dir.resolve())
