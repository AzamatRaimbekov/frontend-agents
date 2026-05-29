# Codex Project Rules

## Project Documentation Wiki

For every project task in this workspace:

- Use the `project-documentation-wiki` skill at the start of the task.
- If `docs/wiki/` does not exist, let the skill create the wiki scaffold before relying on project memory.
- If `docs/wiki/` exists, read `docs/wiki/index.md`, `docs/wiki/schema.md`, recent `docs/wiki/log.md`, and relevant local `FEATURE.md` files before planning or editing.
- When a prompt changes project behavior, architecture, setup, APIs, UI flows, data models, config, tests, or feature files, update the central wiki and affected local feature docs before calling the work complete.
- For feature folders such as `app/feature/CreateProduct/CreateProduct.tsx`, keep a nearby `FEATURE.md` with the feature's purpose, behavior, dependencies, UX notes, verification, wiki links, and open questions.
- If Jira or Confluence MCP tools are connected, use them as live sources for relevant tickets/pages and summarize them under `docs/wiki/sources/jira/` or `docs/wiki/sources/confluence/`.

## Project-Local Agent Bootstrap

When starting or onboarding a frontend project from this workspace:

- Run `powershell -NoProfile -ExecutionPolicy Bypass -File tools\install-agent-assets.ps1 -TargetProject <project-path>` from this repository.
- The installer must create the target project's local `agent-assets/`, `AGENTS.md`, `docs/wiki/`, and `docs/frontend/` starter memory.
- After installation, work inside the target project through its local skill files first, especially `agent-assets/project-documentation-wiki/SKILL.md`, `agent-assets/frontend/skills/frontend-agent/SKILL.md`, and `agent-assets/frontend/skills/frontend-error-ux/SKILL.md`.
- During frontend project initialization, run the local `frontend-error-ux` startup audit immediately and verify the project has a 404 page, a blocking error modal/dialog pattern, a crash fallback, and an offline screen-blocking overlay that says there is no internet connection when connectivity is lost.
- Keep new local skills, agents, and rule/reference files inside the target project's `agent-assets/` folder rather than relying only on global Codex or Claude skill folders.
- Re-run the installer to refresh a project-local copy after changing this repository's bundled agent assets.

## Test-First Development

For every new task that changes source code or product behavior:

- After the required project wiki startup check, use the `superpowers:test-driven-development` skill before editing production code.
- The first implementation artifact must be tests: write or update failing tests and explicit test cases before writing the code that makes them pass.
- Cover the change with full automated tests, E2E tests for the affected user/API flow, and a concrete test case checklist for happy paths, edge cases, validation/errors, permissions/security when relevant, and regressions.
- For frontend changes, write tests in JavaScript or TypeScript using the project's existing JS test stack when one exists.
- For backend changes, write tests in Python using the project's existing Python test stack when one exists.
- Run the new targeted tests before implementation and confirm they fail for the expected reason. Then write the minimal production code, rerun the targeted tests, and finish with the relevant broader suite.
- If the repository has no suitable test harness, add the smallest appropriate harness first. If adding a harness is not safe or possible, document the blocker and ask the user before changing production code.
- Keep the durable test case checklist in the nearest relevant `FEATURE.md`, `TESTCASES.md`, or wiki workflow/decision page when the task changes feature behavior.

## Frontend Design

For any task that creates, edits, redesigns, reviews, or visually verifies frontend UI, pages, components, layouts, CSS, animations, dashboards, landing pages, tools, or browser apps:

- Use the `frontend-design` skill before implementing UI work.
- Treat the local mirror at `agent-assets/frontend-design-plugin/skills/frontend-design/SKILL.md` as the project copy of the official Anthropic frontend-design skill.
- Also apply the local UI governance extension at `agent-assets/frontend-design-plugin/skills/frontend-design/PROJECT_EXTENSION.md`.
- If there is any doubt whether a task is frontend-related, assume it is and apply the frontend-design workflow.
- Treat frontend output as production UI, not a generic scaffold.
- Before coding, pick a clear visual direction that fits the product, audience, and workflow.
- Use distinctive typography, intentional color, polished spacing, responsive layout, and meaningful motion where appropriate.
- Avoid generic AI-looking UI, predictable purple gradients, default system-font-only layouts, and cookie-cutter cards.
- Prefer real UI implementation over landing-page filler unless the user explicitly asks for a landing page.
- After frontend implementation, run the local dev server when the project supports it and inspect the result in the browser.
- Verify desktop and mobile layouts when practical.
- Fix obvious visual issues, overflow, clipped text, broken spacing, and console errors before calling the work complete.

When the user says "front", "frontend", "UI", "interface", "page", "site", "app", "dashboard", "landing", "component", or asks to run/check the frontend, assume these rules apply.

## Frontend UI Governance

For every frontend task, maintain `docs/frontend/` as the project UI memory:

- Read `docs/frontend/README.md`, `docs/frontend/design-system.md`, `docs/frontend/components.md`, and `docs/frontend/screens.md` before making UI changes when practical.
- Reuse documented components, colors, typography, spacing, shadows, radii, motion, and breakpoints before adding new ones.
- Do not introduce new reusable UI components without updating `docs/frontend/components.md`.
- Do not introduce new colors, fonts, spacing scales, radii, shadows, motion patterns, or breakpoints without updating `docs/frontend/design-system.md`.
- Do not introduce or significantly change screens, routes, or major layouts without updating `docs/frontend/screens.md`.
- Record meaningful UI and design-system decisions in `docs/frontend/ui-decisions.md`.
- Use `docs/frontend/audit-checklist.md` before calling frontend work complete.

The agent should actively control and regulate UI consistency. If implementation and documentation disagree, update the docs or fix the implementation in the same task.

## Local Frontend Skill Mirror

The official Anthropic frontend-design plugin is mirrored into this repository at:

- `agent-assets/frontend-design-plugin/.claude-plugin/plugin.json`
- `agent-assets/frontend-design-plugin/README.md`
- `agent-assets/frontend-design-plugin/LICENSE`
- `agent-assets/frontend-design-plugin/skills/frontend-design/SKILL.md`
- `agent-assets/frontend-design-plugin/skills/frontend-design/PROJECT_EXTENSION.md`

When working in this repository, Codex should use the installed `frontend-design` skill from the active skill registry and cross-check the local mirror if the exact frontend-design rules need to be inspected.
