# Kelick Lily — Windows PowerShell launcher
$Port = if ($env:PORT) { $env:PORT } else { 8000 }
Set-Location $PSScriptRoot
Write-Host "Lily running at http://localhost:$Port/lily.html"
Start-Job { Start-Sleep 1; Start-Process "http://localhost:$using:Port/lily.html" } | Out-Null
python -m http.server $Port
