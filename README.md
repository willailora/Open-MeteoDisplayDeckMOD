# Open-Meteo module for DisplayDeck / DisplayDeck 用 Open-Meteo モジュール

Repository: https://github.com/willailora/Open-MeteoDisplayDeckMOD

---

## 日本語

### これは何
DisplayDeck の時計カードに、世界の都市の天気（天気・最高/最低気温・降水確率）を出すための、**別配布のオプション機能**です。
データは [Open-Meteo](https://open-meteo.com/) から取ります。DisplayDeck 本体には含まれません。入れたときだけ使われます。

### 入れ方
1. このリポジトリをダウンロードします（Code → Download ZIP、またはリリースの zip）。
2. 展開し、できたフォルダー（名前は何でもよい。直下に `module.json` と `weather.ps1` があること）を
   `%APPDATA%\DisplayDeck\modules\` に置きます（ポータブル版は `<DisplayDeck のフォルダー>\modules\`）。
3. DisplayDeck の「その他の設定」→「時計・予定・OBS」→「天気」→ 取り先 = Open-Meteo を選び、動かしてよいか確認して許可し、場所（都市名。例: Paris、New York、東京）を入れます。

### 送る情報
- 場所の名前を、場所を変えたときだけ Open-Meteo の地名検索（geocoding-api.open-meteo.com）に送ります。結果は手元に保存します。
- 丸めた座標（小数2桁）を、30分ごとに天気予報（api.open-meteo.com）に送ります。
- Open-Meteo のプライバシー方針により、IP アドレスと座標が最長90日間記録されます。
- それ以外の通信・個人情報の送信はありません。

### Open-Meteo の利用条件（要約。正式な条件は https://open-meteo.com/en/terms ）
- 無料枠は**非商用のみ**。DisplayDeck は無料の寄付制アプリで、この条件の範囲です。
- 1日 10,000 回未満。このモジュールは1台あたり 1日 約48回です。
- 出典の表示が必要です（CC BY 4.0）: 「Weather data by Open-Meteo.com」。DisplayDeck は設定画面と「このアプリについて」に出典を表示します。

### ライセンス
モジュールのコードは MIT ライセンスです（LICENSE）。天気のデータそのものは Open-Meteo の CC BY 4.0 です。

---

## English

### What it is
An **optional add-on, distributed separately**, that lets DisplayDeck's clock card show the weather (condition, high/low, chance of rain) for cities worldwide.
Data comes from [Open-Meteo](https://open-meteo.com/). It is not part of DisplayDeck itself and is only used once you install it.

### Install
1. Download this repository (Code → Download ZIP, or a release zip).
2. Extract it and put the extracted folder (any name; it must directly contain `module.json` and `weather.ps1`) into
   `%APPDATA%\DisplayDeck\modules\` (portable mode: `<DisplayDeck folder>\modules\`).
3. In DisplayDeck: その他の設定 (Other settings) → 時計・予定・OBS (Clock, calendar, OBS) → 天気 (Weather) → source = Open-Meteo, approve running it, and enter a place (e.g. Paris, New York, 東京).

### What it sends
- The place name, to Open-Meteo's geocoding API (geocoding-api.open-meteo.com), only when the place changes. The result is cached locally.
- Rounded coordinates (2 decimals), to the forecast API (api.open-meteo.com), every 30 minutes.
- Per Open-Meteo's privacy policy, IP addresses and coordinates are logged for up to 90 days.
- Nothing else is sent.

### Open-Meteo terms (summary; the official terms are at https://open-meteo.com/en/terms )
- The free API is for **non-commercial use only**. DisplayDeck is free donationware, which their terms allow.
- Fewer than 10,000 calls per day. This module makes about 48 per day per PC.
- Attribution is required (CC BY 4.0): "Weather data by Open-Meteo.com". DisplayDeck shows the credit in its settings and in "About DisplayDeck".

### License
The module code is MIT-licensed (see LICENSE). The weather data itself is CC BY 4.0 from Open-Meteo.
