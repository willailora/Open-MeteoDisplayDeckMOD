# Open-Meteo MOD for DisplayDeck (sample) / DisplayDeck 用 Open-Meteo MOD（サンプル）

Repository: https://github.com/willailora/Open-MeteoDisplayDeckMOD

---

## 日本語

### これは何
- DisplayDeck の**天気の MOD のサンプル**です。
  - DisplayDeck は `mods` フォルダーに入れた MOD を読み込みます。その仕組みで、気象庁以外の天気の取り先も足せることを示すための見本です。
  - DisplayDeck の機能として提供・サポートするものではありません。
- 時計のカードに、世界の都市の天気（天気・最高/最低気温・降水確率）を出します。データは [Open-Meteo](https://open-meteo.com/) から取ります。
- Open-Meteo の公式のものではなく、Open-Meteo とは関係ありません。
- MOD 1.2.0 で、DisplayDeck 1.8（公開時期は未定）から使える分類「実用」（`utility`）を追加しました。古い版の DisplayDeck はこの項目を読み飛ばします。

### 注意（必ずお読みください）
- この MOD は、**予告なく使えなくなることがあります**。
  - 理由の例: Open-Meteo の仕様や利用条件の変更、利用の制限、DisplayDeck の変更。
- この MOD を使ったことで起きたことについて、作者は**一切の責任を負いません**。
- **Open-Meteo の利用条件に同意して使うのは、この MOD を使うあなたです。**
  - この MOD は、あなたの PC から直接、Open-Meteo の無料の API に問い合わせます。
  - 使う前に、Open-Meteo の利用条件（https://open-meteo.com/en/terms ）を読んでください。

### Open-Meteo の利用条件（要約。正式な条件は上のリンク）
- **非商用のみ**: 無料の API は非商用に限られます。有料のアプリ・広告付きのアプリ・商用の製品の中では使えません（寄付は認められています）。
- **回数の上限**: 1日 10,000 回・1時間 5,000 回・1分 600 回までです。
  - 制限は IP アドレスごと、アプリごとにかかります。
  - 乱用とみなされた IP アドレスやアプリは、予告なく止められることがあります。
- **出典の表示**: データは CC BY 4.0 で、出典の表示が必要です。DisplayDeck は次の場所に出典を出します。
  - 時計のカードの天気のすぐ隣に「Open-Meteo.com」（押すと Open-Meteo のサイトを開きます）
  - 設定画面と「このアプリについて」
- **データに加えた変更**:
  - 気温と降水確率は整数に丸めています。
  - 天気コード（WMO）は「晴れ」「雨」などの文字にしています。
  - 現地の 18 時からは、明日の予報を出します。

### 入れ方
1. このリポジトリをダウンロードします（Code → Download ZIP）。
2. 展開してできたフォルダーを、DisplayDeck の MOD のフォルダーに入れます。
   - 場所: `%APPDATA%\DisplayDeck\mods\`（ポータブル版は `<DisplayDeck のフォルダー>\mods\`）
   - `mod.json` と `weather.ps1` がフォルダーの直下にあるようにしてください。
3. DisplayDeck の「その他の設定」→「時計・予定・OBS」→「天気」で、次の順に操作します。
   1. 「天気を時計の下に出す」をオンにします。
   2. 設定画面を開いたままフォルダーを入れたときは、「一覧を更新」を押します。
   3. 取り先を「Open-Meteo（サンプル）」にします。
   4. 「この MOD を確かめて使う」を押します。
   5. 場所（都市名。例: Paris、New York、東京）を入れます。

### 送る情報
- **場所の名前**: Open-Meteo の地名検索（geocoding-api.open-meteo.com）に送ります。
  - 送るのは、場所を変えたときと、手元に結果の記録が無いとき（初めて使うとき・言語を変えたとき・記録を消したとき）だけです。結果は手元に保存します。
  - 日本語で場所が見つからないときは、「都」「市」「県」を付けて探し直します（1 回で最大 4 回問い合わせます）。
- **丸めた座標**（小数 2 桁）: 天気予報（api.open-meteo.com）に送ります。
  - ふだんは 30 分ごとです（1 台あたり 1 日に約 48 回）。うまくいかなかったときは、5 分後にもう一度送ります。
  - このほか、DisplayDeck を起動したときと、設定画面の「試しに読む」を押したときにも送ります。
- **Open-Meteo 側の記録**: Open-Meteo のプライバシー方針により、IP アドレスと座標が最長 90 日間記録されます。
- それ以外の通信や、個人情報の送信はありません。

### MOD の作り方
MOD の作り方（`mod.json` の項目、渡される環境変数、出力の形）は、[ダイス MOD](https://github.com/willailora/DiceDisplayDeckMOD) の説明にまとめてあります。

### ライセンス
- この MOD のコードは MIT ライセンスです（LICENSE）。
- 天気のデータは Open-Meteo のもので、ライセンスは CC BY 4.0 です。

---

## English

### What it is
- A **sample weather MOD** for DisplayDeck.
  - DisplayDeck loads MODs placed in its `mods` folder. This sample shows how that mechanism can add a weather source other than the Japan Meteorological Agency.
  - It is not a DisplayDeck feature and is not supported as one.
- It shows the weather for cities worldwide on the clock card (condition, high/low, chance of rain). Data comes from [Open-Meteo](https://open-meteo.com/).
- It is unofficial and not affiliated with Open-Meteo.
- MOD 1.2.0 adds the Utility category (`utility`) for DisplayDeck 1.8 (release date to be determined). Older versions of DisplayDeck skip this field.

### Important
- This MOD **may stop working at any time without notice**.
  - For example: changes to Open-Meteo's API or terms, usage limits, or changes in DisplayDeck.
- The author **accepts no responsibility whatsoever** for anything resulting from its use.
- **You, the person using this MOD, are the one agreeing to Open-Meteo's terms.**
  - The MOD calls Open-Meteo's free API directly from your PC.
  - Read Open-Meteo's terms before using it: https://open-meteo.com/en/terms

### Open-Meteo terms (summary; the official terms are at the link above)
- **Non-commercial only**: the free API is for non-commercial use. It may not be used inside paid apps, apps with ads, or commercial products (voluntary donations are allowed).
- **Call limits**: fewer than 10,000 calls a day, 5,000 an hour and 600 a minute.
  - Limits apply per IP address and per application.
  - IP addresses or applications judged to be misusing the service may be blocked without notice.
- **Attribution**: the data is CC BY 4.0, and the source must be credited. DisplayDeck credits it here:
  - "Open-Meteo.com" right next to the weather on the clock card (tap it to open Open-Meteo's site)
  - the settings and "About DisplayDeck"
- **Changes made to the data**:
  - Temperatures and the chance of rain are rounded to whole numbers.
  - WMO weather codes are turned into words such as "Clear" and "Rain".
  - From 18:00 local time, tomorrow's forecast is shown.

### Install
1. Download this repository (Code → Download ZIP).
2. Extract it and put the folder into DisplayDeck's MOD folder.
   - Location: `%APPDATA%\DisplayDeck\mods\` (portable mode: `<DisplayDeck folder>\mods\`).
   - `mod.json` and `weather.ps1` must be directly inside the folder.
3. In DisplayDeck: その他の設定 (Other settings) → 時計・予定・OBS (Clock, calendar, OBS) → 天気 (Weather):
   1. Turn on "Show the weather under the clock".
   2. If the settings were open while you added the folder, press "Refresh list".
   3. Set the source to "Open-Meteo (sample)".
   4. Press "Verify and use this MOD".
   5. Enter a place (a city name, e.g. Paris, New York, 東京).

### What it sends
- **The place name**, to Open-Meteo's geocoding API (geocoding-api.open-meteo.com).
  - It is sent only when the place changes, or when there is no saved result (first use, a language change, or a cleared cache). The result is saved locally.
  - With Japanese, if a place is not found it retries with 都 / 市 / 県 added (up to 4 requests in one run).
- **Rounded coordinates** (2 decimals), to the forecast API (api.open-meteo.com).
  - Normally every 30 minutes (about 48 calls a day per PC). After a failure, it tries again 5 minutes later.
  - Also when DisplayDeck starts and when you press "Test read" in the settings.
- **Open-Meteo's logs**: per Open-Meteo's privacy policy, IP addresses and coordinates are logged for up to 90 days.
- Nothing else is sent, and no personal information.

### Making a MOD
How to make a MOD (`mod.json` fields, environment variables, output format) is described in the [Dice MOD](https://github.com/willailora/DiceDisplayDeckMOD) README.

### License
- The MOD's code is MIT-licensed (see LICENSE).
- The weather data comes from Open-Meteo and is licensed CC BY 4.0.
