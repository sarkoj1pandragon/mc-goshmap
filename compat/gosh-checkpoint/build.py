"""Build against local Forge 47.4.29 SRG classes using JDK 17."""
from pathlib import Path
import json, os, subprocess, tempfile, zipfile
here = Path(__file__).resolve().parent
mc = here.parents[1] / '.minecraft'
version = '1.20.1-Forge_47.4.29'
lib = mc / 'libraries'
jdk = Path(os.environ.get('GOSH_JDK', Path(os.environ['APPDATA']) / '.hmcl/java/windows-x86_64/mojang-java-runtime-gamma'))
cp = list((lib/'net/minecraftforge/forge/1.20.1-47.4.29').glob('*.jar'))
cp += list((lib/'net/minecraft/client/1.20.1-20230612.114412').glob('*-srg.jar'))
cp += list((lib/'net/minecraftforge/javafmllanguage/1.20.1-47.4.29').glob('*.jar'))
cp += list((lib/'net/minecraftforge/fmlcore/1.20.1-47.4.29').glob('*.jar'))
tacz = mc/'versions'/version/'mods'/'tacz-forge-1.20.1-1.2.0-hotfix2.jar'
if not tacz.is_file():
    raise SystemExit(f'Missing TaCZ compile dependency: {tacz}')
cp.append(tacz)
meta = json.loads((mc/'versions'/version/(version+'.json')).read_text('utf-8-sig'))
cp += [lib / row['downloads']['artifact']['path'] for row in meta['libraries'] if 'artifact' in row.get('downloads',{})]
with tempfile.TemporaryDirectory() as tmp:
    out = Path(tmp)
    args = out/'classpath.txt'
    args.write_text('-cp "' + os.pathsep.join(p.as_posix() for p in cp if p.exists()) + '"',encoding='utf8')
    r = subprocess.run([jdk/'bin/java.exe','-Duser.language=en','-m','jdk.compiler/com.sun.tools.javac.Main','-proc:none','--release','17','-encoding','UTF-8','@'+str(args),'-d',tmp,*here.glob('*.java')],stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    if r.returncode: raise SystemExit(r.stdout.decode('utf8','replace') or 'javac failed')
    with zipfile.ZipFile(here/'gosh_checkpoint-0.1.0.jar','w',zipfile.ZIP_DEFLATED) as jar:
        jar.write(here/'mods.toml','META-INF/mods.toml')
        jar.writestr('pack.mcmeta', json.dumps({'pack': {'pack_format': 15, 'description': 'GOSH Checkpoint'}}))
        for f in sorted(out.rglob('*.class')):
            jar.write(f,f.relative_to(out).as_posix())
