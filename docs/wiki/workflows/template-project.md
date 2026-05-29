---
type: workflow
status: current
updated: 2026-05-29
sources:
  - ../../Template Project/AGENTS.md
  - ../../Template Project/AgentMD.md
  - ../../Template Project/FEATURE.md
  - ../../tools/test-template-project.ps1
tags:
  - project-docs
  - wiki/workflow
  - template
  - frontend
---

# Template Project

## Purpose

`Template Project/` is the ready-to-copy project starter for frontend work. It
contains the same local skills and agents as `agent-assets/`, plus a
Codex-readable `AGENTS.md`, a human-facing `AgentMD.md`, wiki scaffolding, and
frontend governance docs.

## Contents

- `AGENTS.md`: Codex startup rules and managed local skill chain.
- `AgentMD.md`: visible mirror of the same skill chain.
- `agent-assets/`: all bundled local skills, agents, references, and scripts.
- `docs/wiki/`: initialized LLM wiki scaffold.
- `docs/frontend/`: UI governance docs.
- `FEATURE.md`: local feature documentation for the template itself.

## Skill Chain

Template projects route work through:

1. `project-documentation-wiki`
2. `frontend-agent`
3. `frontend-error-ux`
4. `react-19-frontend-agent`
5. React/routing/Next.js sub-skills as needed
6. `frontend-design` plus `PROJECT_EXTENSION.md` for UI work

## Verification

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\test-template-project.ps1
```

The test verifies `Template Project/` exists, both agent instruction files
contain every bundled skill path, the wiki/frontend docs exist, and the template
contains at least 8 skills and 7 agent metadata files.
