#!/usr/bin/env bash
# Builds the self-contained game-portal version (CrazyGames, Newgrounds) into portal/cg-out + infinite-arena-crazygames.zip.
# No real-money purchases, no outside links/analytics, Petty's voice lines bundled, CrazyGames SDK rewarded ads.
set -euo pipefail
cd "$(dirname "$0")/.."
OUT=portal/cg-out VO=portal/cg-voice LIVE=https://infinite-arena-ten.vercel.app
rm -rf "$OUT" && mkdir -p "$OUT"
cp index.html favicon.png icon-192.png "$OUT"/
# Voice clips: fetched once from the live game (same cache keys real players use), then reused.
mkdir -p "$VO"
[ -s "$VO/list.json" ] || curl -sf "$LIVE/api/petty-voice?list=1&v=2" -o "$VO/list.json"
python3 - "$VO" "$LIVE" <<'PY'
import json, os, sys, urllib.parse, subprocess
vo, live = sys.argv[1], sys.argv[2]
L = json.load(open(os.path.join(vo, "list.json")))["lines"]
miss = 0
for c, pools in L.items():
    for p, arr in pools.items():
        for i in range(len(arr)):
            f = os.path.join(vo, c, p, f"{i}.mp3")
            if os.path.exists(f) and os.path.getsize(f) > 1000: continue
            os.makedirs(os.path.dirname(f), exist_ok=True)
            u = f"{live}/api/petty-voice?c={c}&p={urllib.parse.quote(p)}&i={i}&v=2"
            if subprocess.call(["curl", "-sf", "--max-time", "60", u, "-o", f]) != 0: miss += 1
print("voice clips missing:", miss)
PY
cp -R "$VO" "$OUT/voice"
python3 - "$OUT/index.html" <<'PY'
import sys, re
p = sys.argv[1]; s = open(p, encoding="utf-8").read()
def rep(old, new, n=1):
    global s
    c = s.count(old); assert c == n, f"expected {n}x, found {c}: {old[:60]}"
    s = s.replace(old, new)
rep('<script defer src="/_vercel/insights/script.js"></script>', '')
s = re.sub(r'<link[^>]*rel="manifest"[^>]*>', '', s)
# Hide every real-money button, outside link and purchase restore.
css = ('<style>.usd,.usdb,#restoreBtn,#fsLink,.paybox,a[href^="http"]{display:none!important}</style>')
head = ('<script src="https://sdk.crazygames.com/crazygames-sdk-v3.js"></script>'
 '<script>window.__IA_PORTAL=true;(function(){var r=null;function S(){return window.CrazyGames&&window.CrazyGames.SDK}'
 'function init(){if(!r)r=S()?S().init().catch(function(){}):Promise.resolve();return r}init();'
 'window.iaCgAd=function(){return init().then(function(){return new Promise(function(res){var k=S();if(!k||!k.ad){res(false);return}var d=0;function f(v){if(!d){d=1;res(v)}}'
 'try{k.ad.requestAd("rewarded",{adStarted:function(){},adFinished:function(){f(true)},adError:function(){f(false)}})}catch(e){f(false)}setTimeout(function(){f(false)},120000)})})};})();</script>')
rep('<head>', '<head>' + head + css)
rep('💳 Or buy hearts and keep going:', '')
rep('You used your free revive this run. Buy hearts to keep going.', 'You used your free revive this run.')
rep('Watch a short ad for 1 free heart, or buy hearts. You keep your score.', 'Watch a short video for 1 free heart. You keep your score.')
# No real-money purchases anywhere.
rep('function demoBuy(item,price,onOk,id){', 'function demoBuy(item,price,onOk,id){if(window.__IA_PORTAL)return;')
# Server calls go to the live game (leaderboard); voices come from the bundled files.
rep("API_BASE=NATIVE?'https://infinite-arena-ten.vercel.app':''", "API_BASE=(NATIVE||window.__IA_PORTAL)?'https://infinite-arena-ten.vercel.app':''")
rep("fetch(API_BASE+'/api/petty-voice?list=1&v='+V)", "fetch('./voice/list.json')")
rep("fetch(API_BASE+'/api/petty-voice?c='+l.c+'&p='+encodeURIComponent(l.p)+'&i='+l.i+'&v='+V)", "fetch('./voice/'+l.c+'/'+l.p+'/'+l.i+'.mp3')")
# Revive ad: real CrazyGames rewarded video, game sound muted while it plays.
rep("if(NATIVE){G.adUsed=true;nativeAdRevive();return}",
    "if(NATIVE){G.adUsed=true;nativeAdRevive();return}"
    "if(window.__IA_PORTAL){G.adUsed=true;const b=$('#watchAd'),t=b.textContent;b.disabled=true;b.textContent='Loading video…';const snd0=prof.sound;prof.sound=false;try{AC&&AC.suspend()}catch(e){}"
    "iaCgAd().then(ok=>{prof.sound=snd0;try{AC&&AC.resume()}catch(e){}b.disabled=false;b.textContent=t;if(ok&&G&&G.phase==='over')revive();else{G.adUsed=false;b.textContent='No video right now · try again'}});return}")
open(p, "w", encoding="utf-8").write(s)
print("patched ok")
PY
(cd "$OUT" && rm -f ../../infinite-arena-crazygames.zip && zip -qr ../../infinite-arena-crazygames.zip .)
echo "portal ready: $(du -sh "$OUT" | cut -f1), zip: $(du -h infinite-arena-crazygames.zip | cut -f1)"
