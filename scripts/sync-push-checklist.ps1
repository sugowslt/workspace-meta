param(
  [string]$RootPath = "C:\backendgo"
)

$ErrorActionPreference = "Stop"
Set-Location $RootPath

Write-Host "[Checklist] Push order for multi-repo workspace" -ForegroundColor Yellow
Write-Host "1) Push changed submodule repos first (project1/project2/project3/workspace-meta)"
Write-Host "2) Then push backendgo super repo (submodule pointer updates)"
Write-Host ""
Write-Host "Current submodule status:" -ForegroundColor Cyan
git submodule foreach 'echo "--- $name ---"; git status --short'

Write-Host ""
Write-Host "Super repo status:" -ForegroundColor Cyan
git status --short

Write-Host "✅ Verify above before pushing" -ForegroundColor Green
