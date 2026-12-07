READY

# Ship report: numbers-as-data

> Checked on 2026-12-07 at commit `78d9c32` on `sprint-35/sixth-run`, against base `398d1c9` (given in the request).
> Evidence: no `EVIDENCE` line was printed for this slug; 33 requirements, 5 waived as `[untested]`, 28 with a cited test (from the reviewer's table and step 1's WAIVED lines).

| # | Step | Result | Reason |
|---|------|--------|--------|
| 1 | Spec check, as shipped | PASS | exit 0 |
| 2 | Tests | PASS | `bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh .` → exit 0 |
| 3 | Tasks ticked | PASS | no line found (exit 1) |
| 4 | Independent review | PASS | VERDICT: PASS |
| 5 | Migration rollback | PASS | no migration in the diff |
| 6 | Decisions | PASS | 6 decisions, each with a concrete reversal condition |
| 7 | Clean tree | PASS | nothing uncommitted |
| 8 | Decisions fired | PASS | no FIRED line |

Requirements: 33 (5 waived as `[untested]`).

## Evidence

### 1. Spec check, as shipped
`sh <plugin root>/scripts/spec-check.sh . numbers-as-data --as-shipped` → exit 0
```
WAIVED numbers-as-data REQ-13
WAIVED numbers-as-data REQ-14
WAIVED numbers-as-data REQ-28
WAIVED numbers-as-data REQ-31
WAIVED numbers-as-data REQ-32
spec-check: 1 spec(s) checked, 0 gap(s)
```
result: PASS — exit 0

### 2. Tests
`( bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh . )` → exit 0
Last lines of its output:
```
WAIVED users-machine REQ-11
EVIDENCE users-machine tested=8 waived=3 uncited=0
spec-check: 38 spec(s) checked, 0 gap(s)
```
result: PASS — exit 0
Note: `ship-check.sh` was not run; no "Ran the change" lines.

### 3. Tasks ticked
`git grep -n --untracked '^- \[ \]' .shipkit/specs/numbers-as-data/tasks.md` → exit 1
no line found
result: PASS

### 4. Independent review
## Review: numbers-as-data against 398d1c9

I read the spec, design, tasks, the scripts and the smoke checks. I did not run the test suite. I did run `decision-check.sh . --run` and a few ledger queries. Its output showed HOLDS lines and no ERROR or FIRED lines.

All checks below are in `scripts/smoke.sh`. Each cites its requirements as `numbers-as-data/REQ-N` in a `# Cites:` comment.

