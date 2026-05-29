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
- `docs/wiki/`: project wiki scaffold.
- `docs/frontend/`: frontend design-system, component, screen, decision, and
  audit memory.

## Verify

From the source `ai-tools` workspace:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\test-template-project.ps1
```
