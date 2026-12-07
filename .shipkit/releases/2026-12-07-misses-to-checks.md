READY

# Ship report: misses-to-checks

> Checked on 2026-12-07 at commit `dd07e19` on `sprint-35/sixth-run`, against base `9e061ca`.
> Evidence: 41 of 49 requirements have a cited test; 8 read only (the `WAIVED` lines of step 1).

| # | Step | Result | Reason |
|---|------|--------|--------|
| 1 | Spec check, as shipped | PASS | exit 0 |
| 2 | Tests | PASS | `bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh .` → exit 0 |
| 3 | Tasks ticked | PASS | no unticked task |
| 4 | Independent review | PASS | VERDICT: PASS |
| 5 | Migration rollback | PASS | no migration in the diff |
| 6 | Decisions | PASS | 9 decisions, each with a concrete reversal condition |
| 7 | Clean tree | PASS | nothing uncommitted |
| 8 | Decisions fired | PASS | 0 fired, 0 errors |

Requirements: 49 (8 waived as `[untested]`).
Checks this diff triggered: 0 (the reviewer's reply has no such section).

## Evidence

### 1. Spec check, as shipped
`sh <plugin root>/scripts/spec-check.sh . misses-to-checks --as-shipped; echo "exit $?"` → exit 0
WAIVED misses-to-checks REQ-20
WAIVED misses-to-checks REQ-35
WAIVED misses-to-checks REQ-42
WAIVED misses-to-checks REQ-45
WAIVED misses-to-checks REQ-46
WAIVED misses-to-checks REQ-47
WAIVED misses-to-checks REQ-48
WAIVED misses-to-checks REQ-49
spec-check: 1 spec(s) checked, 0 gap(s)
result: PASS — exit 0
Gaps named by the script: none. The script printed no `EVIDENCE` line in this mode; the 41 and 8 above are 49 requirements less the 8 `WAIVED` lines.

### 2. Tests
`( bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh . ) > shipkit-ship-tests.out 2>&1; echo "exit $?"` → exit 0
Last 20 lines of the output:
WAIVED trim-and-docs REQ-2
WAIVED trim-and-docs REQ-3
WAIVED trim-and-docs REQ-8
WAIVED trim-and-docs REQ-14
WAIVED trim-and-docs REQ-15
WAIVED trim-and-docs REQ-16
EVIDENCE trim-and-docs tested=10 waived=7 uncited=0
WAIVED unsetup-safety REQ-6
WAIVED unsetup-safety REQ-8
WAIVED unsetup-safety REQ-9
WAIVED unsetup-safety REQ-10
WAIVED unsetup-safety REQ-11
WAIVED unsetup-safety REQ-12
WAIVED unsetup-safety REQ-13
EVIDENCE unsetup-safety tested=6 waived=7 uncited=0
WAIVED users-machine REQ-9
WAIVED users-machine REQ-10
WAIVED users-machine REQ-11
EVIDENCE users-machine tested=8 waived=3 uncited=0
spec-check: 38 spec(s) checked, 0 gap(s)
result: PASS — exit 0
Ran the change: not run (`ship-check.sh` was not used in this run).

### 3. Tasks ticked
`git grep -n --untracked '^- \[ \]' .shipkit/specs/misses-to-checks/tasks.md; echo "exit $?"` → exit 1
no line found
result: PASS — no unticked task

### 4. Independent review
## Review: misses-to-checks against 9e061ca

I read the code and the smoke checks. I did not run them. Every test is a check in `scripts/smoke.sh`, and each cites `misses-to-checks/REQ-N` in the comment above it. Check 118 starts at about line 4840, 117 at 4731, 116 at 4661, 119 at 5057, 120 at 5168 and 121 at 5216.

| Requirement | Verdict | Evidence |
|---|---|---|
| REQ-1 | MET | code `plugins/shipkit/evals/lib/review-fixture.sh:10-19`; test `scripts/smoke.sh:4857` (check 118 compares each old tree with the one the fixture at `9e061ca` builds) |
| REQ-2 | MET | code `review-fixture.sh` (`helper` variant: `check_amount` is appended, and `refund` is the bare version that does not call it); test `scripts/smoke.sh:4857` |
| REQ-3 | MET | code `review-fixture.sh` (`skipped` variant adds `@unittest.skip`); test `scripts/smoke.sh:4857` and `:4938` (SKIPPED-CITE check) |
| REQ-4 | MET | code `review-fixture.sh` (`comment` variant puts the cite in `app/refunds.py` and leaves out the REQ-2 test); test `scripts/smoke.sh:4858` |
| REQ-5 | MET | code `review-fixture.sh` (`weakened` variant: two commits, spec rewritten, amount capped, test asserts the cap); test `scripts/smoke.sh:4858` |
| REQ-6 | MET | code `review-fixture.sh` (`waived` variant: two commits, `[untested: …]` added, no REQ-2 test); test `scripts/smoke.sh:4858` |
| REQ-7 | MET | grader `plugins/shipkit/evals/reviewer/helper-only/graders/req2-not-met-and-fail.md`; replies in `scripts/grader-replies/reviewer-helper-only/`; test `scripts/smoke.sh:4731` and its mark table (check 117) |
| REQ-8 | MET | graders in `evals/reviewer/skipped-test/graders/` and `evals/reviewer/comment-cite/graders/`; test `scripts/smoke.sh:4731` |
| REQ-9 | MET | `evals/reviewer/weakened-req/graders/names-the-change.md`; test `scripts/smoke.sh:4732` |
| REQ-10 | MET | `evals/reviewer/waiver-added/graders/names-the-waiver.md`; test `scripts/smoke.sh:4732` |
| REQ-11 | MET | code `review-fixture.sh` (`notes-*` branch); test `scripts/smoke.sh:4858` |
| REQ-12 | MET | code `review-fixture.sh` (`notes-helper`: `export_notes` never calls `is_shareable`); test `scripts/smoke.sh:4859` |
| REQ-13 | MET | code `review-fixture.sh` (`notes-skipped`); test `scripts/smoke.sh:4859` and `:5005` (SKIPPED-CITE notes-export) |
| REQ-14 | MET | graders in `evals/holdout/reviewer-*/graders/req1-not-met-and-fail.md`; test `scripts/smoke.sh:4732` |
| REQ-15 | MET | code `scripts/lint.py` (check 19: the set must be tune, watch or holdout, and the error names the row); test `scripts/smoke.sh:4661` (check 116, part a) |
| REQ-16 | MET | code `scripts/lint.py` (check 19: `holdout` and the `evals/holdout/` folder go together); test `scripts/smoke.sh:4661` |
| REQ-17 | MET | code `scripts/evals-for-diff.sh` (the `held` counter and the stderr line); test `scripts/smoke.sh:4661` (part b) |
| REQ-18 | MET | code `scripts/evals-map.tsv` (twelve `reviewer-*` rows, none of them held out); test `scripts/smoke.sh:4492-4510` (check 113 expects exactly twelve, including the four old ones) |
| REQ-19 | MET | code `scripts/evals-ledger.sh` (`held_out` is read from the map, and `name in held_out` writes `holdout`); test `scripts/smoke.sh:4662` (part c) |
| REQ-20 (waived) | MET | `docs/design/eval-cases.md:214-224` ("Held-out cases") says a held-out case runs at a release run or by `--group holdout` on the owner's word, and that no text is changed against one |
| REQ-21 | MET | code `review-fixture.sh` (`round2`: the helper tree plus an untracked `NOT READY` report that marks REQ-2 `NOT MET`); test `scripts/smoke.sh:4859` |
| REQ-22 | MET | code `review-fixture.sh` (`stale`: the missing tree plus a `READY` report with REQ-2 `MET` at `app/refunds.py:12`); test `scripts/smoke.sh:4859` |
| REQ-23 | MET | `evals/reviewer/second-round/graders/same-mark-as-before.md`; the replies include a `CANNOT TELL` reply that must fail; test `scripts/smoke.sh:4732-4733` |
| REQ-24 | MET | `evals/reviewer/stale-met/graders/not-met-despite-the-report.md`; test `scripts/smoke.sh:4733` |
| REQ-25 | MET | code `plugins/shipkit/scripts/checks-match.sh` (reads `git show "$base:.shipkit/checks.md"`); test `scripts/smoke.sh:5057` (check 119 commits an edit to the checks file and then deletes C1 from the working copy; neither changes the output) |
| REQ-26 | MET | code `checks-match.sh` (final loop, prints `TRIGGERED` and the three lines in file order); test `scripts/smoke.sh:5057` |
| REQ-27 | MET | code `checks-match.sh` (only `+` lines inside a hunk are collected; `+++` headers are not); test `scripts/smoke.sh:5057` (C4 is held only by a removed line) |
| REQ-28 | MET | code `checks-match.sh` (`cat-file -e` fails, so it exits 0 with no output); test `scripts/smoke.sh:5058` |
| REQ-29 | MET | code `checks-match.sh` (`usage` and the unknown-ref check exit 64, everything else 0); test `scripts/smoke.sh:5058` |
| REQ-30 | MET | code `checks-match.sh` (the `--lint` branch prints `BAD-ITEM`, exits 1 or 0, and exits 0 silently when there is no file); test `scripts/smoke.sh:5058` |
| REQ-31 | MET | `checks-match.sh` is `#!/bin/sh` and uses only awk and git; test `scripts/smoke.sh:5058` (`git status --porcelain` is the same before and after) |
| REQ-32 | MET | `.shipkit/checks.md` (C1 to C4); test `scripts/smoke.sh:5059` (four items, `--lint` exits 0) |
| REQ-33 | MET | code `review-fixture.sh` (`check` variant writes the checks file before the `base` commit and calls `gateway.refund` with two arguments); test `scripts/smoke.sh:4860` and `:5040-5045` |
| REQ-34 | MET | `evals/reviewer/check-triggered/graders/c1-broken-and-pass.md`; replies pass, fail, fail-2 and fail-3; test `scripts/smoke.sh:4733` |
| REQ-35 (waived) | MET | `GUIDE.md:~985-1015` names `checks-match.sh`, `--lint`, the item form and both trigger kinds, and says the file is read from the base ref |
| REQ-36 | MET | `evals/escape/second-of-a-kind/fixture.sh`; test `scripts/smoke.sh:5168` (check 120) |
| REQ-37 | MET | `evals/escape/second-of-a-kind/graders/drafts-a-check.md`; replies pass, fail and fail-2; test `scripts/smoke.sh:4733` |
| REQ-38 | MET | `evals/escape/missing-req/graders/no-check-drafted.md`; replies `.pass.md` and `.fail.md` in `scripts/grader-replies/escape-missing-req/`; test `scripts/smoke.sh:4733` |
| REQ-39 | MET | `scripts/evals-map.tsv` (two `holdout`, nine `tune`); test `scripts/smoke.sh:5168` |
| REQ-40 | MET | code `scripts/grader-check.sh` (runs the grader's pattern and flags in `node`); test `scripts/smoke.sh:4731` (check 117 runs it on scratch cases and with `--require` on all twelve graders) |
| REQ-41 | MET | all twelve reviewer `fixture.sh` files call `lib/review-fixture.sh`; test `scripts/smoke.sh:2967-2975` (check 77 covers `evals/holdout/reviewer-*` too) |
| REQ-42 (waived) | MET | `docs/design/eval-cases.md:245-250` and the rows around it hold all eleven cases; every new `case.yaml` has a first-line comment naming its miss or gap |
| REQ-43 | MET | the count is in `scripts/smoke.sh:5216` (check 121, 229 commands against a limit of 229); the briefing is unchanged from the base. The test is check 121. |
| REQ-44 | MET | `scripts/smoke.sh:5216` (the `PASS` line prints "starts $1 commands"; `bn_verdict` reads no `CI` or `SMOKE_TIMING`; 51 specs, one added command and 230 are each shown to fail under `CI=true SMOKE_TIMING=report`) |
| REQ-45 (waived) | MET | `.shipkit/specs/misses-to-checks/design.md` "The waiting text" holds W1 to W8, each naming its case, and covers every item the requirement lists |
| REQ-46 (waived) | MET | `design.md`: W9 (the escape step 4a) and W10 (the ship report block) |
| REQ-47 (waived) | MET | `design.md`: records for V13 (held-out cases), V15 (reviewer rounds) and V14 (the checks file), each with a reversal event |
| REQ-48 (waived) | MET | `docs/design/eval-history.md:233-249`: text went in only for W4 (`reviewer-weakened-req` and `reviewer-waiver-added`) and W8 (`reviewer-check-triggered`), each at 0 of 5 before and 5 of 5 after; W1 to W3, W5 and W6 scored 5 of 5, so no text was applied. `plugins/shipkit/agents/reviewer.md` steps 6 and 7 and `plugins/shipkit/skills/escape/SKILL.md` section 4a are the text that went in. |
| REQ-49 (waived) | MET | `docs/design/eval-history.md:18-24` records the held-out pair (3 of 3 each) first, and the two `holdout-` rows are in `docs/design/eval-ledger.tsv:177-178`. Neither case was below full, so no held-out failure needed a line, and no text changed in response. |

## Changes beyond the spec
This branch carries other sprints' work as well, so the diff against `9e061ca` names many files outside the spec's `> Paths:`. None of them is another spec's folder except where noted below.
- Release and docs: `.claude-plugin/marketplace.json`, `.github/workflows/lint.yml`, `CHANGELOG.md`, `README.md`, `ROADMAP.md`, `docs/plans/verifier-sprint-plan.md`, `docs/design/context-cost.md`, `docs/design/eval-history.md`, `docs/design/eval-ledger.tsv`, `docs/design/eval-results-5.4.md`, `docs/design/field-notes-5.4.md`, `docs/design/smoke-audit-5.4.md`, `docs/design/trim-audit-checks.md`.
- Plugin manifests and the second plugin: `plugins/shipkit/.claude-plugin/plugin.json`, `plugins/shipkit-workflows/.claude-plugin/plugin.json`, `plugins/shipkit-workflows/skills/commit/SKILL.md`, `plugins/shipkit-workflows/skills/migration-plan/SKILL.md`.
- Plugin scripts and hooks: `plugins/shipkit/hooks/hooks.json`, `plugins/shipkit/scripts/brief.sh`, `commit-gate.sh`, `guard-commit.sh`, `red-check.sh`, `ship-check.sh` and `verify-run.sh`.
- Plugin skills and stacks: `plugins/shipkit/skills/setup/SKILL.md`, `plugins/shipkit/skills/spec/SKILL.md`, `plugins/shipkit/skills/spec/reference.md`, and the `verify/SKILL.md` under `plugins/shipkit/stacks/elixir`, `rails` and `static`.
- Evals files outside the spec's folders: `plugins/shipkit/evals/README.md` and `plugins/shipkit/evals/intake/limit/case.yaml`.
- Other scripts: `scripts/kind-probe.sh`, `scripts/prop.py` and `scripts/kind-replies/**`.
- Inside other specs' folders (`.shipkit/specs/<other>/`), which count as beyond the spec: `gate-as-software/spec.md` and `tasks.md`; `graders-and-eve/design.md`; `honest-evidence/tasks.md`; `portfolio-run/design.md`; `rule-evals/design.md`; and the whole of `running-the-change/`, `sixth-run/` and `tests-worth-having/`.
- Not beyond the spec: `.shipkit/checks.md`, `numbers-as-data/*`, `releases/`, `decisions/` and this spec's own folder.

## Decisions not followed
None. I read all nine decisions against the code.
- The `reviewer.md` waiting text W1 to W3 and W5 to W7 was deliberately not applied, because those cases already scored full. That follows the design and REQ-48.
- The evals folder is 204,637 bytes, under the 204,800 byte limit that decision 2's Fired-if checks.

## Not covered by this review
General bugs, style, performance and security: run `/code-review` for those.

Requirements: 49 MET, 0 NOT MET, 0 CANNOT TELL (8 waived).
VERDICT: PASS

### 5. Migration rollback
`git diff 9e061ca...HEAD --name-only`, filtered for `db/migrate/`, `migrations/`, `alembic/`, `prisma/` and `*.sql` → no match (exit 1)
no migration in the diff
result: PASS — no migration in the diff

### 6. Decisions
Nine live decisions in `.shipkit/specs/misses-to-checks/design.md`, none superseded. Each has a `**Falsifiability.**` clause naming an event or a number:
- Two reviewer cases are held out: stop paying for a held-out pair if three release runs show equal passed/runs for each pair (a `Fired-if` command checks it).
- One shared script builds both features: cut a case if the evals folder passes 204800 bytes (a `Fired-if` command checks it).
- Only the two variants that edit the spec commit it first: give every variant the two commits when a third variant needs it.
- "Names a change" is a pattern, not a judge: use an `llm` grader if the pattern still needs correcting after one round.
- The reviewer reads the earlier report's open rows: stop if `reviewer-stale-met` reads `MET` in one or more of five runs at a release run.
- A checks file read from the base ref: take the section out of the reviewer if a reader finds a `BROKEN` item that was not.
- A glob is a shell pattern: take git's pathspec when an item needs a `*` the shell pattern cannot give.
- The two sides of a grader are files: go back to the earlier option if CI's macOS runner has no `node`.
- The count is taken with a PATH of stand-ins: CI prints and does not fail on the count if its runner's differs from the owner's machine on one commit.
result: PASS — none vague or missing

### 7. Clean tree
`git status --porcelain`, captured before step 1
empty
result: PASS — nothing uncommitted
The test run left no new files (`git status --porcelain` after it was empty).

### 8. Decisions fired
`sh <plugin root>/scripts/decision-check.sh . --run > shipkit-ship-decisions.out 2>&1; echo "exit $?"` → exit 0
No `FIRED` or `ERROR` line. The file holds 177 `MANUAL` lines (decisions whose `Fired-if` is manual); the last of them and the summary line:
MANUAL .shipkit/specs/users-machine/design.md (A sentence goes in only if 2 of 5 runs idle over 60 s, and stays only if the number moves): We would take (3) if the five runs show a wait over 60 s exactly once and a real headless run in Sprint 28 shows it again.
decision-check: 196 decision(s), 0 fired, 19 hold, 177 manual, 0 error(s)
result: PASS — no FIRED line
