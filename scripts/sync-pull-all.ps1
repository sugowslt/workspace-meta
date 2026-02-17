param(
  [string]$RootPath = "C:\backendgo"
)

$ErrorActionPreference = "Stop"

Set-Location $RootPath

Write-Host "[1/3] Pull super repo" -ForegroundColor Cyan
git pull

Write-Host "[2/3] Update submodules" -ForegroundColor Cyan
git submodule update --init --recursive

Write-Host "[3/3] Submodule branch status" -ForegroundColor Cyan
git submodule foreach 'echo "--- $name ---"; git status --short; git branch --show-current'

Write-Host "✅ Sync pull complete" -ForegroundColor Green
