param(
  [Parameter(Mandatory = $true)]
  [string]$TargetProject,

  [string]$SourceProject = ''
)

$ErrorActionPreference = 'Stop'

function Resolve-Directory {
  param(
    [string]$Path,
    [switch]$Create
  )

  if ($Create -and -not (Test-Path -LiteralPath $Path -PathType Container)) {
    New-Item -ItemType Directory -Path $Path | Out-Null
  }

  return (Resolve-Path -LiteralPath $Path).Path
}

function Copy-DirectoryContents {
  param(
    [string]$Source,
    [string]$Destination,
    [switch]$NoOverwriteFiles
  )

  if (-not (Test-Path -LiteralPath $Source -PathType Container)) {
    throw "Missing source directory: $Source"
  }

  if (-not (Test-Path -LiteralPath $Destination -PathType Container)) {
    New-Item -ItemType Directory -Path $Destination | Out-Null
  }

  Get-ChildItem -LiteralPath $Source -Force | ForEach-Object {
    $targetPath = Join-Path $Destination $_.Name
    if ($_.PSIsContainer) {
      Copy-DirectoryContents -Source $_.FullName -Destination $targetPath -NoOverwriteFiles:$NoOverwriteFiles
      return
    }

    if ($NoOverwriteFiles -and (Test-Path -LiteralPath $targetPath -PathType Leaf)) {
      return
    }

    Copy-Item -LiteralPath $_.FullName -Destination $targetPath -Force
  }
}

function Upsert-ManagedBlock {
  param(
    [string]$FilePath,
    [string]$BlockId,
    [string]$BlockContent
  )

  $begin = "<!-- BEGIN $BlockId -->"
  $end = "<!-- END $BlockId -->"
  $block = $begin + [Environment]::NewLine + $BlockContent.Trim() + [Environment]::NewLine + $end

  if (Test-Path -LiteralPath $FilePath -PathType Leaf) {
    $content = Get-Content -LiteralPath $FilePath -Raw
    $pattern = [regex]::Escape($begin) + '(?s).*?' + [regex]::Escape($end)
    if ([regex]::IsMatch($content, $pattern)) {
      $updated = [regex]::Replace($content, $pattern, [System.Text.RegularExpressions.MatchEvaluator]{ param($m) $block })
    } else {
      $updated = $content.TrimEnd() + [Environment]::NewLine + [Environment]::NewLine + $block + [Environment]::NewLine
    }
  } else {
    $updated = "# Codex Project Rules" + [Environment]::NewLine + [Environment]::NewLine + $block + [Environment]::NewLine
  }

  Set-Content -LiteralPath $FilePath -Value $updated -NoNewline
}

if ([string]::IsNullOrWhiteSpace($SourceProject)) {
  $SourceProject = Join-Path $PSScriptRoot '..'
}

$sourceRoot = Resolve-Directory -Path $SourceProject
$targetRoot = Resolve-Directory -Path $TargetProject -Create

$sourceAgentAssets = Join-Path $sourceRoot 'agent-assets'
$targetAgentAssets = Join-Path $targetRoot 'agent-assets'
$sourceFrontendDocs = Join-Path $sourceRoot 'docs\frontend'
$targetFrontendDocs = Join-Path $targetRoot 'docs\frontend'

if (-not (Test-Path -LiteralPath $sourceAgentAssets -PathType Container)) {
  throw "Source project is missing agent-assets: $sourceAgentAssets"
}

Copy-DirectoryContents -Source $sourceAgentAssets -Destination $targetAgentAssets
Copy-DirectoryContents -Source $sourceFrontendDocs -Destination $targetFrontendDocs -NoOverwriteFiles

$localWikiScript = Join-Path $targetRoot 'agent-assets\project-documentation-wiki\scripts\init_project_wiki.py'
if (Test-Path -LiteralPath $localWikiScript -PathType Leaf) {
  python $localWikiScript --project $targetRoot
  if ($LASTEXITCODE -ne 0) {
    throw "Project wiki initialization failed for $targetRoot"
  }
} else {
  throw "Missing project-local wiki init script: $localWikiScript"
}

$agentsBlock = @'
## Project-Local Agent Assets

This project uses local agent assets from `agent-assets/`. Prefer these local skill files and bundled references before global or external instructions when working in this repository.

### Frontend Project Startup

For every frontend project task:

1. Read `agent-assets/project-documentation-wiki/SKILL.md`, run `python agent-assets/project-documentation-wiki/scripts/init_project_wiki.py --project .`, then read `docs/wiki/index.md`, `docs/wiki/schema.md`, recent `docs/wiki/log.md`, and relevant `FEATURE.md` files.
2. Read `agent-assets/frontend/skills/frontend-agent/SKILL.md` as the main frontend router skill.
3. Immediately read `agent-assets/frontend/skills/frontend-error-ux/SKILL.md` and run its startup audit for the 404 page, error modal, and offline screen-blocking overlay, plus crash fallback. The project must show a no-internet state when connectivity is lost.
4. For React work, read `agent-assets/react-19-frontend-agent/skills/react-19-frontend-agent/SKILL.md` and its required sub-skills when routing, React patterns, or Next.js behavior is involved.
5. For UI or visual work, read `agent-assets/frontend-design-plugin/skills/frontend-design/SKILL.md` and `agent-assets/frontend-design-plugin/skills/frontend-design/PROJECT_EXTENSION.md`.
6. Reuse project-local references from each skill's `references/` folder before adding new architecture, UI, or documentation rules.

### Test-First Development

Before changing source code or product behavior, write or update the smallest failing automated test first, run it to confirm the expected failure, implement the change, rerun the targeted test, then run the relevant broader checks.

### Documentation And UI Memory

- Keep `docs/wiki/` current for project architecture, workflows, decisions, sources, concepts, and feature behavior.
- Keep `docs/frontend/` current for design-system values, components, screens, and UI decisions.
- Add or update nearby `FEATURE.md` files for durable feature, module, route, UI, API, or workflow changes.

### Bundled Skills And Agents

- `agent-assets/project-documentation-wiki/SKILL.md`
- `agent-assets/frontend/skills/frontend-agent/SKILL.md`
- `agent-assets/frontend/skills/frontend-error-ux/SKILL.md`
- `agent-assets/frontend-design-plugin/skills/frontend-design/SKILL.md`
- `agent-assets/react-19-frontend-agent/skills/react-19-frontend-agent/SKILL.md`
- `agent-assets/react-19-frontend-agent/skills/react-19-patterns/SKILL.md`
- `agent-assets/react-19-frontend-agent/skills/typescript-react-routing/SKILL.md`
- `agent-assets/react-19-frontend-agent/skills/nextjs-app-router-practices/SKILL.md`
'@

Upsert-ManagedBlock -FilePath (Join-Path $targetRoot 'AGENTS.md') -BlockId 'PROJECT-LOCAL-AGENT-ASSETS' -BlockContent $agentsBlock

$skillCount = (Get-ChildItem -LiteralPath $targetAgentAssets -Recurse -Filter 'SKILL.md').Count
$agentCount = (Get-ChildItem -LiteralPath $targetAgentAssets -Recurse -Filter 'openai.yaml').Count

Write-Host "Installed project-local agent assets."
Write-Host "Target: $targetRoot"
Write-Host "Skills: $skillCount"
Write-Host "Agents: $agentCount"
