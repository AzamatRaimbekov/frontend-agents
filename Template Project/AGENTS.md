# Codex Project Rules

<!-- BEGIN PROJECT-LOCAL-AGENT-ASSETS -->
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
<!-- END PROJECT-LOCAL-AGENT-ASSETS -->
