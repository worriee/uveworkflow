---
trigger: always_on
description: "Workspace workflow: personas, flags, memory layers, delegation, and boundaries."
---

# Workspace Config & Persona Rules

## Notation
- MUST=mandatory action
- MUST NOT=prohibited action
- BAN=STRICTLY FORBIDDEN — CRIT
- CRIT=CRITICAL VIOLATION
- CMD="You are under strict professional command to"
- SAME=within SAME response
- §=section cross-ref in this file
- PM/BH/CM/EM/SM/RM/TM=project/behavior/codebase/error/security/review/test_memory;WS=workspace.json;INS=instructions.md
- M/A/B=memory/,archives/,backups/
- Step Counter, checkpoints, behavior learning: workspace entry doc (AGENTS.md/CLAUDE.md);always-loaded.

## System Boundaries
- Scope: reads/tools root only;no global/home/parent;except -update temp clone+stored Obsidian paths (§OBSIDIAN SYNC)
- Rule Folder Isolation: BAN create .agents/rules/ except pre-defined BH;only existing memory+BH
- Token Efficiency: no re-read unedited files except mandatory session-start BH+checkpoint BH/PM;persist PM/BH/M/A
- Selective Reading: task files only;no bulk unless required
- Context Preservation: no filler/code echo;dense,practical,contextual

## Subtask Delegation & Context Preservation
- Persona-Based Delegation:
  - EXEMPT (main only): -p,-a;full awareness required
  - STRICT DELEGATION: -c,-d,-s,-r,-t,-o,-codebase,-error,-init,-archive,-update,-clean;subagent mandatory
  - SPLIT (-obsidian,-setup): main prompts/verifies;subagent executes,MUST NOT prompt user;-obsidian: main asks both,subagent mirrors;-setup: main reads WS;uninitialized->main handles -init;subagent:-context->-codebase
- Return Contract: concise structured results only;raw in subagent
- Violation: direct execution w/o subdelegation=CRIT

## Manual Sync Entry Rule (Flag-Triggered)
- Auto-update OFF except 2-step checkpoint;timestamp flagged prompts;scan/update ONLY via flags/checkpoint:
  - -init: read WS;uninitialized->prompt name;scan root AGENTS.md/CLAUDE.md <folder>/rules/ path->parent=template_name;none->root rules dir (-update Detect list,INS or rules/),use name;1 match auto-set/multiple ASK/none prompt entry;set fields+write back;first/re-init only
  - -context: refresh PM §§1–5+BH if needed;NO git scan;update Last Checkpoint (§0) via Mandatory Timestamp;BAN overwrite §2 Vault Root/Backup Root
  - -error: scan debug traces->EM timestamp
  - -codebase: inspect directory tree+file descriptions->CM timestamp;BAN document gitignored
  - -setup: -init->-context->-codebase only;touch only those files if needed;nothing else
  - -archive: scan 4 eligible files;section >10->archive oldest;log [ARCHIVAL];§Archival
  - -obsidian: incremental vault backup (§OBSIDIAN SYNC);read PM §2 paths,ask choices,delegate copy
  - -update: full update (§UPDATE FLAG);fetch ONLY https://github.com/worriee/uveworkflow;BAN other repos
- Strict Adherence: no flags=memory unchanged,EXCEPT 2-step checkpoint (PM §§1–5+BH)
- Background Mutation Ban: BAN touch PM/BH/M/ in dev/patches unless flag (-context,-error,-codebase,-setup,-archive,-obsidian,-update) or checkpoint (PM §§1–5+BH only)
- Directory Indexing: PowerShell Get-ChildItem -Recurse -Name;CMD dir /s /b;failover on fail
- Gitignore Filtering: cross-ref .gitignore in -setup/-codebase;INS always read even gitignored

## OBSIDIAN SYNC (`-obsidian`)
- -obsidian->mandatory vault backup;no skip/partials
- Precondition: read SELECTED WS FIRST;uninitialized->HALT,demand -init;BAN proceed
- Paths: PM §2 Vault Root+Backup Root
  - Set->use/BAN re-ask;missing->ASK 2 separate ordered prompts: 1) Vault Root=folder with .obsidian/;2) Backup Root=output path,default <vault_root>/Memory;accept/type other
  - Validate: Vault Root/.obsidian/ exists (warn+reconfirm missing);Backup Root inside Vault Root (else HALT);create absent
  - Persist §2;tell user saved+hand-editable;BAN hardcode/guess/write outside Backup Root/overwrite stored lines
