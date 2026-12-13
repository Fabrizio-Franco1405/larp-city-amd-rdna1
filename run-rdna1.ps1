$ErrorActionPreference = 'Stop'
$exe = Join-Path $PSScriptRoot "target\release\larp.exe"
$title = "D:\GTA6\GTA6.Xbox.v1.0.2.1-CYBERLEEK\game_scarlett_master.exe"
$logFile = Join-Path $PSScriptRoot "rdna1-larpcity.log"

$env:LARP_CACHE_DIR          = "D:\Larp\cache-larpcity"
$env:LARP_DATA_DIR           = "D:\Larp\data"
$env:LARP_FSR_PATH           = "D:\Larp\bin\fsr"
$env:LARP_FRAME_RATE         = "60"
$env:LARP_PROMPTS            = "auto"
$env:LARP_TRAINER            = "1"
$env:LARP_HEAP_FIRST_LANE    = "1"
$env:LARP_COMPILER_GUARD     = "1"
$env:LARP_MESH_FAST_STATE    = "1"
$env:LARP_ALLOW_NO_RT        = "1"
$env:LARP_SKIP_PIPELINES     = "659fe9cae59dbd88,7115e46a79c78f98"
$env:DARNER_AMBIENT          = "constant:0.15"
$env:DARNER_AMBIENT_ONCE     = "1"
$env:DARNER_AMBIENT_AIR      = "0"
$env:DARNER_AMBIENT_AIR_ROOM = "1"

& $exe run $title --execute --console series-s -- -skipToIIS 2>&1 | Tee-Object -FilePath $logFile
