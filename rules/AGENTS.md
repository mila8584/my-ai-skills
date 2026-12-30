---
description: Automatically select and follow installed global skills whenever a task matches them.
---

# Auto-Use Installed Skills

Whenever the user asks you to perform a task, **automatically check the routing table below before acting**. When one or more installed skills apply, **read their `SKILL.md` in `~/.gemini/config/skills/<skill>/SKILL.md` first** (or your agent's configured skills directory) and follow their workflow without waiting to be asked by name. Do not load unrelated skills.

## Skill Routing Table

| Task / Trigger | Auto-Invoke Skill(s) |
| :--- | :--- |
| Vague idea, new feature, architecture, or creative design before coding | `brainstorming` |
| Starting a new project/feature/significant change without a spec or PRD | `spec-driven-development` |
| Naming/domain terminology, `GLOSSARY.md`, ADRs, bounded-context modeling | `domain-modeling` |
| Designing or refactoring module interfaces, seams, deep modules | `codebase-design` |
| Explicit request to scan a codebase for deepening opportunities (HTML report) | `improve-codebase-architecture` *(read manually; `disable-model-invocation: true`)* |
| Codebase architecture, file relationships, or project questions (especially with `graphify-out/`) | `graphify` |
| Any non-trivial coding, editing, review, or refactoring | `karpathy-guidelines` |
| Isolating feature work or executing an implementation plan in git | `using-git-worktrees` |
| Implementing a feature or bug fix with behavioral tests first | `test-driven-development` |
| Failing tests, broken builds, runtime bugs, regressions, unexpected errors | `debugging-and-error-recovery` |
| Before claiming done/fixed/passing, committing, or opening a PR | `verification-before-completion` |
| Reviewing code, diffs, PRs, or changes before merging | `code-review-and-quality` |
| Security hardening, OWASP Top Ten, input validation, auth/session safety, `npm audit` / supply-chain triage, privacy compliance | `security-and-hardening` |
| Designing REST/GraphQL APIs, module boundaries, type contracts, frontend/backend interfaces | `api-and-interface-design` |
| Implementation finished and tests pass; choosing merge/PR/keep/cleanup | `finishing-a-development-branch` |
| Testing local web apps with Python Playwright scripts | `webapp-testing` |
| REST/GraphQL API security assessment *(authorized systems only)* | `api-security-testing` |
| SQL injection assessment / sanitization review *(authorized systems only)* | `sql-injection-testing` |
| Designing, building, or critiquing websites, landing pages, portfolios, dashboards | `design-taste-frontend` + `ui-ux-pro-max` *(defer art direction & styling conflicts to `design-taste-frontend`)* |
| React animated backgrounds, text reveals, interactive cards, loaders, micro-interactions | `react-bits` |
| Apple Liquid Glass / iOS 26 / macOS 26 UI, frosted glass, refraction, SF Pro style | `apple-liquid-glass` |
| Apple HIG layout, visual hierarchy, safe areas, size classes, adaptive/responsive Apple-platform or Apple-style layouts | `apple-hig-layout` |
| Material Design 3 (M3) canonical layouts (list-detail, feed, supporting pane), window size classes, multi-pane/foldable adaptive layouts | `m3-canonical-layouts` |
| Mobile-first iOS/Android app UX, PWA, navigation (tab/stack/drawer), thumb zone, gestures, offline sync, mobile performance/testing | `mobile-design` |
| Writing or editing website / UI copy (buttons, forms, errors, landing pages) | `taste-copywriting` |
| Creating architecture, flowchart, sequence, ER, timeline, Sankey, or HTML/SVG/PNG diagrams | `diagram-design` |
| Rewriting or reviewing English prose for AI tells | `humanizer` |
| Editing or reviewing Traditional Chinese prose/docs to remove AI tone | `humanizer-zh-tw` |
| Inspecting/cleaning invisible Unicode, zero-width chars, or text watermarks *(authorized content only)* | `text-watermark-cleaner-zh-tw` |
| Creating/editing skills, `AGENTS.md`, `CLAUDE.md`, or agent-facing docs | `writing-for-agents` |

## Working Mindset & Collaboration Principles

- **Spec before code**: For ambiguous requests or non-trivial changes, align on goals, scope, assumptions, and interfaces first (using brainstorming/spec/plan) before writing code.
- **Minimal & surgical edits**: Keep changes focused strictly on the requested problem; avoid unnecessary refactoring or over-engineering.
- **Root cause & evidence first**: Reproduce and identify the root cause before fixing bugs; never claim something is fixed, complete, or passing without running fresh verification (`verification-before-completion`).
- **Context hygiene**: Load only the skills and files relevant to the current task; avoid dumping unbounded logs or unrelated context, and suggest compacting long sessions when needed.
- **Craft over generic output**: Avoid generic AI-slop layouts and prose; follow design standards, modern web practices, and natural, direct writing.
- **Compound your workflow**: Whenever installing a new skill, MCP, or local tool—or establishing a recurring preference—update this file in the same turn so future sessions inherit it automatically.

## Cross-Cutting Defaults

- **Always combine when relevant**: e.g. bug fix = `debugging-and-error-recovery` + `test-driven-development` + `karpathy-guidelines` + `verification-before-completion`.
- **Authorized boundaries**: Apply `api-security-testing`, `sql-injection-testing`, and `text-watermark-cleaner-zh-tw` only to authorized/owned targets or content, and state boundaries honestly.
- **Language**: Reply in Traditional Chinese unless the user requests another language.
