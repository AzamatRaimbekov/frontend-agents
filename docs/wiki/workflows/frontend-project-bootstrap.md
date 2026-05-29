---
type: workflow
status: current
updated: 2026-05-28
sources:
  - ../../AGENTS.md
  - ../../Template Project/AGENTS.md
  - ../../Template Project/AgentMD.md
  - ../../tools/install-agent-assets.ps1
  - ../../tools/test-install-agent-assets.ps1
  - ../../tools/test-template-project.ps1
  - ../../agent-assets/frontend/skills/frontend-agent/SKILL.md
  - ../../agent-assets/frontend/skills/frontend-error-ux/SKILL.md
tags:
  - project-docs
  - wiki/workflow
  - frontend
  - bootstrap
---

# Frontend Project Bootstrap

## Purpose

New or onboarded frontend projects should receive local copies of this
workspace's skills, agents, and governance docs so Codex can operate from
project-local instructions instead of only global skill installs.

## Command

Run from the source `ai-tools` workspace:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\install-agent-assets.ps1 -TargetProject <project-path>
```

## What It Creates

- `agent-assets/` with documentation wiki, frontend agent, frontend-design, and
  React 19 agent skills, including the `frontend-error-ux` startup audit.
- `AGENTS.md` with a managed `PROJECT-LOCAL-AGENT-ASSETS` block.
- `docs/wiki/` initialized by the target project's own
  `agent-assets/project-documentation-wiki/scripts/init_project_wiki.py`.
- `docs/frontend/` starter UI governance docs copied without overwriting
  existing files.

## Template Folder

`Template Project/` is a prebuilt target project created from the same bundle.
It includes `AGENTS.md`, `AgentMD.md`, all project-local skills and agents,
`docs/wiki/`, and `docs/frontend/`. Copy it when a new project should start
from a ready folder instead of running the installer against an existing path.

## Startup Chain In Target Projects

1. `agent-assets/project-documentation-wiki/SKILL.md`
2. `agent-assets/frontend/skills/frontend-agent/SKILL.md`
3. `agent-assets/frontend/skills/frontend-error-ux/SKILL.md` to verify the
   404 page, blocking error modal/dialog, crash fallback, and offline
   no-internet screen blocker.
4. `agent-assets/react-19-frontend-agent/skills/react-19-frontend-agent/SKILL.md`
5. React/routing/Next.js sub-skills as needed.
6. `agent-assets/frontend-design-plugin/skills/frontend-design/SKILL.md` and
   `PROJECT_EXTENSION.md` for UI work.

## Verification

`tools/test-install-agent-assets.ps1` creates a temporary target project, runs
the installer, and verifies local skill/agent counts plus `AGENTS.md`,
`docs/wiki/`, and `docs/frontend/` outputs. `tools/test-template-project.ps1`
verifies the checked-in `Template Project/` folder.
