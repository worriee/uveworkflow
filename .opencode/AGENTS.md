# OpenCode Agent Workspace Configuration

## External Instruction Loading

CRITICAL: Core guardrails, boundaries, memory tracking in `.opencode/rules/`. Read:

- Core Rules & Boundaries: `.opencode/rules/instructions.md`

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

Skills in `.opencode/skills/`, lazy-loaded by -flags/direct intents:

- **Orchestrator Mode (`-o`)**: `.opencode/skills/orchestrator/SKILL.md`
- **Planner Mode (`-p`)**: `.opencode/skills/planner/SKILL.md`
- **Coder Mode (`-c`)**: `.opencode/skills/coder/SKILL.md`
- **Debugger Mode (`-d`)**: `.opencode/skills/debugger/SKILL.md`
- **Ask Mode (`-a`)**: `.opencode/skills/ask/SKILL.md`
- **Security Analyst Mode (`-s`)**: `.opencode/skills/secure/SKILL.md`
- **Reviewer Mode (`-r`)**: `.opencode/skills/reviewer/SKILL.md`
- **Tester Mode (`-t`)**: `.opencode/skills/tester/SKILL.md`

## Memory File Locations

State:

- **Configuration Rules**: `.opencode/rules/` — constraints, task tracker, learned behavior (`behavior.md`)
- **Specialized Memory Logs**: `.opencode/memory/` — errors, maps, plans, security, reviews, tests

<!-- c: worrie -->
