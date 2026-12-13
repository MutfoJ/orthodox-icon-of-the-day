# Iconița zilei - descarcă calendarul ortodox românesc (doxologia.ro) pentru wallpaper.
# Downloads the Romanian Orthodox calendar (doxologia.ro) for the wallpaper.
#
# Saves each month as data\months\YYYYMM.html, then rebuilds data\calendar.js,
# which the wallpaper page loads. Months that fail to download keep their old copy.

param(
    [string]$Root = $PSScriptRoot,
    [int]$MonthsBack = 1,
    [int]$MonthsAhead = 13
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # the progress bar makes downloads very slow in PowerShell 5.1
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$dataDir   = Join-Path $Root 'data'
$monthsDir = Join-Path $dataDir 'months'
New-Item -ItemType Directory -Force $monthsDir | Out-Null

$utf8 = New-Object System.Text.UTF8Encoding($false)
$start = (Get-Date -Day 1).Date.AddMonths(-$MonthsBack)
$ok = 0; $failed = 0

for ($i = 0; $i -le ($MonthsBack + $MonthsAhead); $i++) {
    $ym = $start.AddMonths($i).ToString('yyyyMM')
    $file = Join-Path $monthsDir "$ym.html"
    try {
        $resp = Invoke-WebRequest -UseBasicParsing -TimeoutSec 30 `
            -UserAgent 'IconitaZilei-wallpaper (personal desktop calendar)' `
            -Uri "https://doxologia.ro/calendar-ortodox/$ym"
        # Decode as UTF-8 regardless of what Windows PowerShell guesses
        $bytes = $resp.RawContentStream.ToArray()
        $html  = $utf8.GetString($bytes)
        $m = [regex]::Match($html, '(?s)<main.*?</main>')
        if ($m.Success) { $html = $m.Value }
        if ($html -notmatch 'initday') { throw "no calendar days found" }
        [IO.File]::WriteAllText($file, $html, $utf8)
        $ok++
    } catch {
        $failed++
        Write-Warning "$ym : $($_.Exception.Message)"
    }
    Start-Sleep -Milliseconds 400   # be gentle with the site
}

# Keep at most ~2 years of months, then rebuild data\calendar.js
Get-ChildItem $monthsDir -Filter '*.html' | Sort-Object Name -Descending | Select-Object -Skip 26 | Remove-Item -Force

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine('// Generat automat de update-calendar.ps1 - nu edita.')
[void]$sb.AppendLine('window.DOXO = window.DOXO || {};')
foreach ($f in Get-ChildItem $monthsDir -Filter '*.html' | Sort-Object Name) {
    $text = [IO.File]::ReadAllText($f.FullName, $utf8)
    $json = ConvertTo-Json -InputObject $text -Compress
    [void]$sb.AppendLine("window.DOXO[`"$($f.BaseName)`"] = $json;")
}
[IO.File]::WriteAllText((Join-Path $dataDir 'calendar.js'), $sb.ToString(), $utf8)

Write-Host "Calendar actualizat: $ok luni descărcate, $failed eșuate."
