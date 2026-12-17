#!/bin/bash
# Controllo di sintassi del JavaScript del gioco (come modulo ES, quindi in modalita' strict). Senza argomenti prende l'ultima gioco_vNN.html.
cd "$(dirname "$0")/.." || exit 1
F=${1:-$(ls gioco_v*.html | sort -V | tail -1)}
T=$(mktemp --suffix=.mjs)
python3 -c "
import sys,re
s=open(sys.argv[1],encoding='utf-8').read()
m=re.search(r'<script type=\"module\">\n',s) or re.search(r'<script>\n',s); j=s.rindex('</script>')
open(sys.argv[2],'w').write(s[m.end():j])" "$F" "$T" && node --check "$T" && echo "SYNTAX-OK ($F)"; r=$?; rm -f "$T"; exit $r
