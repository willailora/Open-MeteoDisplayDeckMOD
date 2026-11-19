# DisplayDeck weather MOD (sample): Open-Meteo (https://open-meteo.com/). Unofficial. MIT License (code). Data: CC BY 4.0.
$ProgressPreference = 'SilentlyContinue'
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false)

$lang = $env:DISPLAYDECK_LANG
if ([string]::IsNullOrEmpty($lang)) { $lang = 'en' }
$primary = $lang.Split('-')[0].ToLowerInvariant()
$ja = ($primary -eq 'ja')
$ua = $env:DISPLAYDECK_USER_AGENT
if ([string]::IsNullOrEmpty($ua)) { $ua = 'DisplayDeck-openmeteo-mod' }

function Out-Json($obj) {
    $json = ConvertTo-Json -InputObject $obj -Compress -Depth 4
    $bytes = (New-Object System.Text.UTF8Encoding($false)).GetBytes($json)
    $stdout = [Console]::OpenStandardOutput()
    $stdout.Write($bytes, 0, $bytes.Length)
    $stdout.Flush()
}
function Fail($ja_msg, $en_msg) {
    if ($ja) { $m = $ja_msg } else { $m = $en_msg }
    Out-Json @{ error = $m }
    exit 0
}
function Get-Json($url) {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $req = [Net.HttpWebRequest]::Create($url)
    $req.UserAgent = $ua
    $req.Timeout = 10000
    $req.ReadWriteTimeout = 10000
    $resp = $req.GetResponse()
    try {
        $sr = New-Object System.IO.StreamReader($resp.GetResponseStream(), [Text.Encoding]::UTF8)
        $text = $sr.ReadToEnd()
    } finally { $resp.Close() }
    return ($text | ConvertFrom-Json)
}

function Get-Weather($code) {
    $icon = ''
    $t = @{ ja = ''; en = '' }
    switch ($code) {
        0  { $icon = 'sun'; $t.ja = '晴れ'; $t.en = 'Clear' }
        1  { $icon = 'sun'; $t.ja = '晴れ'; $t.en = 'Mostly clear' }
        2  { $icon = 'partly'; $t.ja = '晴れ時々くもり'; $t.en = 'Partly cloudy' }
        3  { $icon = 'cloud'; $t.ja = 'くもり'; $t.en = 'Overcast' }
        45 { $icon = 'fog'; $t.ja = '霧'; $t.en = 'Fog' }
        48 { $icon = 'fog'; $t.ja = '霧'; $t.en = 'Rime fog' }
        { $_ -in 51, 53, 55, 56, 57 } { $icon = 'rain'; $t.ja = '霧雨'; $t.en = 'Drizzle' }
        { $_ -in 61, 63, 66 } { $icon = 'rain'; $t.ja = '雨'; $t.en = 'Rain' }
        { $_ -in 65, 67 } { $icon = 'rain'; $t.ja = '強い雨'; $t.en = 'Heavy rain' }
        { $_ -in 71, 73, 75, 77 } { $icon = 'snow'; $t.ja = '雪'; $t.en = 'Snow' }
        { $_ -in 80, 81 } { $icon = 'rain'; $t.ja = 'にわか雨'; $t.en = 'Rain showers' }
        82 { $icon = 'rain'; $t.ja = '強い雨'; $t.en = 'Violent showers' }
        { $_ -in 85, 86 } { $icon = 'snow'; $t.ja = 'にわか雪'; $t.en = 'Snow showers' }
        { $_ -in 95, 96, 97, 99 } { $icon = 'thunder'; $t.ja = '雷雨'; $t.en = 'Thunderstorm' }
        default { $icon = ''; $t.ja = '不明'; $t.en = 'Unknown' }
    }
    if ($ja) { $text = $t.ja } else { $text = $t.en }
    return @{ icon = $icon; text = $text }
}