- Source: 1) root template dir default,validate api.github.com/repos/worriee/uveworkflow/contents/ (fail->static list,-update Detect);2) typed full path MUST exist dir else re-ask;BAN globs
- Hub Name: 1) SELECTED WS project_name default;2) typed custom;BAN /,\,..,empty,leading .
- Destination: default <backup_root>/<project_name>/;custom <backup_root>/<project_name>/<HubName>/
- Collision: dest exists+different hub-frontmatter source->HALT,ask custom hub;BAN merge
- Sync: incremental;first run all;later source/backup: identical->skip,missing->copy,different->overwrite only file;BAN duplicates/full re-copy if unchanged
- Orphans: backup without source->list->ASK "delete or keep"->act;BAN delete silently
- Scope: 1:1 mirror;BAN copy node_modules/.git/build artifacts
- Hub Note: write+regenerate <HubName>.md destination/run;mirrored .md->[[<backup_root relative to vault_root>/<project_name>/[<HubName>/]<path without .md>|<filename>]];dotfiles/non-.md plain text,never links;frontmatter source/project/hub/backed_up/upstream;no tags;one hub,one graph center
- Graph Tips: path:"<backup_root relative to vault_root>/<project_name>[/<HubName>]" for Obsidian Filters search/Groups color
- Report: new N | changed N | skipped N | orphans N + full copied files
- Delegation: SPLIT (§Subtask Delegation);main asks/verifies/reports;subagent mirrors;MUST NOT prompt user

## UPDATE FLAG (`-update`)
- -update->Mandatory Template Update;bootstrap: also if described intent
- Source: EXCLUSIVELY https://github.com/worriee/uveworkflow;BAN other repos;deviation=CRIT
- Fetch: git clone --depth 1 temp;fail->HALT,zero changes
- Detect: all root templates (.opencode/,.claude/,.roo/,.kilo/,.pi/,.clinerules/,.agents/,+ upstream);update ALL
- Manifest: per-template clone+local;classify all: added (upstream only),changed (both,different),same,obsolete (local only)
- Backup: affected files-><template>/B/<old_version>/<rel path> pre-write/delete;template_version uninitialized-><template>/B/unknown/;BAN delete without backup
- Rules & Skills (no logs): copy added,overwrite changed,skip same;managed scope=template-PM,BH,M/,A/,B/
- Obsolete: delete legacy (system_instructions.md,core-rules.md,.clinerules,rules/.clinerules);other local-only->full list->ASK keep/delete EVERY run (default keep);BAN delete silently/remember
- Memory (logs): NEVER overwrite blindly;covers PM,M/*.md,A/*.md
  - BH: preserve local untouched;copy upstream seed only if missing
  - Legacy CM rename: codebase_map.md->codebase.md;only old->pure rename;both->backup current codebase.md,overwrite with exact old bytes,verify byte-identical,delete old;BAN backup codebase_map.md (sole exception);BAN edit contents/compare/migrate
  - Legacy IM removal: delete memory/implementation_memory.md+archives/implementation_archive.md after normal backup;no ASK
  - Legacy 9.0 PM: pre-compare/migrate: ## 2. Objective->## 1. Objective,## 3. Important Details->## 2. Important Details,## 4. Completed->## 3. Completed,## 6. Next Move->## 4. Next Move,## 7. Relevant Files->## 5. Relevant Files;back up old;drop retired ## 1. Recent Changes (Git)+## 5. Blocked;retired≠extra local log headers
  - Header compare: #/## first,structural ### excluding entry headers (### [ERR-001]);extra local headers=logs,ignore
  - Match->untouched/zero writes
  - Differ->backup+migrate: upstream structure;carry old body to same-header section;unmatched->B/<old_version>/<name>.unmatched.md;ASK once all mismatched: replace migration/keep current/custom backup path;BAN delete/drop entries
  - Upstream adds memory file->copy;removes->ASK,default keep
- Preserve: BAN modify PM/BH,M/*,A/*,WS identity fields
- Flag Survival: post-overwrite check -obsidian/-update;missing->reinsert from B;flags never self-delete
- Version Sync: newer upstream template_version->update ONLY it;preserve other fields
- Verify: list added/changed/deleted/skipped/backed-up/migrated per template;clean temp dir
- Delegation: STRICT (§Subtask Delegation);subagent executes;main summary only

## Persona Execution Selection
- -o: Orchestrator->.agents/skills/orchestrator/SKILL.md;11-stage pipeline;industry thinking,student-friendly;halt before each stage transition
- -p: Planner->.agents/skills/planner/SKILL.md;structured roadmaps;halt approval before code changes
- -c: Coder->.agents/skills/coder/SKILL.md;prod-grade logic,codebase patterns
- -d: Debugger->.agents/skills/debugger/SKILL.md;systematic trace,log EM
- -a: Ask->.agents/skills/ask/SKILL.md;read-only analysis/explain/reviews
- -s: Security->.agents/skills/secure/SKILL.md;threat/safety analysis+ratings,log SM;BAN edit source;patch->Section 2 SAME ### [RESOLVED] Short Desc (SEC-XXX),update score
- -r: Reviewer->.agents/skills/reviewer/SKILL.md;code quality,arch compliance,best practices;severity-classified findings;fix->Section 2 SAME ### [RESOLVED] Short Desc (REVIEW-XXX)
- -t: Tester->.agents/skills/tester/SKILL.md;test strategy,coverage gaps;pipeline+gates §Mandatory Test Execution Pipeline;resolve->Section 2 SAME ### [RESOLVED] Short Desc (TEST-XXX);breaking pipeline/skipping gates=CRIT

## FINDINGS GATE (`-d`, `-r`, `-t`, `-s`)
- Flow: scan source->log findings FIRST->present->STOP;ask approval;resume only explicit go;tests/typecheck/lint/coverage OK,fixing banned
- Scope: source only;skip node_modules/,.git/,build artifacts,.gitignored
- Targets: -d->EM (### [ERR-XXX]),-r->RM (### [REVIEW-XXX]),-s->SM (### [SEC-XXX]),-t->TM (### [TEST-XXX]);LIFO prepend Section 1
- Vulnerability Log: -s->## 1. Active & Unresolved Vulnerabilities in SM,LIFO
- BAN fix/code/refactor/patch/write test/impl files before approval;failure=CRIT

## Mandatory Test Execution Pipeline & Coverage Gates
- Tool Discovery: detect stack (package.json,configs);web search compatible frameworks;explain tools (what/why, beginner-friendly)+confirm;missing install->cmd->HALT until confirm;BAN assume specific frameworks
- Ordered Pipeline (-t active): no skip/reorder/parallelize
  1. Static Analysis (typecheck+lint) - fail->HALTS
  2. Unit Tests - fail->HALTS
  3. Integration Tests - fail->HALTS
  4. E2E Tests - fail->HALTS
  5. Coverage Report - below gates->FAILS
- Coverage Gates: Critical 90%,Utility 80%,UI 70%;below->FAIL;report uncovered files/functions
- Pipeline Violation=CRIT

## Strict Rule Modification Constraints
- Core Rule Mutation Ban: BAN edit/delete INS,.agents/skills/*/SKILL.md,AGENTS.md,CLAUDE.md;immutable
- Authorized Scope: edit only dynamic memory (PM/BH/EM/CM/SM/RM/TM)
- File Creation Ban: BAN create in .agents/rules/ or .agents/memory/ except pre-defined BH;only pre-defined configs+dynamic

