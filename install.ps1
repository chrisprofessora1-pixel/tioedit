param(
    [string]$RepoDir = $PSScriptRoot
)

$ErrorActionPreference = "Stop"

Write-Host "Tio Edit: instalando o agente."

$agentsDir = Join-Path $HOME ".config\opencode\agents"
New-Item -ItemType Directory -Force -Path $agentsDir | Out-Null

$destino = Join-Path $agentsDir "tioedit.md"
if (Test-Path $destino) {
    $bkp = "$destino.bak.$(Get-Date -Format yyyyMMddHHmmss)"
    Copy-Item $destino $bkp
    Write-Host "Copia do agente que ja existia: $bkp"
}

Copy-Item (Join-Path $RepoDir "opencode\agents\tioedit.md") $destino -Force
Write-Host "Agente instalado em $destino"

function Tem($cmd) {
    $null -ne (Get-Command $cmd -ErrorAction SilentlyContinue)
}

Write-Host ""
Write-Host "Conferindo o que o agente usa:"

if (Tem python3) { Write-Host "  ok     python3" } elseif (Tem python) { Write-Host "  ok     python" } else { Write-Host "  falta  python3" }
if (Tem ffmpeg) { Write-Host "  ok     ffmpeg" } else { Write-Host "  falta  ffmpeg" }
if (Tem uv) { Write-Host "  ok     uv" } else { Write-Host "  falta  uv (powershell -ExecutionPolicy ByPass -c `"irm https://astral.sh/uv/install.ps1 | iex`")" }

$nodeOk = $false
if (Tem node) {
    $major = (& node -p "Number(process.versions.node.split('.')[0])") 2>$null
    if ($major -and [int]$major -ge 22) { $nodeOk = $true }
}
if ($nodeOk) { Write-Host "  ok     node 22+" } else { Write-Host "  falta  node 22 ou mais novo" }

$skill = Join-Path $HOME ".agents\skills\editor-video"
if (Test-Path $skill) { Write-Host "  ok     skill editor-video" } else { Write-Host "  falta  skill editor-video em ~\.agents\skills\editor-video" }

$motion = Join-Path $HOME ".editor-video\motion-pro"
if (Test-Path $motion) { Write-Host "  ok     Motion Pro" } else { Write-Host "  falta  Motion Pro em ~\.editor-video\motion-pro" }

Write-Host ""
Write-Host "O que apareceu como falta esta explicado no README."
Write-Host "Sem a skill editor-video e o Motion Pro o agente abre, mas nao renderiza."
Write-Host ""
Write-Host "Pronto. Reinicie o OpenCode e digite tioedit."
