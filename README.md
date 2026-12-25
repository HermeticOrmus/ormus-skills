<p align="center">
  <img src="https://ormus.solutions/mascot/pixellab_liquid_to_braces.gif" alt="Ormus Skills" width="128" style="image-rendering: pixelated;" />
</p>

<h1 align="center">Ormus Skills</h1>

<p align="center">
  <em>One Claude Code marketplace for 39 plugins of skills, each one in its own repository.</em>
</p>

<p align="center">
  <a href="https://github.com/HermeticOrmus/ormus-skills/stargazers"><img src="https://img.shields.io/github/stars/HermeticOrmus/ormus-skills?style=flat-square&color=aa8142" alt="Stars" /></a>
  <a href="https://github.com/HermeticOrmus/ormus-skills/blob/main/LICENSE"><img src="https://img.shields.io/github/license/HermeticOrmus/ormus-skills?style=flat-square&color=aa8142" alt="License" /></a>
  <a href="https://github.com/HermeticOrmus/ormus-skills/commits"><img src="https://img.shields.io/github/last-commit/HermeticOrmus/ormus-skills?style=flat-square&color=aa8142" alt="Last Commit" /></a>
  <img src="https://img.shields.io/badge/Claude_Code-aa8142?style=flat-square&logo=anthropic&logoColor=white" alt="Claude Code" />
</p>

---

## What it is

This repository holds no skills. It holds one file, [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json), that lists 39 plugins and the GitHub repository each one comes from. Add the marketplace once, then install any plugin by name. Claude Code fetches a plugin from its own repository when you install it.

## Install

```bash
claude plugin marketplace add HermeticOrmus/ormus-skills
claude plugin install tdd@ormus-skills
```

The first line adds the marketplace. The second installs one plugin: put any name from the table before `@ormus-skills`.

A plugin's skills load on demand under the plugin's name. `tdd` gives the skill `tdd:tdd`, and `learning-skills` gives five, such as `learning-skills:learning-roadmap`. To see what an installed plugin holds:

```bash
claude plugin details tdd
```

## Plugins

