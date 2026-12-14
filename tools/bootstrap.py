#!/usr/bin/env python3
"""Generate missing official Flutter/Gradle wrapper files without overwriting app sources."""
import argparse
from pathlib import Path
import shutil
import subprocess
import tempfile

p=argparse.ArgumentParser()
p.add_argument('--student-id', required=True, help='Exact student ID, including leading zeros')
a=p.parse_args()
if not a.student_id.isascii() or not a.student_id.isdigit():
    p.error('Student ID must contain only ASCII digits')
root=Path(__file__).resolve().parents[1]
if not shutil.which('flutter'):
    p.error('Flutter SDK is not on PATH')
with tempfile.TemporaryDirectory() as temp:
    template=Path(temp)/'campuslife'
    subprocess.run(['flutter','create','--platforms=android','--project-name','campuslife','--org','ir.sharif.mp','--no-pub',str(template)],check=True)
    for path in (template/'android').rglob('*'):
        if not path.is_file(): continue
        rel=path.relative_to(template)
        if rel.name=='local.properties' or rel.suffix=='.iml': continue
        if 'src' in rel.parts: continue
        if rel.name in ('build.gradle','settings.gradle'): continue
        dst=root/rel
        if not dst.exists():
            dst.parent.mkdir(parents=True,exist_ok=True)
            shutil.copy2(path,dst)
    for name in ['.metadata']:
        if (template/name).exists() and not (root/name).exists(): shutil.copy2(template/name,root/name)
props=root/'android'/'gradle.properties'
lines=[line for line in props.read_text().splitlines() if not line.startswith('campusStudentId=')]
props.write_text('\n'.join(lines)+f'\ncampusStudentId={a.student_id}\n')
subprocess.run(['flutter','pub','get'],cwd=root,check=True)
print('Identity configured. Run flutter build apk --release after tests.')
