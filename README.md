# Ultimate Vibe Experience (UVE)

<p align="center">
  <img src="https://badgen.net/badge/Template%20Version/V10.5/blue" height="30" alt="Template V10.5"/>
  <img src="https://badgen.net/badge/AI%20Personas/8/red" height="30" alt="AI Personas 8"/>
  <img src="https://badgen.net/badge/Memory%20Layers/6/purple" height="30" alt="Memory Layers 6"/>
  <img src="https://badgen.net/badge/License/MIT/green" height="30" alt="License MIT"/>
</p>

<p align="center">
  <strong>Want this kind of </strong> <del>coding</del> <strong>vibing experience? (Y/n):</strong>
</p>

---

## Quick Links

[What's this for?](#whats-this-for) | [How to Use?](#how-to-use-persona-triggers) | [Why UVE?](#why-uve) | [Memory Layers](#memory-layers) | [Folder Structure](#folder-structure-on-opencode-template) | [Obsidian Layout](#obsidian-layout-preview) | [Installation](#installation-guide) | [FAQ](#faq) | [Usages](#own-usages) | [Template Compression](#template-compression-v50-baseline)

---

## Recent Updates

<details>
<summary>Show Updates</summary>

1. **Consolidated project state + findings lifecycle (10.5):** Entry docs are now compressed critical-rule indexes with § cross-references and expose `archives/` as an on-demand second source after active logs for persistent or recurring bugs; with no archived match, fix independently. Findings-logging personas (`-d`, `-r`, `-s`, `-t`) enforce log → present/STOP → explicit approval → fix/verify → update log in the same reply, marking unresolved findings in Section 1 with a status line. Step checkpoints and behavior learning live in `instructions.md`. Installer and `-update` preserve existing root `AGENTS.md`/`CLAUDE.md` content above `---` and append the UVE entry doc below. Project state is consolidated into `project.md` §§0–6: §5 Directory Tree and §6 File Descriptions (`Path | Purpose | Why Relevant`). The old §5 Relevant Files section is removed and its rows merge into §6's Why Relevant column; the standalone codebase-sync flag is removed and `-setup` is now `-init` → `-context`. `-context` refreshes `project.md` §§1–6 and `behavior.md` by scanning the current directory tree and file descriptions while skipping gitignored paths (no git history scan) and always updates Last Checkpoint (§0). 2-step checkpoints pre-read `project.md` §§0–6 and `behavior.md`, update §§1–4 only where facts change, and refresh §§5–6 from current non-gitignored files; if any `project.md` section §§1–6 changed (including a §§5–6 refresh), §0 Last Checkpoint is updated via Mandatory Timestamp, while no `project.md` change leaves §0 untouched. `project_memory.md` and `codebase.md` are retired; `-update` normalizes existing `project.md` layouts, migrates legacy content (including moved §5 Relevant Files rows) into §§0–6, and deletes old files plus their backups only after clean zero-loss verification, otherwise keeping them with an unmatched report and asking once.

---

2. **Step checkpoints + learned behavior (10.0):** Every visible reply now ends with `step: N` and every 2nd step runs a lightweight checkpoint. Checkpoints keep `project.md` and `behavior.md` current; blocked writes in Plan mode surface as `(pending)`, and behavior writes as `(learned)`. New `behavior.md` stores learned user preferences, patterns, slang, and wording with confidence scores. `-setup` is cleanly limited to `-init` → `-context`. Old tone-mirroring and context-loss re-read rules were removed, and obsolete `project.md` sections were dropped.

---

3. **One-command installer + MIT license (9.0):** Added `install.sh` and `install.cmd` so you no longer copy folders by hand. Clone, run the installer, pick a template, paste your project path — it copies the folder, moves the root files, and adds them to your `.gitignore`, creating one if missing. It stops instead of overwriting an existing install, and runs on Linux, macOS, and Windows. The repo is now MIT-licensed: free to use, modify, and share.

---

4. **Antigravity CLI template (8.0):** Added a native `.agents/` template so the workflow runs on `agy`. Same 8 personas, same flags, same memory system — nothing dropped.

</details>

---

## Template Compression (v5.0 baseline)

<details>
<summary>Show More Details</summary>

>From v5.0 to current

_File names below are the ones measured at v5.0. `.clinerules` and `system_instructions.md` were merged into a single `instructions.md` in 7.0._

> 7.0: 16.7KB → 15.0KB in one file, 17 duplicate rules removed, 3 contradictions fixed.

### Rules & Skills

| File                     | Before     | After      | Saved   |
| ------------------------ | ---------- | ---------- | ------- |
| `.clinerules`            | 26.9KB     | 9.1KB      | 66%     |
| `system_instructions.md` | 24.3KB     | 6.0KB      | 75%     |
| `orchestrator/SKILL.md`  | 10.6KB     | 3.2KB      | 69%     |
| `tester/SKILL.md`        | 7.3KB      | 2.9KB      | 60%     |
| 6 other skills           | 21.4KB     | 6.7KB      | 69%     |
| **Subtotal**             | **84.5KB** | **27.9KB** | **66%** |

### Memory & Archives

| File                       | Before     | After      | Saved   |
| -------------------------- | ---------- | ---------- | ------- |
| `project.md`               | 12.7KB     | 6.7KB      | 47%     |
| `test_memory.md`           | 2.8KB      | 1.2KB      | 57%     |
| `security_memory.md`       | 2.2KB      | 1.1KB      | 50%     |
| `review_memory.md`         | 2.1KB      | 1.0KB      | 52%     |
| `error_memory.md`          | 1.9KB      | 0.9KB      | 53%     |
| 4 archive files            | 1.0KB      | 0.5KB      | 50%     |
| **Subtotal**               | **24.2KB** | **11.3KB** | **53%** |

### Total Impact (per template)

| Category          | Before      | After      | Saved   | Tokens Saved |
| ----------------- | ----------- | ---------- | ------- | ------------ |
| Rules + Skills    | 84.5KB      | 27.9KB     | 66%     | ~14,100      |
| Memory + Archives | 24.2KB      | 11.3KB     | 53%     | ~3,200       |
| **Grand Total**   | **108.7KB** | **39.2KB** | **64%** | **~17,300**  |

> Every context reload, every flag trigger, every `-setup` run reads these files. **64% less tokens burned per read.**

### What Changed

- Notation legend (MUST/BAN/CRIT/CMD/SAME) replaces verbose phrases
- Two rule files merged into one `instructions.md`, duplicates removed
- Resolution mandates consolidated (4 blocks → 1)
- SKILL.md personas trimmed to role + rules only
- Memory file preambles shortened, duplicate rules removed
- Archive status blocks compressed
- Timestamp fallback (PowerShell/Bash/Node.js)
- Tool discovery with web search for test frameworks

### What Stayed

- All rules, flows, and behavioral constraints unchanged
- Section header names preserved (fixed system labels)
- Entry formats preserved (`### [ERR-001]`, `### [RESOLVED]`, etc.)
- LIFO sorting rules intact
- Archive threshold (10 entries) unchanged

</details>

---

## What's this for?

AI coding tools forget your project fast. They read too many files, fill up context, and lose track of what they built last session.

This template adds a **memory layer** to your project. It gives the AI strict rules, specialized roles, and lightweight markdown files to track its own progress.

**Why workspace-level, not global?** Global rules mix all your projects together. Old project data leaks into new ones. Workspace rules keep each project isolated and clean.

---

## Why UVE?

Every 2 steps, the AI checks `project.md` and `behavior.md` to keep them current. Other memory files only change when you run their flags.

- **Saves tokens and money.** Big scans wait for you. Checkpoints only read two small files and refresh the project tree and file descriptions from current files.
- **You control personas.** You decide when the AI switches roles.
- **Prevents hallucination.** Logs are not rewritten mid-task; checkpoints only update changed facts.
- **Easy session recovery.** Run `-setup` in a new chat to restore context.

---

## Memory Layers

Your project stores memory in simple markdown files. The AI reads them when needed.

| File                       | Purpose                                                          |
| :------------------------- | :--------------------------------------------------------------- |
| `project.md`               | Task tracker + §5 directory tree + §6 file descriptions registry (`Path | Purpose | Why Relevant`) (permanent) |
| `behavior.md`              | Learned preferences, patterns, slang, wording + confidence       |
| `error_memory.md`          | Bug traces and fix history                                       |
| `security_memory.md`       | Vulnerability tracking                |
| `review_memory.md`         | Code review findings                  |
| `test_memory.md`           | Test strategies and coverage          |

When any section passes 10 entries, the oldest are moved to `archives/`.

---

## Folder Structure (on .opencode template)

<details>
    <summary>Show More</summary>

```text
Your-Project-Root/
└── .opencode/                          Root configuration directory for OpenCode.
    ├── rules/                          Core behavioral rules and task tracking.
    │   ├── instructions.md             All rules: checkpoints, boundaries, flags, personas, gates, skills.
    │   ├── project.md                  Task tracker: objective, important details, completed, next move; §5 directory tree; §6 file descriptions with relevance.
    │   └── behavior.md                 Learned user preferences, patterns, slang, wording + confidence.
    ├── memory/                         Specialized memory logs separated by concern.
    │   ├── error_memory.md             LIFO-sorted tracking for active and resolved bugs.
    │   ├── security_memory.md          Vulnerability tracking and threat modeling.
    │   ├── review_memory.md            Code review findings and severity classifications.
    │   └── test_memory.md              Test strategies, coverage analysis, and case docs.
    ├── archives/                       Pre-created archive files for overflow entries.
    │   ├── error_archive.md            Receives archived entries from error_memory.md
    │   ├── security_archive.md         Receives archived entries from security_memory.md
    │   ├── review_archive.md           Receives archived entries from review_memory.md
    │   └── test_archive.md             Receives archived entries from test_memory.md
    ├── skills/                         Modular on-demand task capabilities.
    │   ├── ask/
    │   │   └── SKILL.md                Read-only persona for architecture reviews.
    │   ├── coder/
    │   │   └── SKILL.md                Engineering persona for feature implementation.
    │   ├── debugger/
    │   │   └── SKILL.md                Forensic diagnostic persona for problem tracing.
    │   ├── orchestrator/
    │   │   └── SKILL.md                High-level task manager for multi-agent coordination.
    │   ├── planner/
    │   │   └── SKILL.md                Architectural blueprint leader for requirements.
    │   ├── reviewer/
    │   │   └── SKILL.md                Quality assurance persona for code reviews.
    │   ├── secure/
    │   │   └── SKILL.md                Safety exploit evaluator for vulnerability scores.
    │   └── tester/
    │       └── SKILL.md                Test architect for strategy and case generation.
    ├── workspace.json                  Workspace identity marker and initialization state.
    ├── AGENTS.md                       Critical rule index (§ cross-refs), skill registry, memory locations.
    └── opencode.json                   OpenCode configuration pointing to instruction files.
```

_All templates share the same internal structure. Only the root folder name differs._

</details>

---

## How to Use? (Persona Triggers)

Use these triggers depending on the situations:

| Command / Flag | Type            | What it does                                                                                                      | Use Case                                                                                                                                 |
| :------------- | :-------------- | :---------------------------------------------------------------------------------------------------------------- | :--------------------------------------------------------------------------------------------------------------------------------------- |
| `-setup`       | Utility         | Clean setup: `-init` → `-context`.                                                                                | First prompt or new chat session.                                                                                                        |
| `-o`           | Persona/Utility | Orchestrator - manages complex tasks.                                                                             | Multi-step plans or implementations. Use when you prompt big tasks. Click [here](#orchestrator-workflow--o) to see orchestrator workflow |
| `-p`           | Persona         | Planner - creates roadmaps, waits for approval.                                                                   | `-p describe your plan`                                                                                                                  |
| `-c`           | Persona         | Coder - writes production code.                                                                                   | After agreeing on a plan.                                                                                                                |
| `-d`           | Persona         | Debugger - traces errors.                                                                                         | `-d describe the error`                                                                                                                  |
| `-a`           | Persona         | Ask - read-only analysis.                                                                                         | Questions without code changes.                                                                                                          |
| `-s`           | Persona/Memory  | Security - threat modeling, safety rating (0-10).                                                                 | Check for data leaks or credential risks.                                                                                                |
| `-r`           | Persona/Memory  | Reviewer - code quality reviews (CRITICAL/HIGH/MEDIUM/LOW).                                                       | After code changes to check quality.                                                                                                     |
| `-t`           | Persona/Memory  | Tester - test strategies and coverage analysis.                                                                   | Before feature completion.                                                                                                               |
| `-clean`       | Utility         | Full scan; removes junk, debug traces, dead/unused code, unreferenced duplicates.                                 | Do clean up after debugging or testing.                                                                                                  |
| `-context`     | Memory          | Refreshes `project.md` §§1–6 and `behavior.md`; scans current directory tree and file descriptions, skipping gitignored paths (no git history scan). Always updates `Last Checkpoint` (§0) via Mandatory Timestamp. | When project context changes.                                                                                                            |
| `-error`       | Memory          | Updates `error_memory.md` with bugs and fixes.                                                                    | Every debugging session.                                                                                                                 |
| `-init`        | Utility         | Initializes `workspace.json`.                                                                                     | First-time setup.                                                                                                                        |
| `-archive`     | Utility         | Appends the oldest entries to `archives/*.md` once a section passes 10.                                            | When memory files get too large.                                                                                                         |
| `-obsidian`    | Utility         | Incremental vault backup. Asks for your vault path once, stores it in `project.md`, then copies only changed files.           | Sync logs to Obsidian. Check preview [here](#obsidian-layout-preview)                                                                                                          |
| `-update`      | Utility         | Diffs upstream against your template: adds, overwrites, and removes rules and skills. Memory files are header-checked, migrated, and backed up before any change; local `behavior.md` is preserved. Existing `project.md` layouts are normalized to §§0–6 (§5 Directory Tree, §6 File Descriptions); legacy `project_memory.md`/`codebase.md` content is migrated, and old files/backups are deleted only after clean zero-loss verification (otherwise kept with an unmatched report). Root `AGENTS.md`/`CLAUDE.md` entry docs are updated with existing user content preserved above `---` and the UVE block appended below. | Keep your workflow templates current without losing logs.                                                                               |

---

## Step Counter & Learned Behavior

Every reply ends with `step: N` on its own last line. It starts at 1 each chat and goes up by 1 per reply. Tool calls and subagents do not count.

Every 2nd step (2, 4, 6…) checks `project.md` and `behavior.md` before replying:

- Update `project.md` only when facts changed. Also refresh the folder tree and file descriptions from current files.
- Files listed in `.gitignore` are skipped in the folder tree and file descriptions; never read or include them. Required rules and docs are still read.
- If `project.md` changed, update its `Last Checkpoint` time. If nothing changed, leave it alone. `-context` always updates it.
- Always update `behavior.md`: reuse a matching bullet or add a new one, never duplicate.

In Plan mode, if a checkpoint cannot write, add `(pending)` to the next reply's step tag. If `behavior.md` changed, add `(learned)`. Both together: `step: N (pending, learned)`.

### Learned behavior

`behavior.md` sits beside `project.md`. The AI reads it when a chat starts and every 2 steps, then applies your learned preferences, patterns, slang, and wording in replies. New bullets go on top:

```markdown
- <observed behavior/pattern/slang/wording>. Confidence: N%
```

A new bullet starts at 50%. An explicit user statement starts at 80–90%. Repeated evidence adds 10 (max 100); a contradiction subtracts 20 (min 0). Bullets are never auto-deleted and never store secrets. Updates happen only every 2 steps and with `-context`.

---

## Orchestrator Flow (-o)

| Step | Stage        | What Happens                                            |
| :--: | :----------- | :------------------------------------------------------ |
|  1   | **PLAN**     | Suggests modern tools, explains WHY, asks your approval |
|  2   | **CODE**     | Implements after you approve each tool choice           |
|  3   | **TEST**     | Runs typecheck, lint, Vitest, Playwright, coverage      |
|  4   | **DEBUG**    | Fixes failures, explains bugs in simple terms           |
|  5   | **SECURE**   | Checks OWASP Top 10, suggests security tools            |
|  6   | **DEBUG**    | Second pass for hidden or newly introduced issues       |
|  7   | **TEST**     | Second pass to verify all fixes are clean               |
|  8   | **CLEAN**    | Removes debug artifacts, suggests ESLint/Prettier       |
|  9   | **REVIEW**   | Quality check with severity ratings                     |
|  10  | **DOCUMENT** | Writes summary for your project docs or thesis          |
|  11  | **ASK**      | "Fix findings? New task? Questions?"                    |

Loops back if tests fail or security issues are found. The AI never moves to the next step without your **approval**.

---

## Obsidian Layout Preview

What `-obsidian` creates inside your vault.

<table>
<tr>
<td valign="top" width="50%">
<pre>your-backup-path/
└── sample/
    ├── archives/
    ├── backups/
    ├── memory/
    ├── rules/
    ├── skills/
    └── sample.md</pre>
</td>
<td valign="top" width="50%">
<img src="assets/obsidian-graph.png" width="400" alt="Obsidian graph view of the sample project">
</td>
</tr>
</table>

---

## Installation Guide

Clone then run the installer based on your OS:

```bash
git clone https://github.com/worriee/uve.git uve && cd uve
```

```bash
bash install.sh        # Linux, macOS, Git Bash
install.cmd            # Windows CMD, PowerShell
```

It asks for a template and project path, then installs everything for you.

After that prompt your agent `-setup` and start vibing!

---

## FAQ

<details>
<summary>Show Questions</summary>

**Q: What happens if I forget to type a memory flag manually?**
<br>The AI still writes code normally, and the automatic 2-step checkpoint keeps `project.md` §§1–6 and `behavior.md` current: it updates §§1–4 only when facts change and refreshes §§5–6 from current non-gitignored files. If any `project.md` section §§1–6 changes, §0 `Last Checkpoint` is updated via Mandatory Timestamp; if no change occurs, §0 stays untouched. Other logs (`error_memory.md`, reviews, security, tests) only update when you type their flags. If your session resets, type `-setup` or the matching flag on your next prompt to sync them.

**Q: Why doesn't the AI update every memory file on every message?**
<br>Full memory updates scan the repo and rewrite many logs, which burns tokens, costs more money, and can confuse active bug fixes. UVE limits automatic writes to the lightweight 2-step checkpoint of `project.md` §§1–6 and `behavior.md` (updating §§1–4 only on change, refreshing §§5–6 from non-gitignored files, and refreshing §0 Last Checkpoint via Mandatory Timestamp only when `project.md` changed); deeper specialized syncs stay manual via flags.

**Q: Will the AI create extra folders or clutter my project?**
<br>No. A strict rule stops the AI from creating any new folders or files inside the template directory. It only updates pre-defined files, including the existing memory files and `behavior.md`.

**Q: I am starting a completely new chat session. What do I type first?**
<br>Type `-setup`. It runs `-init` → `-context`: initializes `workspace.json` if needed, then refreshes `project.md` §§1–6 and `behavior.md` from current context (including the current directory tree and file descriptions, skipping gitignored paths, with no git history scan) and always updates `Last Checkpoint` (§0) via Mandatory Timestamp — without touching error logs or other memory files.

**Q: I use OpenRouter free models and the AI keeps forgetting things mid-chat. Is this normal?**
<br>Yes, free or smaller API models often have smaller context limits or weaker memory retention. If the AI starts acting lost or forgets instructions, just run `-setup` again in a fresh prompt to force-reload its brain with your project context.

**Q: What if I have a huge project plan or database design map? Where should the AI save it?**
<br>Don't let the AI make random markdown files on your root directory. Keep full plans in chat; durable architectural decisions and constraints go in `project.md` §2 Important Details.

**Q: Can I mix persona flags with memory flags in the same prompt?**
<br>Yes! If you want the AI to analyze a bug and update your logs simultaneously, you can type something like `-d here is the error trace, please fix it and run -error`. The AI will adopt the Debugger mindset and update your error memory file at the same time.

**Q: Do I need to copy the configuration folder into every single project workspace?**
<br>Yes. This configuration runs on a workspace level instead of global rules. This guarantees that your different projects don't leak context, history, or code descriptions into each other.

**Q: What should I do if the AI keeps hallucinating old errors that I already fixed?**
<br>Make sure to run the `-error` command regularly when debugging. The template forces the AI to look at historical resolved bugs inside `error_memory.md` so it remembers exactly how they were handled and won't try to reuse old broken logic.

**Q: Can I use this setup with VS Code or other platforms like Antigravity or Opencode CLI?**
<br>Yes it works even in different platforms as long as you can make the AI agent look or read to this specific folder. It won't have the same automated behavior if your AI agent doesn't have the ability to look for workspace-level rule files.

**Q: What is the difference between `project.md` and the files in the `memory/` folder?**
<br>`project.md` holds objective, important details, completed work, next move (§§0–4), directory tree (§5), and file descriptions with relevance (§6: Path, Purpose, Why Relevant). The old git-change log and paused-task section were removed in 10.0; there is no separate relevant-files section, since relevance lives in the §6 Why Relevant column. All specialized logs (errors, security vulnerabilities, code reviews, test strategies) live in separate files inside the `memory/` folder to keep concerns isolated.

**Q: How do the Reviewer (`-r`) and Tester (`-t`) personas work with the memory system?**
<br>When you use `-d`, `-r`, `-t`, or `-s`, the AI scans the repo, writes its findings to the matching memory file first, shows you the list, then stops. It does not fix anything until you approve. After you approve, it fixes/does the task, verifies, and updates the log in the same reply: resolved findings move to Section 2 as `[RESOLVED]`; unresolved/blocked/skipped ones stay in Section 1 with a `- Status: UNRESOLVED` line. `-a` and `-p` never write findings or logs to memory; the only writes they allow are automatic 2-step checkpoint updates to `project.md` §§1–6 and `behavior.md`.

**Q: What happens when a memory file has too many entries?**
<br>When any section passes 10 entries, the oldest are appended to the matching file in `archives/`. The 10 newest stay in the active file. No new files are created. This prevents context bloat while preserving complete history. `behavior.md` is excluded: its bullets are never auto-deleted and confidence updates happen in place.

**Q: What is the `workspace.json` file for and do I need to configure it?**
<br>`workspace.json` is the workspace identity marker. On first use, the AI detects it says `"uninitialized"`, prompts you for a project name, and writes the initialized values. After that, it prevents re-initialization conflicts. You don't need to edit it manually — the AI handles it during `-setup`.

**Q: Where does `-obsidian` write my files?**
<br>Wherever you told it once. The first time you run `-obsidian` it asks two questions: your vault root (the folder that contains `.obsidian/`) and your backup root (defaults to `<vault>/Memory`). Both are saved in `project.md` §2 Important Details. You can edit those two lines by hand any time, and the AI will use the new paths next run. Later runs compare each file and copy only what changed, so nothing is duplicated.

**Q: Why is there one rules file now instead of two?**
<br>`.clinerules` and `system_instructions.md` said many of the same things in slightly different words, and they had already started disagreeing with each other. They are now merged into `instructions.md`, with each rule appearing once. Fewer files, fewer tokens, no contradictions.

</details>

---

## Own Usages

<details>
<summary>Show Usage</summary>

<p align="center">
    <p><img src="assets/usage1.png" width="200"/></p>
    <p><img src="assets/usage2.png" width="200"/></p>
    <p><img src="assets/usage3.png" width="200"/></p>
    <p><img src="assets/usage4.png" width="200"/></p>
</p>

</details>

---

## License

MIT — free to use, modify, and share. See [LICENSE](LICENSE).
