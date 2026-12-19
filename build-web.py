# 產生網頁版（含 Google 廣告）→ web/food/index.html；APK 用的 assets/index.html 不含廣告
import pathlib
PUB,SLOT='ca-pub-6948057063451545','6809063183'
s=pathlib.Path('assets/index.html').read_text(encoding='utf-8')
head='''<meta name="description" content="今天吃什麼？輪盤、老虎機、麻仔台、彈珠檯、瞇牌，30 秒幫你決定餐點，再用 Google 地圖找附近店家。">
<script async src="https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=PUB" crossorigin="anonymous"></script>
<style>#ft{max-width:728px;margin:28px auto 0;padding:0 16px 32px;font-size:12px;text-align:center}.adlab{opacity:.5;font-size:11px;margin-bottom:4px}#ft .lk{margin-top:10px;opacity:.7}#ft a{color:inherit}</style>
</head>'''.replace('PUB',PUB)
foot='''<footer id="ft"><div class="adlab" data-i="ad">廣告</div>
<ins class="adsbygoogle" style="display:block" data-ad-client="PUB" data-ad-slot="SLOT" data-ad-format="auto" data-full-width-responsive="true"></ins>
<script>(adsbygoogle=window.adsbygoogle||[]).push({});</script>
<div class="lk"><a href="/" data-i="studio">KPC 電腦工作室</a> · <a href="/privacy.php" data-i="privacy">隱私權政策</a></div></footer>
<canvas id="fx"></canvas>'''.replace('PUB',PUB).replace('SLOT',SLOT)
assert s.count('</head>')==1 and s.count('<canvas id="fx"></canvas>')==1
s=s.replace('</head>',head).replace('<canvas id="fx"></canvas>',foot)
out=pathlib.Path('web/food');out.mkdir(parents=True,exist_ok=True)
(out/'index.html').write_text(s,encoding='utf-8');print(len(s.encode()),'bytes')
