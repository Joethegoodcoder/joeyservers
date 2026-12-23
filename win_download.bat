@echo off
title Add JoeySERVERS to Among Us (Windows)
set /p CODE="Enter the 4-word JoeySERVERS code (e.g. apple-river-cloud-train): "
set "DIR=%USERPROFILE%\AppData\LocalLow\Innersloth\Among Us"

if not exist "%DIR%" (
echo Could not find Among Us folder! Launch Among Us once first.
pause
exit /b
)

powershell -Command ^
"$path = '%DIR%\regionInfo.json';" ^
"if (Test-Path $path) { $json = Get-Content $path -Raw | ConvertFrom-Json } else { $json = [PSCustomObject]@{ CurrentRegionIdx = 0; Regions = @() } };" ^
"$newRegion = [PSCustomObject]@{ '$type' = 'DnsRegionInfo, Assembly-CSharp'; Fqdn = '%CODE%.trycloudflare.com'; Name = 'JoeySERVERS'; Port = 443; Servers = @([PSCustomObject]@{ Name = 'JoeySERVERS-Master-1'; Ip = 'https://%CODE%.trycloudflare.com'; Port = 443; UseDtls = $false }); PingServer = '%CODE%.trycloudflare.com'; TranslateName = 1003 };" ^
"$json.Regions = @($json.Regions | Where-Object { $_.Name -ne 'JoeySERVERS' }) + $newRegion;" ^
"$json.CurrentRegionIdx = $json.Regions.Count - 1;" ^
"$json | ConvertTo-Json -Depth 5 | Set-Content $path -Encoding UTF8;"

echo Done! Open Among Us on PC and select JoeySERVERS from the bottom-right globe menu.
pause

