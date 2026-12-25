"""Run with Python 3 and JDK 17. Optional argument is the original 1.0.2c JAR."""
from hashlib import sha256
from pathlib import Path
import os
import subprocess
import sys
import tempfile
import zipfile

here = Path(__file__).resolve().parent
root = here.parents[1]
mc = root / '.minecraft'
lib = mc / 'libraries'
name = 'taczcustomdeath-1.0.2c.jar'
original = mc / 'versions' / '1.20.1-Forge_47.4.29' / 'mods' / name
if len(sys.argv) > 1:
    original = Path(sys.argv[1])
expected = 'cfa29f318619ee97f60948c2b91639a02d7e1dc9541a57bc812ef1ef660533a3'
if sha256(original.read_bytes()).hexdigest() != expected:
    raise SystemExit('Expected the original taczcustomdeath 1.0.2c. Pass the unmodified backup JAR.')

jdk = Path(os.environ.get('GOSH_JDK', Path(os.environ['APPDATA']) /
                          '.hmcl/java/windows-x86_64/mojang-java-runtime-gamma')) / 'bin'
client = lib / 'net/minecraft/client/1.20.1-20230612.114412/client-1.20.1-20230612.114412-srg.jar'
asm = [lib / f'org/ow2/asm/{a}/9.9.1/{a}-9.9.1.jar' for a in ('asm', 'asm-tree')]
out = root / 'dist' / 'taczcustomdeath' / name
out.parent.mkdir(parents=True, exist_ok=True)
if out.resolve() == original.resolve():
    raise SystemExit('Refusing to overwrite the source JAR.')

package = 'com/hlhtstudios/taczcustomdeath/client/'
targets = [package + file for file in ('KillHUD.class', 'KillHUD$KillMessage.class')]
helper = package + 'IconWidths.class'
with tempfile.TemporaryDirectory(dir=out.parent) as folder, zipfile.ZipFile(original) as src:
    tmp = Path(folder)
    cp = os.pathsep.join(map(str, [tmp, client, *asm]))
    subprocess.run([jdk/'javac.exe', '-proc:none', '--release', '17', '-encoding', 'UTF-8',
                    '-cp', cp, '-d', tmp, here/'PatchHud.java', here/'IconWidths.java'], check=True)
    for entry in targets:
        (tmp/entry).write_bytes(src.read(entry))
    subprocess.run([jdk/'java.exe', '-cp', cp, 'PatchHud', *(tmp/e for e in targets)],
                   check=True, stderr=subprocess.STDOUT)
    with zipfile.ZipFile(tmp/name, 'w') as dst:
        for info in src.infolist():
            data = (tmp/info.filename).read_bytes() if info.filename in targets else src.read(info)
            dst.writestr(info, data)
        extra = zipfile.ZipInfo(helper, src.getinfo(targets[0]).date_time)
        dst.writestr(extra, (tmp/helper).read_bytes(), compress_type=zipfile.ZIP_DEFLATED)
    with zipfile.ZipFile(tmp/name) as result:
        if result.testzip() is not None:
            raise SystemExit('JAR integrity check failed')
    (tmp/name).replace(out)
print(sha256(out.read_bytes()).hexdigest(), out)
