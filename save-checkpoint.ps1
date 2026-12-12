param(
    [Parameter(Mandatory = $true)]
    [string]$Message
)
$ErrorActionPreference = "Stop"

# Guardar checkpoint en Git (solo archivos trackeados modificados)
git add -u
git commit -m "checkpoint: $Message"

# Actualizar la única copia estable en D:\Larp\stable-demo (sobrescribe la anterior)
$demoDir = "D:\Larp\stable-demo"
New-Item -ItemType Directory -Force -Path $demoDir | Out-Null

$exeSrc = Join-Path $PSScriptRoot "target\release\larp.exe"
if (-not (Test-Path $exeSrc)) { throw "No existe $exeSrc. Compila primero con cargo build --release -p larp" }
Copy-Item -Path $exeSrc -Destination (Join-Path $demoDir "larp.exe") -Force

# Copiar run-rdna1.ps1 adaptado para usar el larp.exe de la carpeta demo
$script = Get-Content (Join-Path $PSScriptRoot "run-rdna1.ps1") -Raw
$script = $script.Replace('target\release\larp.exe', 'larp.exe').Replace('rdna1-larpcity.log', 'demo.log').Replace('$env:LARP_FSR_PATH', '$env:LARP_SHADER_REPLACE     = "D:\Repos\larp\target\shader-replace"' + "`r`n" + '$env:LARP_FSR_PATH')
Set-Content -Path (Join-Path $demoDir "run-demo.ps1") -Value $script -Encoding UTF8

# Guardar nota rápida de qué checkpoint es
"$((Get-Date).ToString('yyyy-MM-dd HH:mm')) | $(git rev-parse --short HEAD) | $Message" |
    Set-Content -Path (Join-Path $demoDir "CHECKPOINT.txt") -Encoding UTF8

$mb = [math]::Round((Get-Item (Join-Path $demoDir "larp.exe")).Length / 1MB, 1)
Write-Host "OK: Checkpoint guardado en Git y demo actualizada en $demoDir ($mb MB)."