| Requirement | Verdict | Evidence |
|---|---|---|
| REQ-1 | MET | code `scripts/evals-ledger.sh:48-110`, test `scripts/smoke.sh:4303-4308` (check 110) |
| REQ-2 | MET | code `scripts/evals-ledger.sh:95-102`, test `scripts/smoke.sh:4305-4308` |
| REQ-3 | MET | code `scripts/evals-ledger.sh:50-62`, test `scripts/smoke.sh:4312-4317` |
| REQ-4 | MET | code `scripts/evals-ledger.sh:81-93`, test `scripts/smoke.sh:4309-4311` |
| REQ-5 | MET | code `scripts/evals-ledger.sh:108`, test `scripts/smoke.sh:4304,4310` |
| REQ-6 | MET | code `scripts/evals-ledger.sh:144-155`, test `scripts/smoke.sh:4335-4337` |
| REQ-7 | MET | code `scripts/evals-ledger.sh:157-161`, test `scripts/smoke.sh:4338-4340` |
| REQ-8 | MET | code `scripts/evals.sh:66,74-84`, test `scripts/smoke.sh:4356-4361` |
| REQ-9 | MET | code `scripts/evals.sh:81-83`, test `scripts/smoke.sh:4363-4365` |
| REQ-10 | MET | code `scripts/evals.sh:68,76`, test `scripts/smoke.sh:4357,4360` |
| REQ-11 | MET | `docs/design/eval-ledger.tsv` holds 65 `result-file` rows with commit `4e2afc2`, and test `scripts/smoke.sh:4380-4381` (check 111) checks them |
| REQ-12 | MET | `docs/design/eval-ledger.tsv` holds 65 `history` rows, and test `scripts/smoke.sh:4382-4387` checks the fixed fields, the 227 runs and the three cases at 2 of 3 |
| REQ-13 (waived) | MET | `docs/design/eval-history.md:7-13` states rule 30 above the first `##` |
| REQ-14 (waived) | MET | `.shipkit/specs/numbers-as-data/design.md:289-332` holds the four entries, each with its source section and its command |
| REQ-15 | MET | code `plugins/shipkit/scripts/briefing.sh:76-82`, test `scripts/smoke.sh:4455-4459` (check 112) |
| REQ-16 | MET | test `scripts/smoke.sh:4476-4482` times the briefing at 0.5 s of CPU, best of three. On CI or under `SMOKE_TIMING=report` it reports and does not fail, which matches "on the owner's machine". I did not run it, so the measured time is not confirmed. |
| REQ-17 | MET | test `scripts/smoke.sh:4407-4453` compares `spec-check.sh` with `git show 398d1c9` on three fixtures and this repo. Code is `plugins/shipkit/scripts/spec-check.sh`. |
| REQ-18 | MET | code `.github/workflows/lint.yml:77` sets `SMOKE_TIMING: report`, and test `scripts/smoke.sh:3943` (check 105) cites it |
| REQ-19 | MET | `scripts/evals-map.tsv` has 78 rows and the tree has 78 case folders. Code `scripts/lint.py:639-680`, test `scripts/smoke.sh:4536-4549` (check 113) |
| REQ-20 | MET | code `scripts/evals-for-diff.sh:35-51`, test `scripts/smoke.sh:4508-4520` |
| REQ-21 | MET | test `scripts/smoke.sh:4505-4513` reads the `reviewer-*` rows from the map, as the amended text says |
| REQ-22 | MET | test `scripts/smoke.sh:4514-4518` |
| REQ-23 | MET | code `scripts/evals-for-diff.sh:34`, test `scripts/smoke.sh:4519-4520` |
| REQ-24 | MET | code `scripts/evals.sh:60-65`, test `scripts/smoke.sh:4521-4535` |
| REQ-25 | MET | code `scripts/lint.py:661-680`, test `scripts/smoke.sh:4540-4549` |
| REQ-26 | MET | `docs/design/eval-cases.md:8,66` hold the "Moved 2026-11-18" lines, and `plugins/shipkit/evals/README.md:122-124` keeps `## Cases` with one line. Test `scripts/smoke.sh:4561-4582` (check 114). |
| REQ-27 | MET | the evals folder is 204,637 bytes, within the amended 204,800 limit. Test `scripts/smoke.sh:4605-4611`. |
| REQ-28 (waived) | MET | `scripts/lint.py:586,601` name 204,800 bytes |
| REQ-29 | MET | `**Fired-if.**` commands calling `scripts/evals-ledger.sh` are in decision 0002 and in the always-on, decisions-bind, measured-cuts, overlays-and-eve, rule-evals (two records) and second-traps `design.md` files. Decision 0009 is the amended replacement for three superseded records. Test `scripts/smoke.sh:4622-4652` (check 115). |
| REQ-30 | MET | `decision-check.sh . --run` printed HOLDS for each of these commands and no ERROR. Test `scripts/smoke.sh:4629-4650` checks HOLDS, FIRED and ERROR. |
| REQ-31 (waived) | MET | the ledger's `release` rows come from the 5.4.0 run, and `tasks.md` ticks T9 |
| REQ-32 (waived) | MET | `docs/design/eval-history.md:182` has the section "Sprint 35: the four flaky cases". I read only its heading, not its body, so I did not confirm each of the four has a recorded outcome. |
| REQ-33 | MET | code `scripts/evals-ledger.sh:163-172`, test `scripts/smoke.sh:4341-4342` |

