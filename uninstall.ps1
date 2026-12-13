# Iconița zilei - dezinstalare / uninstall
# Removes the wallpaper files, the Lively library entry and the update task.
# Lively Wallpaper itself stays installed (remove it from Windows Settings > Apps if you want).

$target   = Join-Path $env:LOCALAPPDATA 'IconitaZilei'
$lib      = Join-Path $env:LOCALAPPDATA 'Lively Wallpaper\Library\wallpapers\iconitazilei'
$taskName = 'IconitaZilei - actualizare calendar'

foreach ($p in @("$env:ProgramFiles\Lively Wallpaper\Lively.exe", "$env:LOCALAPPDATA\Programs\Lively Wallpaper\Lively.exe")) {
    if (Test-Path $p) { Start-Process $p -ArgumentList 'closewp', '--monitor', '-1'; Start-Sleep -Seconds 3; break }
}
Unregister-ScheduledTask -TaskName $taskName -Confirm:$false -ErrorAction SilentlyContinue
if (Test-Path $lib)    { Remove-Item $lib -Recurse -Force }
if (Test-Path $target) { Remove-Item $target -Recurse -Force }

Write-Host 'Iconița zilei a fost dezinstalată. / Iconița zilei was uninstalled.' -ForegroundColor Green
Start-Sleep -Seconds 4
