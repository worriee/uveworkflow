# OpenCode Agent Workspace Configuration

## Core Rules — MUST Read `.opencode/rules/instructions.md`
- §Step Counter & Checkpoints / §Behavior Learning (behavior.md): `step: N` every reply;every 2 steps update PM/BH;read BH session start+every pass;always write/update with dedupe.
- §System Boundaries: root only;no home/parent;token-efficient;selective reads.
- §Subtask Delegation & Context Preservation: strict flags require subagents;direct=CRIT.
- §Manual Sync Entry Rule (Flag-Triggered): no PM/BH/M mutation without flag or 2-step checkpoint;no git scan.
- §FINDINGS GATE (`-d`, `-r`, `-t`, `-s`): log §1→present→STOP→explicit go→fix/verify→update log;resolved→§2;else §1 status.
- §Strict Rule Modification Constraints: BAN edit rules/skills/AGENTS/CLAUDE;memory only.
- §Mandatory Timestamp / §LIFO Sorting / §Header & Log Protection / §Data Retention: PST;LIFO;headers/history immutable.
- §Resolution Mandates (Test/Review/Security/Error): resolved→§2 `[RESOLVED]`;unresolved→§1 status line.

## Skills (`.opencode/skills/`)
- `-o` orchestrator · `-p` planner · `-c` coder · `-d` debugger
- `-a` ask · `-s` secure · `-r` reviewer · `-t` tester

## Memory
- Rules: `.opencode/rules/` — instructions, project.md, behavior
- Logs: `.opencode/memory/` — error, security, review, test
- Archives: `.opencode/archives/` — §Archival;persistent bugs only,second source after active logs;no match->fix independently

<!-- c: worrie -->
