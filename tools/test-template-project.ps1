param(
  [string]$ProjectRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
)

$ErrorActionPreference = 'Stop'

function Assert-PathExists {
  param(
    [string]$Root,
    [string]$RelativePath,
    [string]$Kind = 'Any'
  )

  $fullPath = Join-Path $Root $RelativePath
  if ($Kind -eq 'Directory') {
    if (-not (Test-Path -LiteralPath $fullPath -PathType Container)) {
      throw "Missing directory: $RelativePath"
    }
    return
  }

  if ($Kind -eq 'File') {
    if (-not (Test-Path -LiteralPath $fullPath -PathType Leaf)) {
      throw "Missing file: $RelativePath"
    }
    return
  }

  if (-not (Test-Path -LiteralPath $fullPath)) {
    throw "Missing path: $RelativePath"
  }
}

function Assert-FileContains {
  param(
    [string]$Root,
    [string]$RelativePath,
    [string]$Expected
  )

  $fullPath = Join-Path $Root $RelativePath
  $content = Get-Content -LiteralPath $fullPath -Raw
  if (-not $content.Contains($Expected)) {
    throw "Expected $RelativePath to contain: $Expected"
  }
}

$templateRoot = Join-Path $ProjectRoot 'Template Project'

Assert-PathExists -Root $ProjectRoot -RelativePath 'Template Project' -Kind 'Directory'
Assert-PathExists -Root $templateRoot -RelativePath 'AGENTS.md' -Kind 'File'
Assert-PathExists -Root $templateRoot -RelativePath 'AgentMD.md' -Kind 'File'
Assert-PathExists -Root $templateRoot -RelativePath 'FEATURE.md' -Kind 'File'
Assert-PathExists -Root $templateRoot -RelativePath 'README.md' -Kind 'File'
Assert-PathExists -Root $templateRoot -RelativePath 'agent-assets' -Kind 'Directory'
Assert-PathExists -Root $templateRoot -RelativePath 'docs\wiki\index.md' -Kind 'File'
Assert-PathExists -Root $templateRoot -RelativePath 'docs\frontend\README.md' -Kind 'File'
Assert-PathExists -Root $templateRoot -RelativePath 'docs\frontend\audit-checklist.md' -Kind 'File'

$requiredSkills = @(
  'agent-assets\project-documentation-wiki\SKILL.md',
  'agent-assets\frontend\skills\frontend-agent\SKILL.md',
  'agent-assets\frontend\skills\frontend-error-ux\SKILL.md',
  'agent-assets\frontend-design-plugin\skills\frontend-design\SKILL.md',
  'agent-assets\react-19-frontend-agent\skills\react-19-frontend-agent\SKILL.md',
  'agent-assets\react-19-frontend-agent\skills\react-19-patterns\SKILL.md',
  'agent-assets\react-19-frontend-agent\skills\typescript-react-routing\SKILL.md',
  'agent-assets\react-19-frontend-agent\skills\nextjs-app-router-practices\SKILL.md'
)

foreach ($skill in $requiredSkills) {
  Assert-PathExists -Root $templateRoot -RelativePath $skill -Kind 'File'
  Assert-FileContains -Root $templateRoot -RelativePath 'AGENTS.md' -Expected ($skill -replace '\\', '/')
  Assert-FileContains -Root $templateRoot -RelativePath 'AgentMD.md' -Expected ($skill -replace '\\', '/')
}

Assert-FileContains -Root $templateRoot -RelativePath 'AGENTS.md' -Expected 'PROJECT-LOCAL-AGENT-ASSETS'
Assert-FileContains -Root $templateRoot -RelativePath 'AGENTS.md' -Expected 'Frontend Project Startup'
Assert-FileContains -Root $templateRoot -RelativePath 'AGENTS.md' -Expected 'Test-First Development'
Assert-FileContains -Root $templateRoot -RelativePath 'AGENTS.md' -Expected 'frontend-error-ux'
Assert-FileContains -Root $templateRoot -RelativePath 'AgentMD.md' -Expected 'AGENTS.md is the Codex-readable source of truth'

$skillCount = (Get-ChildItem -LiteralPath (Join-Path $templateRoot 'agent-assets') -Recurse -Filter 'SKILL.md').Count
$agentCount = (Get-ChildItem -LiteralPath (Join-Path $templateRoot 'agent-assets') -Recurse -Filter 'openai.yaml').Count

if ($skillCount -lt 8) {
  throw "Expected at least 8 template skills, found $skillCount"
}

if ($agentCount -lt 7) {
  throw "Expected at least 7 template agent files, found $agentCount"
}

Write-Host "Template Project verification passed."
Write-Host "Template: $templateRoot"
Write-Host "Skills: $skillCount"
Write-Host "Agents: $agentCount"