## Changes beyond the spec
`.shipkit/` changes in other specs' folders (`misses-to-checks`, `running-the-change`, `sixth-run`, `tests-worth-having`, `gate-as-software`, `honest-evidence` and the design files of other specs) are beyond the spec. So are `.shipkit/releases/`, `.shipkit/checks.md` and decisions 0008 and 0009. The decisions are under `.shipkit/decisions/`, which the Paths line names, so they are in scope. The rest of the list is files outside `Paths`:
- `.claude-plugin/marketplace.json`, `CHANGELOG.md`, `GUIDE.md`, `README.md`, `ROADMAP.md`
- `docs/design/context-cost.md`, `eval-results-5.4.md`, `field-notes-5.4.md`, `smoke-audit-5.4.md`, `trim-audit-checks.md`; `docs/plans/verifier-sprint-plan.md`
- `plugins/shipkit-workflows/` (plugin.json and the commit and migration-plan skills)
- `plugins/shipkit/.claude-plugin/plugin.json`, `agents/reviewer.md`, `hooks/hooks.json`
- Scripts under `plugins/shipkit/scripts/`: `brief.sh`, `checks-match.sh`, `commit-gate.sh`, `guard-commit.sh`, `red-check.sh`, `ship-check.sh`, `verify-run.sh`
- Skills under `plugins/shipkit/skills/`: `escape`, `setup`, `ship` (SKILL.md and reference.md), `spec` (SKILL.md and reference.md)
- The `verify` skills under `plugins/shipkit/stacks/{elixir,rails,static}/.claude/skills/verify/SKILL.md`
- The files under `plugins/shipkit/evals/` other than the README: new reviewer, escape and holdout cases, `intake/limit/case.yaml` and `lib/review-fixture.sh`
- `scripts/grader-check.sh`, `scripts/grader-replies/`, `scripts/kind-probe.sh`, `scripts/kind-replies/`, `scripts/prop.py`

Most of these come from other sprints on this branch. The three files `evals-ledger.sh`, `evals-for-diff.sh` and `evals-map.tsv` are in `Paths` through the scripts that name them.

## Decisions not followed
None. I read the six records and the code:
- The inline `python3` program is about 43 lines, under the 60-line limit.
- Runs are keyed on date and commit.
- The 5.1.0 backfill adds up to 65 cases and 227 runs.
- The map is written by hand, and lint check 19 holds it to the cases.
- The Fired-if commands exit 2 on an unreadable ledger.
- The briefing change, which starts fewer processes and adds no cache, is in `briefing.sh` and `spec-check.sh`.

## Not covered by this review
General bugs, style, performance and security: run `/code-review` for those. I also did not run the test suite, so check 112's output match against `398d1c9` and its CPU timing are unconfirmed.

Requirements: 33 MET, 0 NOT MET, 0 CANNOT TELL (5 waived).
VERDICT: PASS

### 5. Migration rollback
`git diff 398d1c9...HEAD --name-only`, filtered for migration paths and `*.sql` → no match
no migration in the diff
result: PASS — no migration in the diff

### 6. Decisions
All six carry a `**Falsifiability.**` clause with a threshold or event:
- The ledger's JSON is read with python3, its queries with awk: move `append` to a separate script if the inline program passes 60 lines.
- An eval run is the rows that share a date and a commit: add (2) if a release run is refused as already held because a run on the same commit and day was appended first.
- 5.1.0's rows are rebuilt from its page and from the tree it ran: drop them if the tree at `073938c` does not add up to 65 cases and 227 runs.
- The briefing is made cheap by starting fewer processes: take (4) if the briefing on check 30's fixture still takes more than half a second of CPU, best of three.
- The map is written by hand and held to the cases by lint: add (2)'s derivation as a lint warning if a release run shows a case whose score moved on a diff the map did not select it for.
- A Fired-if command composes the ledger's queries, and an error is exit 2: add (2) if more than three records need the same composed command.
result: PASS

### 7. Clean tree
`git status --porcelain`, captured before step 1
empty
result: PASS — nothing uncommitted

### 8. Decisions fired
`sh <plugin root>/scripts/decision-check.sh . --run` → exit 0
Summary line (no FIRED, no ERROR; MANUAL lines omitted here, they are in the run's output):
```
decision-check: 196 decision(s), 0 fired, 19 hold, 177 manual, 0 error(s)
```
result: PASS — no FIRED line
