# Template Project

This folder is a ready-to-copy frontend project starter for Codex work. It
contains local skills, agent metadata, project rules, wiki memory, and frontend
governance docs.

## Use

Copy this folder to a new project location, then open that copied folder in
Codex. Codex should read `AGENTS.md` and route work through the project-local
skills in `agent-assets/`.

## Included

- `AGENTS.md`: Codex-readable project rules and skill startup chain.
- `AgentMD.md`: human-readable mirror of the same skill chain.
- `agent-assets/`: local skills, agents, references, and plugin packages.
- `agent-assets/claude-plugin-directory.config.json`: single-file catalog of
  Claude directory plugins, MCP capability hints, and skill capability hints.
- `agent-assets/claude-plugin-directory/plugins/`: physical package folders for
  every public Claude plugin directory entry.
- `agent-assets/superpowers/`: local Codex Superpowers plugin mirror for
  planning, TDD, debugging, review, and verification workflows.
- `agent-assets/ui-ux-pro-max/`, `agent-assets/code-reviewer/`, and
  `agent-assets/backend-patterns/`: imported standalone skills for UI/UX
  design intelligence, code review, and backend/API architecture patterns.
- `agent-assets/backend/`: local backend engineering skill pack synthesized
  from SkillsMP backend sources, including Go/Golang, FastAPI, and Django/DRF.
- `agent-assets/code-review-graph/`: local test bundle for the Code Review
  Graph MCP server, hooks, Python package, tests, docs, and review skills.
- `docs/wiki/`: project wiki scaffold.
- `docs/frontend/`: frontend design-system, component, screen, decision, and
  audit memory.

## Verify

From the source `ai-tools` workspace:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\test-template-project.ps1
```
