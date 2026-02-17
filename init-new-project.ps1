param(
  [Parameter(Mandatory = $true)]
  [string]$TargetPath,

  [Parameter(Mandatory = $false)]
  [string]$ProjectName = "new-project"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $TargetPath)) {
  New-Item -ItemType Directory -Path $TargetPath | Out-Null
}

$sourceDir = Split-Path -Parent $MyInvocation.MyCommand.Path

Copy-Item "$sourceDir\AI_PROFILE.md" "$TargetPath\AI_PROFILE.md" -Force
Copy-Item "$sourceDir\AI_CONTEXT.template.md" "$TargetPath\AI_CONTEXT.md" -Force
Copy-Item "$sourceDir\.copilot-instructions.template.md" "$TargetPath\.copilot-instructions.md" -Force
Copy-Item "$sourceDir\FIRST_PROMPT_TEMPLATE.txt" "$TargetPath\FIRST_PROMPT.txt" -Force

# Placeholder 치환 (최소 기본값)
$contextPath = Join-Path $TargetPath "AI_CONTEXT.md"
$content = Get-Content $contextPath -Raw
$content = $content.Replace("{{PROJECT_NAME}}", $ProjectName)
$content = $content.Replace("{{PHASE}}", "Phase 1")
$content = $content.Replace("{{TARGET_DATE}}", "YYYY-MM-DD")
$content = $content.Replace("{{DEPLOYMENT_PLAN}}", "코드는 배포 가능 수준, 실제 배포는 선택")
$content = $content.Replace("{{GOAL_1}}", "핵심 기능 완성")
$content = $content.Replace("{{GOAL_2}}", "아키텍처/품질 기준 준수")
$content = $content.Replace("{{GOAL_3}}", "포트폴리오 증빙")
$content = $content.Replace("{{TARGET_ROLES}}", "Kotlin Backend Developer / Java Backend Developer")
$content = $content.Replace("{{PROOF_1}}", "문제 해결력")
$content = $content.Replace("{{PROOF_2}}", "구조적 설계")
$content = $content.Replace("{{PROOF_3}}", "검증 가능한 품질")
$content = $content.Replace("{{FRONTEND_STACK}}", "없음(백엔드 중심, 필요 시 최소 UI)")
$content = $content.Replace("{{BACKEND_STACK}}", "Kotlin + Spring Boot + Spring Data JPA")
$content = $content.Replace("{{DATA_INFRA_STACK}}", "MySQL / Redis / Kafka(optional)")
$content = $content.Replace("{{QUALITY_STACK}}", "JUnit5 / Testcontainers / lint / build")
$content = $content.Replace("{{API_PROVIDER}}", "spring")
$content = $content.Replace("{{API_BASE_URL}}", "http://localhost:8080")
Set-Content $contextPath $content -Encoding UTF8

Write-Host "✅ Starter pack initialized at: $TargetPath" -ForegroundColor Green
Write-Host "다음 순서:" -ForegroundColor Yellow
Write-Host "1) AI_CONTEXT.md 내용을 프로젝트에 맞게 수정" -ForegroundColor Yellow
Write-Host "2) Copilot/Chat 첫 프롬프트에 FIRST_PROMPT.txt 내용 사용" -ForegroundColor Yellow
