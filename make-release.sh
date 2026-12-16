#!/bin/bash
set -e
TAG="${1:-v1}"
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"
/usr/bin/python3 - "$TAG" <<'PY'
import json, hashlib, sys
tag=sys.argv[1]
b=open('knowledge.json','rb').read()
pack=json.loads(b.decode('utf-8'))
m=json.load(open('manifest.json',encoding='utf-8'))
m['version']=pack.get('version') or m.get('version')
m['updatedAt']=pack.get('updatedAt') or m.get('updatedAt')
m['entryCount']=len(pack.get('entries') or [])
m['fileUrl']='https://github.com/baikaylyn/DeepCleanGent-Knowledge/releases/download/%s/knowledge.json' % tag
m['sha256']=hashlib.sha256(b).hexdigest()
open('manifest.json','w',encoding='utf-8').write(json.dumps(m,ensure_ascii=False,indent=2)+'\n')
print('manifest updated for', tag, 'sha256', m['sha256'])
PY
