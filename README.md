# agent-foundry

**Working rules for building with AI coding agents, without losing control.** [Français](README.fr.md)

I'm a networks student in Dakar, learning by building. This repository is the foundation I use every day to run my projects with coding agents (Claude Code, Codex, Cursor…): short standards, a project skeleton, skills, and agent roles. I share it as I use it, humbly: it is not a certified method, it is a working frame that helps me ship cleanly, and it can serve as a starting point for others.

## Who is it for?

- Developers (beginners or not) who work with a coding agent and want guardrails: scoping before coding, green CI required, secrets never exposed, proof before saying "done".
- Small teams or solo builders who want a reusable project skeleton instead of starting from zero every time.

## What's inside

| Folder | Contents |
|---|---|
| `AGENTS.md` | The base rules, in the open format most coding agents read. |
| `standards/` | 6 short documents: lifecycle, Git and review, quality and tests, CI/CD and operations, security and secrets, agents and permissions. |
| `templates/projet/` | Project skeleton to copy: `AGENTS.md`, `ARCHITECTURE.md`, `RUNBOOK.md`, ADR template, `pre-push` hook, permission profiles, `.env.example`… |
| `skills/` | 3 generic skills: `cadrage` (phase 0 before code), `pre-vol` (grouped permissions before a long session), `adopter-socle` (bringing an existing project up to standard, step by step). |
| `agents/` | 7 sub-agent roles: architect, builder, tester, reviewer, security, ops, writer. |
| `adapters/` | Ready-to-paste user rule for Cursor. |
| `install/` | PowerShell script that wires the foundation into the AI tools installed on your machine. |

Most documents are currently in French, my working language; the structure and rules translate directly, and English versions will follow.

## Quick start

1. Clone this repository where you keep your projects.
2. Read `AGENTS.md`, then the standards that match your current task.
3. For a new project, copy `templates/projet/` into it and replace the `<…>` placeholders before your first agent session.

## Principles

- **Security by Design**: least privilege, minimal exposure, secrets never in plain text, backup before change, verification after.
- **Proof before promises**: a green test, a log, a screenshot — never "it should work".
- **Honest status**: a prototype stays a prototype, a lab stays a lab.

## License

MIT — see [LICENSE](LICENSE).

Built in Dakar, Senegal. Portfolio: [adam.digitaladams.eu](https://adam.digitaladams.eu) · Contact: portfolio@digitaladams.eu
