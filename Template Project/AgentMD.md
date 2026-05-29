# AgentMD

AGENTS.md is the Codex-readable source of truth for this template. This file is
a human-facing mirror so the startup chain is visible before copying the
template into a real project.

## Startup Chain

Every frontend task in a project created from this template must start through
the project-local skills in this order:

1. `agent-assets/project-documentation-wiki/SKILL.md`
2. `agent-assets/frontend/skills/frontend-agent/SKILL.md`
3. `agent-assets/frontend/skills/frontend-error-ux/SKILL.md`
4. `agent-assets/react-19-frontend-agent/skills/react-19-frontend-agent/SKILL.md`
5. `agent-assets/react-19-frontend-agent/skills/react-19-patterns/SKILL.md`
6. `agent-assets/react-19-frontend-agent/skills/typescript-react-routing/SKILL.md`
7. `agent-assets/react-19-frontend-agent/skills/nextjs-app-router-practices/SKILL.md`
8. `agent-assets/frontend-design-plugin/skills/frontend-design/SKILL.md`
9. `agent-assets/frontend-design-plugin/skills/frontend-design/PROJECT_EXTENSION.md`

## Required Project Flow

1. Run the local wiki initializer:

   ```powershell
   python agent-assets/project-documentation-wiki/scripts/init_project_wiki.py --project .
   ```

2. Read `docs/wiki/index.md`, `docs/wiki/schema.md`, recent
   `docs/wiki/log.md`, and relevant `FEATURE.md` files.
3. Use `frontend-agent` as the main frontend router skill.
4. Run the `frontend-error-ux` startup audit before UI implementation.
5. Use React 19, routing, and Next.js sub-skills when the task touches those
   areas.
6. Use the frontend-design skill and project extension for UI, design-system,
   screen, component, and visual QA work.
7. Keep `docs/wiki/`, `docs/frontend/`, and local `FEATURE.md` files current.

## Bundled Agent Metadata

OpenAI agent metadata is bundled next to the relevant skills:

- `agent-assets/project-documentation-wiki/agents/openai.yaml`
- `agent-assets/frontend/skills/frontend-agent/agents/openai.yaml`
- `agent-assets/frontend/skills/frontend-error-ux/agents/openai.yaml`
- `agent-assets/react-19-frontend-agent/skills/react-19-frontend-agent/agents/openai.yaml`
- `agent-assets/react-19-frontend-agent/skills/react-19-patterns/agents/openai.yaml`
- `agent-assets/react-19-frontend-agent/skills/typescript-react-routing/agents/openai.yaml`
- `agent-assets/react-19-frontend-agent/skills/nextjs-app-router-practices/agents/openai.yaml`
