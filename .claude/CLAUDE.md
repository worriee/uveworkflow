# Claude Code Agent Workspace Configuration

## External Instruction Loading

CRITICAL: Core guardrails, boundaries, memory tracking in `.claude/rules/`. Read:

- Core Rules & Boundaries: `.claude/rules/instructions.md`

## Step Counter & Checkpoints
- Visible reply ends own last line `step: N`;start 1/session,+1/reply;tools/subagents excluded
- Every 2 steps (2,4,6…): pre-read PM §§1–5+BH;update PM only on change;write/update BH;never touch Last Checkpoint (§0)
- Plan-mode write block: skip;tag next reply `(pending)` e.g. `step: 4 (pending)`;refresh/clear first writable reply
- `(learned)` if BH written/updated that reply, e.g. `step: 2 (learned)`;both->`step: N (pending, learned)`;never PM-only

## Behavior Learning (behavior.md)
- Beside PM (rules dir);layout: title/subtitle/sample HTML comment/bullets only;newest top (LIFO);never edit/delete title/subtitle/sample comment;read session start+every 2-step pass;apply learned preferences/patterns/slang/wording
- Bullet: - <observed behavior/pattern/slang/wording>. Confidence: N%
- Every 2 steps: always write/update from user evidence;check existing bullets first;same idea->update matching bullet in place;else add new bullet;never duplicate
- Confidence: new 50%;explicit user 80–90%;repeated +10 (cap 100);contradiction −20 (floor 0);never auto-delete bullets/log secrets/credentials;update only 2-step passes+-context

## Skill Execution Modes

Skills in `.claude/skills/`, lazy-loaded by -flags/direct intents:

- **Orchestrator Mode (`-o`)**: `.claude/skills/orchestrator/SKILL.md`
- **Planner Mode (`-p`)**: `.claude/skills/planner/SKILL.md`
- **Coder Mode (`-c`)**: `.claude/skills/coder/SKILL.md`
- **Debugger Mode (`-d`)**: `.claude/skills/debugger/SKILL.md`
- **Ask Mode (`-a`)**: `.claude/skills/ask/SKILL.md`
- **Security Analyst Mode (`-s`)**: `.claude/skills/secure/SKILL.md`
- **Reviewer Mode (`-r`)**: `.claude/skills/reviewer/SKILL.md`
- **Tester Mode (`-t`)**: `.claude/skills/tester/SKILL.md`

## Memory File Locations

State:

- **Configuration Rules**: `.claude/rules/` — constraints, task tracker, learned behavior (`behavior.md`)
- **Specialized Memory Logs**: `.claude/memory/` — errors, maps, plans, security, reviews, tests

<!-- c: worrie -->