# Iconița zilei / Orthodox Icon of the Day - instalare / install
#
#   install.cmd           -> Română  (calendarul ortodox românesc, doxologia.ro)
#   install-english.cmd   -> English (OCA calendar, orthocal.info)
#
# 1. Installs Lively Wallpaper if missing
# 2. Copies the files to %LOCALAPPDATA%\IconitaZilei and saves the language choice
# 3. Romanian only: downloads the calendar and schedules a daily update
# 4. Sets the wallpaper in Lively

param([ValidateSet('ro', 'en')][string]$Lang = 'ro')

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # the progress bar makes downloads very slow in PowerShell 5.1
$src      = $PSScriptRoot
$target   = Join-Path $env:LOCALAPPDATA 'IconitaZilei'
$taskName = 'IconitaZilei - actualizare calendar'
$utf8     = New-Object System.Text.UTF8Encoding($false)

function T($ro, $en) { if ($Lang -eq 'en') { $en } else { $ro } }
function Step($text) { Write-Host ''; Write-Host "==> $text" -ForegroundColor Yellow }
function Find-Lively {
    foreach ($p in @("$env:ProgramFiles\Lively Wallpaper\Lively.exe",
                     "$env:LOCALAPPDATA\Programs\Lively Wallpaper\Lively.exe")) {
        if (Test-Path $p) { return $p }
    }
    return $null
}

# --- 1. Lively Wallpaper ------------------------------------------------------
Step (T 'Verific Lively Wallpaper...' 'Checking for Lively Wallpaper...')
$lively = Find-Lively
if (-not $lively) {
    if (Get-Command winget -ErrorAction SilentlyContinue) {
        Write-Host (T 'Instalez Lively Wallpaper (gratuit, open source)...' 'Installing Lively Wallpaper (free, open source)...')
        winget install --id rocksdanister.LivelyWallpaper -e --source winget --accept-source-agreements --accept-package-agreements
        $lively = Find-Lively
    }
    if (-not $lively) {
        Write-Host ''
        Write-Host (T 'Nu am putut instala Lively automat.' 'Could not install Lively automatically.') -ForegroundColor Red
        Write-Host (T 'Instalează "Lively Wallpaper" de pe https://www.rocksdanister.com/lively/ (varianta "installer"), apoi pornește din nou instalarea.' `
                      'Install "Lively Wallpaper" from https://www.rocksdanister.com/lively/ (the "installer" version), then run this again.')
        Read-Host (T 'Apasă Enter pentru a închide' 'Press Enter to close')
        exit 1
    }
}
Write-Host "OK: $lively"

# --- 2. Files + language ---------------------------------------------------------
Step ((T 'Copiez fișierele în' 'Copying files to') + " $target ...")
New-Item -ItemType Directory -Force $target, (Join-Path $target 'icons') | Out-Null
Copy-Item (Join-Path $src 'index.html'), (Join-Path $src 'update-calendar.ps1') $target -Force
if (Test-Path (Join-Path $src 'icons')) {
    Get-ChildItem (Join-Path $src 'icons') -File | Copy-Item -Destination (Join-Path $target 'icons') -Force
}
[IO.File]::WriteAllText((Join-Path $target 'settings.js'), "window.ICONITA = { lang: `"$Lang`" };`r`n", $utf8)

# --- 3. Romanian calendar + daily update (Romanian only) ------------------------------
if ($Lang -eq 'ro') {
    Step 'Descarc calendarul ortodox (doxologia.ro)...'
    try { & (Join-Path $target 'update-calendar.ps1') -Root $target }
    catch { Write-Warning "Calendarul nu s-a putut descărca acum ($($_.Exception.Message)). Se va reîncerca automat." }

    Step 'Programez actualizarea automată a calendarului...'
    $action = New-ScheduledTaskAction -Execute 'powershell.exe' `
        -Argument "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$target\update-calendar.ps1`" -Root `"$target`""
    $trigger  = New-ScheduledTaskTrigger -Daily -At 12:00
    $settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Minutes 10)
    Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Settings $settings `
        -Description 'Descarcă zilnic calendarul ortodox pentru wallpaper-ul Iconița zilei.' -Force | Out-Null
    Write-Host 'OK (zilnic, la prima ocazie după ora 12:00)'
} else {
    # English reads orthocal.info live; no download task needed
    Unregister-ScheduledTask -TaskName $taskName -Confirm:$false -ErrorAction SilentlyContinue
}

# --- 4. Lively library entry + set wallpaper ----------------------------------------
Step (T 'Adaug wallpaper-ul în Lively...' 'Adding the wallpaper to Lively...')
$lib = Join-Path $env:LOCALAPPDATA 'Lively Wallpaper\Library\wallpapers\iconitazilei'
New-Item -ItemType Directory -Force $lib | Out-Null
$info = [ordered]@{
    AppVersion = '2.2.1.0'
    Title = (T 'Iconița zilei' 'Orthodox Icon of the Day')
    Desc  = (T 'Icoana zilei după calendarul ortodox românesc (stil nou)' 'The icon of the day from the Orthodox calendar (new style)')
    Author = ''; License = 'MIT'; Contact = ''
    Type = 1; FileName = (Join-Path $target 'index.html'); Arguments = $null; IsAbsolutePath = $true
}
[IO.File]::WriteAllText((Join-Path $lib 'LivelyInfo.json'), ($info | ConvertTo-Json), $utf8)

# Lively reads its library at start, so restart it, then apply the wallpaper
Get-Process -Name 'Lively*' -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 2
# Start it through Explorer so it does not depend on this window (or whatever ran the installer)
Start-Process explorer.exe -ArgumentList "`"$lively`""
Start-Sleep -Seconds 10
Start-Process $lively -ArgumentList 'setwp', '--file', "`"$lib`""

Write-Host ''
Write-Host (T 'Gata! Iconița zilei este acum wallpaper-ul tău.' 'Done! The icon of the day is now your wallpaper.') -ForegroundColor Green
Write-Host (T 'Apasă Windows + D ca să vezi desktopul. Dacă nu apare, deschide Lively (iconița de lângă ceas) și alege wallpaper-ul.' `
              'Press Windows + D to see your desktop. If it does not appear, open Lively (icon near the clock) and pick the wallpaper.')
Start-Sleep -Seconds 4