| Plugin | What it does | Repository |
|---|---|---|
| `auto-docs` | Generates and maintains project documentation from the code: README, API reference, architecture notes, setup docs. Re-runnable to keep docs in sync after refactors. | [HermeticOrmus/auto-docs-skills](https://github.com/HermeticOrmus/auto-docs-skills) |
| `automate` | Turn a repetitive task into a reliable automation script: scope the task, pick the simplest tool, implement the smallest version, add error handling and idempotency, dry-run then schedule. | [HermeticOrmus/automate-skills](https://github.com/HermeticOrmus/automate-skills) |
| `calcinate` | Calcination, Stage 1 of the Magnum Opus: burn project bloat to reveal essence. Declare three-layer intent, run four parallel scans, remove item by item with verify and git revert. | [HermeticOrmus/calcinate-skills](https://github.com/HermeticOrmus/calcinate-skills) |
| `code-comprehension-skills` | One skill for understanding an unfamiliar codebase: purpose and entry points, directory map, one traced flow, core abstractions | [HermeticOrmus/code-comprehension-skills](https://github.com/HermeticOrmus/code-comprehension-skills) |
| `code-review-skills` | Domain-aware code review: classify the change (algorithm, API, security, data, UI, infrastructure), then review for the failure modes that domain has. | [HermeticOrmus/code-review-skills](https://github.com/HermeticOrmus/code-review-skills) |
| `commit-standard-skills` | Disciplined git commit messages following the Ormus Commit Standard (OCS) v1.0: type(scope) structure, imperative subject, no emoji, no AI footers, atomicity rules. | [HermeticOrmus/commit-standard-skills](https://github.com/HermeticOrmus/commit-standard-skills) |
| `dx-audit-skills` | Audits developer experience in a codebase (README, setup, scripts, contributing guide, env docs, error messages, tooling), scores onboarding friction, and reports findings or applies fixes. | [HermeticOrmus/dx-audit-skills](https://github.com/HermeticOrmus/dx-audit-skills) |
| `git-workflow` | A git workflow for reviewable changes: start from fresh main, branch with intent, commit in logical units, write conventional-commit messages, push, and open a reviewable PR. | [HermeticOrmus/git-workflow-skills](https://github.com/HermeticOrmus/git-workflow-skills) |
| `hermetic-laws-skills` | One skill that applies the seven Hermetic Principles to software engineering decisions | [HermeticOrmus/hermetic-laws-skills](https://github.com/HermeticOrmus/hermetic-laws-skills) |
| `hypothesis-debugging` | Hypothesis-driven debugging protocol: reproduce, isolate, hypothesize, test, fix, document. Find the root cause, not a workaround. | [HermeticOrmus/hypothesis-debugging-skills](https://github.com/HermeticOrmus/hypothesis-debugging-skills) |
| `learning-skills` | Five skills for learning any technology: roadmap, explain, practice, cheatsheet, compare | [HermeticOrmus/learning-skills](https://github.com/HermeticOrmus/learning-skills) |
| `linux-sysadmin-skills` | Five Linux system administration workflows as skills: security, performance, diagnose, monitor, maintain | [HermeticOrmus/linux-sysadmin-skills](https://github.com/HermeticOrmus/linux-sysadmin-skills) |
| `magnum-opus-skills` | One skill for the seven-stage Magnum Opus workflow: calcination, dissolution, separation, conjunction, fermentation, distillation, coagulation | [HermeticOrmus/magnum-opus-skills](https://github.com/HermeticOrmus/magnum-opus-skills) |
| `markdown-discipline` | Markdown writing discipline that strips AI tells: no em dashes, no marketing fluff, no emoji bullets, sentence case headings. | [HermeticOrmus/markdown-discipline-skills](https://github.com/HermeticOrmus/markdown-discipline-skills) |
| `mars` | Production-readiness audit for the five mortal sins of vibe-coded MVPs: data model drift, happy path delusion, observability void, unit economics buried in code, environment confusion. Rates findings by severity and returns a verdict. | [HermeticOrmus/mars-skills](https://github.com/HermeticOrmus/mars-skills) |
| `md-overhaul-skills` | Audit the Claude Code memory layer: measure CLAUDE.md and MEMORY.md against the documented caps, find sync conflicts, identify gaps tier by tier. | [HermeticOrmus/claude-md-overhaul-skills](https://github.com/HermeticOrmus/claude-md-overhaul-skills) |
| `mem-search-skills` | One skill for searching claude-mem's cross-session memory: search, filter, then fetch | [HermeticOrmus/mem-search-skills](https://github.com/HermeticOrmus/mem-search-skills) |
| `naming` | Product naming methodology: mine the brand's existing vocabulary first, converge through register pivots, scale to suite architecture when the scope expands. | [HermeticOrmus/naming-skills](https://github.com/HermeticOrmus/naming-skills) |
| `ormus-absorb` | Distill what a Claude session taught you into persistent memory. The learning ritual. | [Ormus-Solutions/ormus-absorb](https://github.com/Ormus-Solutions/ormus-absorb) |
| `ormus-agent-ops` | Operator's playbook for autonomous coding agents: status, triage, ops, inspect, sweep, clean, evolve. 7 composable Claude Code skills. | [Ormus-Solutions/ormus-agent-ops](https://github.com/Ormus-Solutions/ormus-agent-ops) |
| `ormus-explore` | Token-optimized structural code search using tree-sitter AST parsing. | [Ormus-Solutions/ormus-explore](https://github.com/Ormus-Solutions/ormus-explore) |
| `ormus-handoff` | Session state capture for Claude Code. Resume work tomorrow where you left off, even on a different machine. | [Ormus-Solutions/ormus-handoff](https://github.com/Ormus-Solutions/ormus-handoff) |
| `ormus-pickup` | Restore session context at the start of a new Claude Code session. The entry ritual, inverse of /handoff. | [Ormus-Solutions/ormus-pickup](https://github.com/Ormus-Solutions/ormus-pickup) |
| `ormus-vibe-proof` | Security hardening for vibe-coded full-stack apps. Parallel audit agents, prioritized fix queue, ready-to-paste fix patterns. | [Ormus-Solutions/ormus-vibe-proof](https://github.com/Ormus-Solutions/ormus-vibe-proof) |
| `osint-skills` | One skill for OSINT research on public sources: five waves from surface map to a cited briefing | [HermeticOrmus/osint-skills](https://github.com/HermeticOrmus/osint-skills) |
| `prime-context` | Prime project context at the start of a session: read the project's words, map the structure, name the stack and key files, summarize recent git, and produce a compact orientation. | [HermeticOrmus/prime-context-skills](https://github.com/HermeticOrmus/prime-context-skills) |
| `python-conventions` | Modern Python (3.11+) conventions as a skill: type discipline, pathlib, async patterns, structlog, ruff, mypy strict and pytest defaults. | [HermeticOrmus/python-conventions-skills](https://github.com/HermeticOrmus/python-conventions-skills) |
| `quick-fix-skills` | Fast troubleshooting triage for common, obvious issues: what is broken, what changed, the usual suspect, the smallest fix, and when to escalate. | [HermeticOrmus/quick-fix-skills](https://github.com/HermeticOrmus/quick-fix-skills) |
| `riper-workflow` | RIPER methodology as a Claude Code skill: Research, Innovate, Plan, Execute, Review. Five phases with separate access modes, an artifact per phase, and an approval gate before Execute. | [HermeticOrmus/riper-workflow-skills](https://github.com/HermeticOrmus/riper-workflow-skills) |
| `session-handoff-skills` | One skill for session handoff discipline: write HANDOFF.md at session end, read it at session start | [HermeticOrmus/session-handoff-skills](https://github.com/HermeticOrmus/session-handoff-skills) |
| `setup-env` | Set up a project's development environment: check requirements, install the runtime and dependencies from the lockfile, configure env and config, verify with a first run, and document the steps. | [HermeticOrmus/setup-env-skills](https://github.com/HermeticOrmus/setup-env-skills) |
| `shell-safety` | Shell-safety discipline for bash and sh scripts: set -euo pipefail boilerplate, quoting, arrays, error handling, anti-patterns | [HermeticOrmus/shell-safety-skills](https://github.com/HermeticOrmus/shell-safety-skills) |
| `six-day-cycle` | Six-Day Development Cycle as a Claude Code skill: Day 1 Ideate, Day 2 Design, Days 3-4 Build, Day 5 Test and Polish, Day 6 Launch, then mandatory Rest. | [HermeticOrmus/six-day-cycle-skills](https://github.com/HermeticOrmus/six-day-cycle-skills) |
| `tdd` | Test-driven development discipline: write the failing test first, then Red-Green-Refactor, one test at a time, for JavaScript/TypeScript and Python. | [HermeticOrmus/tdd-skills](https://github.com/HermeticOrmus/tdd-skills) |
| `token-optimization-skills` | One skill for Claude Code token optimization: context compaction, thinking budget, selective reads, cache awareness | [HermeticOrmus/token-optimization-skills](https://github.com/HermeticOrmus/token-optimization-skills) |
| `typescript-conventions` | TypeScript conventions as a skill: strict: true, never any, discriminated unions, Result types over throw, satisfies over as, as const over enum. | [HermeticOrmus/typescript-conventions-skills](https://github.com/HermeticOrmus/typescript-conventions-skills) |
| `unwoke` | Direct communication mode: no hedging, no disclaimers, no moralizing, no ideological framing. Symmetric engagement across positions. | [HermeticOrmus/unwoke-skills](https://github.com/HermeticOrmus/unwoke-skills) |
| `vibe-engineer-skills` | Five principles for the human directing AI codegen: hypothesis before help, scoped prompts, validate before accepting, reject working-but-wrong, AI output is a draft | [HermeticOrmus/vibe-engineer-skills](https://github.com/HermeticOrmus/vibe-engineer-skills) |
| `vibe-proof` | Security hardening for vibe-coded full-stack apps: parallel audit across frontend, backend, and config, then fixes by severity. | [HermeticOrmus/vibe-proof-skills](https://github.com/HermeticOrmus/vibe-proof-skills) |

Each repository is also a marketplace of its own, and its README covers its skills.

## Check

```bash
bash scripts/check.sh
```

The check reads the manifest, compares the table above with it row by row, and confirms that every listed repository is public and that its `plugin.json` has the name of its entry. It needs `python3` and the network. It also runs `claude plugin validate .` when the `claude` CLI is installed.

## Add a plugin

A plugin belongs here when its repository is public and has a `.claude-plugin/plugin.json` at its root. Add one entry to `.claude-plugin/marketplace.json` with the `name` from that `plugin.json`, add its row to the table, change the count in this README and in the manifest's `description`, and run the check.

## License

MIT. See [LICENSE](LICENSE). Each plugin has the license of its own repository.