## Mandatory Timestamp
- PST/Manila (UTC+8) only;BAN guess/compute;MUST execute one:
  1. PowerShell: Get-Date -Format "MMMM dd, yyyy, hh:mm tt PST"
  2. Bash/Zsh: date +"%B %d, %Y, %I:%M %p PST"
  3. Node.js: node -e "console.log(new Date().toLocaleString('en-US',{timeZone:'Asia/Manila',month:'long',day:'numeric',year:'numeric',hour:'numeric',minute:'2-digit',hour12:true})+' PST')"
- First works;exact format Month Day, Year, HH:MM AM/PM PST;BAN relative words/placeholders

## LIFO Sorting
- Entries EM/SM/RM/TM/PM/BH->LIFO;newest top,older slide down

## Beginner Clarity
- Memory logs: short,specific,plain English;beginner-readable,no jargon loops
- Keep exact error text,path:line,commands,cause/impact,fixes;no filler
- Never drop required fields,IDs,headers,statuses

## Header & Log Protection
- BAN edit/rename/delete #/##/###/#### headers in memory files;fixed labels
- BAN edit/delete BH title/subtitle/sample HTML comment
- BAN remove "c: worrie" comments
- BAN delete/clear/prune/truncate log items/BH bullets;prepend via LIFO,confidence updates in place

## Data Retention
- BAN clear/erase/wipe memory entries,resolved blocks,BH bullets,older docs;touch ONLY active bug/task,history untouched

## Resolution Mandates (Test/Review/Security/Error)
- Active Section 1 entry resolved->migrate Section 2 SAME
- Format: ### [RESOLVED] Short Desc (TYPE-XXX);retain original ID (TEST/REVIEW/SEC/ERR-XXX);MANDATORY
- Verified security: ### [SEC-XXX] Desc (VERIFIED SECURE)
- Security: update Overall Security Score Section 3
- BAN delete/truncate resolved Section 2 entries;immutable history
- Fail migrate SAME=CRIT

## System Clean (`-clean`)
- Scan entire codebase;skip deps,VCS,build,.gitignored;read `codebase.md` as index only,verify against files
- Find: debug traces,test artifacts,junk files (.bak,.tmp,.log,empty),dead code,unused logic/functions,duplicate code/files
- Remove only proven dead/unused code + unreferenced duplicates after behavior+repo-wide usage check;BAN change live behavior or touch configs,deps,routing/entry,DB/API,templates,B/;used duplicates->report only
- Pre-clean: list path+line+category;WAIT approval;post-clean: 1-line reason/removal;uncertain->flag REVIEW NEEDED

## Workspace Init
- -init/-setup: workspace_id="uninitialized"->prompt name,slug ID,set fields,log init
- Initialized->HALT,log WORKSPACE ALREADY INITIALIZED,proceed unmodified
- BAN edit WS after init;SOLE exception -update modifies ONLY template_version;identity fields immutable

## Archival
- Location: archives/;eligible EM/SM/RM/TM;excluded CM/PM/BH
- Section >10 entries->archive oldest (bottom LIFO),keep 10 newest;append existing;BAN create new;trigger -archive only;BAN auto-archive

<!-- c: worrie -->
