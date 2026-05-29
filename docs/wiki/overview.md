---
type: overview
status: current
updated: 2026-05-28
sources:
  - AGENTS.md
  - Template Project/AGENTS.md
  - tools/install-agent-assets.ps1
  - agent-assets/frontend/skills/frontend-error-ux/SKILL.md
  - agent-assets/frontend-design-plugin/skills/frontend-design/SKILL.md
  - agent-assets/project-documentation-wiki/SKILL.md
  - agent-assets/react-19-frontend-agent/skills/react-19-frontend-agent/SKILL.md
tags:
  - project-docs
  - wiki/overview
---

# ai-tools Overview

## Purpose

`ai-tools` is a local workspace for Codex/Claude agent tooling, skills, and project governance. It contains project-level agent rules, frontend-design governance docs, demo assets, and a consolidated `agent-assets/` folder for local skill/plugin packages.

## Main Systems

- [[schema]] defines how this LLM Wiki is maintained.
- [[project-documentation-wiki-skill]] records the new living documentation skill and its runtime expectations.
- [[project-documentation-wiki-required]] records the decision to require documentation checks for project tasks in this workspace.
- `agent-assets/` is the canonical folder for local skills, agent configs, and rule/reference files.
- `tools/install-agent-assets.ps1` installs the complete local agent bundle into another frontend project.
- `Template Project/` is a ready-to-copy frontend starter with local skills,
  agents, `AGENTS.md`, `AgentMD.md`, `docs/wiki/`, and `docs/frontend/`.
- `agent-assets/project-documentation-wiki/` contains the project-local documentation wiki skill for target projects.
- `agent-assets/frontend-design-plugin/` mirrors the frontend-design skill and its local project extension.
- `agent-assets/react-19-frontend-agent/` contains local React 19 frontend skills and plugin metadata.
- `agent-assets/frontend/` contains the Codex-first frontend plugin with the project `frontend-agent` and `frontend-error-ux` skills plus bundled architecture references.
- `docs/frontend/` stores frontend UI governance memory.

## Current Documentation Rule

Every project task should use `project-documentation-wiki` at startup, read this wiki before planning, and update central wiki pages plus local `FEATURE.md` docs after project-changing prompts.