try {
    $place = $env:DISPLAYDECK_SETTING_PLACE
    if ($null -ne $place) { $place = $place.Trim() }
    if ([string]::IsNullOrEmpty($place)) { Fail '場所が設定されていません' 'No place is set' }

    $dataDir = $env:DISPLAYDECK_MOD_DATA
    $cacheFile = $null
    if (-not [string]::IsNullOrEmpty($dataDir)) {
        try {
            if (-not (Test-Path -LiteralPath $dataDir)) { New-Item -ItemType Directory -Path $dataDir -Force | Out-Null }
            $cacheFile = Join-Path $dataDir 'place.json'
        } catch { $cacheFile = $null }
    }

    $key = $place + '|' + $primary
    $lat = $null; $lon = $null; $name = $null
    if ($cacheFile -and (Test-Path -LiteralPath $cacheFile)) {
        try {
            $c = [IO.File]::ReadAllText($cacheFile, [Text.Encoding]::UTF8) | ConvertFrom-Json
            if ($c.key -eq $key -and $null -ne $c.lat -and $null -ne $c.lon) {
                $lat = [double]$c.lat; $lon = [double]$c.lon; $name = [string]$c.name
            }
        } catch { }
    }

    if ($null -eq $lat) {
        $gurl = 'https://geocoding-api.open-meteo.com/v1/search?name=' + [Uri]::EscapeDataString($place) + '&count=1&language=' + [Uri]::EscapeDataString($primary) + '&format=json'
        $g = Get-Json $gurl
        if (($null -eq $g.results -or @($g.results).Count -eq 0) -and $ja) {
            # Japanese: the API may not match a bare name like 東京; retry with the usual suffixes (only on failure, result is cached)
            foreach ($suf in @('都', '市', '県')) {
                $g = Get-Json ('https://geocoding-api.open-meteo.com/v1/search?name=' + [Uri]::EscapeDataString($place + $suf) + '&count=1&language=ja&format=json')
                if ($null -ne $g.results -and @($g.results).Count -gt 0) { break }
            }
        }
        if ($null -eq $g.results -or @($g.results).Count -eq 0) { Fail '場所が見つかりません' 'Place not found' }
        $r = @($g.results)[0]
        $lat = [Math]::Round([double]$r.latitude, 2)
        $lon = [Math]::Round([double]$r.longitude, 2)
        $name = [string]$r.name
        if ([string]::IsNullOrEmpty($name)) { $name = $place }
        if ($cacheFile) {
            try {
                $json = ConvertTo-Json -InputObject @{ key = $key; lat = $lat; lon = $lon; name = $name } -Compress
                [IO.File]::WriteAllText($cacheFile, $json, (New-Object System.Text.UTF8Encoding($false)))
            } catch { }
        }
    }

    $inv = [Globalization.CultureInfo]::InvariantCulture
    $furl = 'https://api.open-meteo.com/v1/forecast?latitude=' + $lat.ToString('0.00', $inv) + '&longitude=' + $lon.ToString('0.00', $inv) +
        '&daily=weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max&timezone=auto&forecast_days=2'
    $f = Get-Json $furl
    $d = $f.daily
    if ($null -eq $d -or $null -eq $d.weather_code) { Fail '天気を取得できません' 'Could not get the forecast' }

    $offset = 0
    if ($null -ne $f.utc_offset_seconds) { $offset = [int]$f.utc_offset_seconds }
    $local = [DateTime]::UtcNow.AddSeconds($offset)
    $i = 0
    $tomorrow = $false
    if ($local.Hour -ge 18 -and @($d.weather_code).Count -gt 1) { $i = 1; $tomorrow = $true }

    $out = @{ area = $name; weather = ''; icon = ''; tomorrow = $tomorrow; error = $null }
    $v = @($d.weather_code)[$i]
    if ($null -ne $v) { $w = Get-Weather ([int]$v); $out.weather = $w.text; $out.icon = $w.icon }
    $out.max = $null; $out.min = $null; $out.pop = $null
    $v = @($d.temperature_2m_max)[$i]; if ($null -ne $v) { $out.max = [int][Math]::Round([double]$v, 0, [MidpointRounding]::AwayFromZero) }
    $v = @($d.temperature_2m_min)[$i]; if ($null -ne $v) { $out.min = [int][Math]::Round([double]$v, 0, [MidpointRounding]::AwayFromZero) }
    $v = @($d.precipitation_probability_max)[$i]; if ($null -ne $v) { $out.pop = [int][Math]::Round([double]$v, 0) }
    Out-Json $out
}
catch {
    Fail '天気を取得できません（通信エラー）' 'Could not get the weather (network error)'
}
