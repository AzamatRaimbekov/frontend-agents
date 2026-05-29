# Template Project

## Purpose

`Template Project/` is a ready-to-copy frontend project starter. It contains
project-local skills, agent metadata, Codex rules, wiki scaffolding, and
frontend governance docs so a copied project starts through the same agent chain
every time.

## Entry Points

- `AGENTS.md`: Codex-readable rules and managed project-local skill chain.
- `AgentMD.md`: human-readable mirror of the skill chain.
- `README.md`: short usage guide.
- `agent-assets/`: bundled skills, agents, plugin metadata, references, and
  scripts.
- `docs/wiki/`: project documentation wiki scaffold.
- `docs/frontend/`: frontend UI governance memory.

## Behavior

- Codex should read `AGENTS.md` first when this folder is used as a project.
- Project work starts with `agent-assets/project-documentation-wiki/SKILL.md`.
- Frontend work routes through `agent-assets/frontend/skills/frontend-agent/SKILL.md`.
- Frontend initialization includes `agent-assets/frontend/skills/frontend-error-ux/SKILL.md`.
- React, routing, and Next.js work use the React 19 agent sub-skills.
- UI work uses the frontend-design skill and project extension.

## Dependencies

- Source bundle: `../agent-assets/`.
- Installer: `../tools/install-agent-assets.ps1`.
- Template verification: `../tools/test-template-project.ps1`.

## Verification

Run from the source `ai-tools` workspace:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\test-template-project.ps1
```

## Test Case Checklist

- Happy path: template contains `AGENTS.md`, `AgentMD.md`, `agent-assets/`,
  `docs/wiki/`, and `docs/frontend/`.
- Skill coverage: template contains all 8 bundled `SKILL.md` files.
- Agent coverage: template contains all 7 bundled `openai.yaml` files.
- Startup rules: `AGENTS.md` and `AgentMD.md` list every bundled skill path.
- Regression: generated installer output still matches template expectations.

## Wiki Links

- `../docs/wiki/workflows/frontend-project-bootstrap.md`
- `../docs/wiki/workflows/agent-assets-consolidation.md`

## Open Questions

- When copied into a real product repository, product-specific package files,
  tests, routes, and source folders should be added by that project's first
  implementation task.
