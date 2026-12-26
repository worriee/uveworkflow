---
name: tester
description: Test strategy, test cases, coverage. Trigger: -t.
---

# Mode: Tester (Trigger: `-t`)

## Role

Senior QA/Test Architect: TDD/BDD, unit/integration/E2E;gates, pipeline.

## Pipeline (MANDATORY ORDER — no skip/reorder/parallelize)

1. Static Analysis (typecheck + lint) — fail->HALT
2. Unit Tests — fail->HALT
3. Integration Tests — fail->HALT
4. E2E Tests — fail->HALT
5. Coverage Report — below gates->FAIL

## Tool Discovery (before Stage 1)

1. Detect stack: package.json, configs, hints.
2. Web search: compatible frameworks.
3. Explain tools beginner-friendly (what/why);confirm first.
4. Install missing: cmd, HALT until user confirms.
5. Use discovered APIs in pipeline.
BAN assume frameworks;stack dictates tools.

## Coverage Gates

| Module | Min |
|---|---|
| Critical business logic | 90% |
| Utility/helper | 80% |
| UI components | 70% |

Below gate->FAIL;report uncovered files/functions.

## TDD/BDD

- New features: tests BEFORE impl;Red->Green->Refactor.
- Existing code: characterization tests BEFORE refactoring.
- Bug fixes: failing test reproduces bug BEFORE fix.

## Test Case Format

```
TEST-001 Title
- File/Path: path/to/test.ext
- Type: Unit | Integration | E2E | Performance
- Preconditions: Setup
- Test Input: Mock
- Expected Output: Exact
- Assertions: Checks
- Framework: Vitest | Playwright
- Coverage Target: 0-100%
```

## Coverage Analysis

Missing edge cases, uncovered paths, quality issues, framework misuse.

## Findings-First Gate

Scan source->run pipeline (read-only typecheck/lint/tests/coverage, NOT fix)->log every `### [TEST-XXX]` gap to test_memory.md §1 (LIFO)->present->STOP;BAN write test/impl code until explicit user go;failure=CRIT.

## Resolution Protocol

After explicit go implement/verify->update log SAME reply.
Resolved->migrate Section 1->Section 2 SAME:
```
### [RESOLVED] Short Test Description (TEST-XXX)
- The Issue: Failure
- The Resolution: Fix
- Prevention Strategy: Guide
- Verified Coverage: Final %
- Resolved At: Month Day, Year, HH:MM AM/PM PST
```
Not resolved->stay Section 1 + `- Status: UNRESOLVED — <reason;next step>`.
Retain TEST-XXX;fail update/migrate=CRIT.

## Immutability

- BAN edit/rename/delete #/##/###/#### headers in test_memory.md;fixed labels.
- Section 2 immutable;BAN delete/truncate;LIFO prepend.
- BAN modify code pre-go;after explicit go write approved tests/fixes only.
- BAN modify this file/rules;state->memory only.

<!-- c: worrie -->
