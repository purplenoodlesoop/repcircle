"""After flutter build web, freeze a coherent, versioned, public offline shell."""
import hashlib, json
from pathlib import Path
root=Path(__file__).resolve().parents[1]
web=root/'client/build/web'
paths=['/']
for p in sorted(web.rglob('*')):
    if not p.is_file(): continue
    relative=p.relative_to(web).as_posix()
    if relative in ['index.html','flutter_bootstrap.js','flutter.js','main.dart.js','manifest.json','favicon.png'] or relative.startswith(('assets/','icons/')) or relative in ['canvaskit/canvaskit.js','canvaskit/canvaskit.wasm','canvaskit/chromium/canvaskit.js','canvaskit/chromium/canvaskit.wasm']:
        paths.append('/'+relative)
source=(root/'client/web/sw.js').read_text()
hash_=hashlib.sha256(source.encode())
for name in paths[1:]:
    hash_.update(name.encode());hash_.update((web/name[1:]).read_bytes())
source=source.replace("'repcircle-shell-development'",repr('repcircle-shell-'+hash_.hexdigest()[:16]))
source=source.replace('/*PRECACHE*/[]',json.dumps(paths,separators=(',',':')))
(web/'sw.js').write_text(source)
print(f'Prepared {len(paths)} public shell assets, {hash_.hexdigest()[:16]}')
