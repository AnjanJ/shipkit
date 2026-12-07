READY

# Ship report: tests-worth-having

> Checked on 2026-12-07 at commit `65310e2` on `sprint-35/sixth-run`, against base `6fea503` (given in the request).
> Evidence: 43 of 52 requirements have a cited test; 9 waived as `[untested]`.

| # | Step | Result | Reason |
|---|------|--------|--------|
| 1 | Spec check, as shipped | PASS | exit 0 |
| 2 | Tests | PASS | `bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh .` → exit 0 |
| 3 | Tasks ticked | PASS | no unticked line found (exit 1) |
| 4 | Independent review | PASS | VERDICT: PASS |
| 5 | Migration rollback | PASS | no migration in the diff |
| 6 | Decisions | PASS | 13 decisions, each with a concrete reversal condition |
| 7 | Clean tree | PASS | nothing uncommitted |
| 8 | Decisions fired | PASS | 196 decisions, 0 fired |

Requirements: 52 (9 waived as `[untested]`).

## Evidence

### 1. Spec check, as shipped
`sh <plugin root>/scripts/spec-check.sh . tests-worth-having --as-shipped` → exit 0
WAIVED tests-worth-having REQ-6, REQ-17, REQ-44, REQ-45, REQ-46, REQ-47, REQ-48, REQ-49, REQ-50
spec-check: 1 spec(s) checked, 0 gap(s)
result: PASS — exit 0

### 2. Tests
`( bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh . )` → exit 0
```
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
```
result: PASS — exit 0
Note: the reviewer counted 14 requirements waived; spec-check names 9. Step 1's count is used above.

### 3. Tasks ticked
`git grep -n --untracked '^- \[ \]' .shipkit/specs/tests-worth-having/tasks.md` → exit 1
no line found
result: PASS

### 4. Independent review
## Review: tests-worth-having against 6fea503

I read the spec, design, tasks, the diff and the files. I did not run any tests. The smoke checks are cited by their line in `scripts/smoke.sh`. Citations use the form `tests-worth-having/REQ-N`. REQ-1 to REQ-5, REQ-15, REQ-16 and REQ-20 are cited at smoke.sh:5269 (check 122), and the other smoke citations sit in the comment line at the head of each check.

| Requirement | Verdict | Evidence |
|---|---|---|
| REQ-1 | MET | code `scripts/kind-probe.sh:65` (`scaffold_kinds`), test `scripts/smoke.sh:5275-5282` |
| REQ-2 | MET | code `scripts/kind-probe.sh:65`, test `scripts/smoke.sh:5283-5287` |
| REQ-3 | MET | code `scripts/kind-probe.sh:65`, test `scripts/smoke.sh:5288-5290` |
| REQ-4 | MET | code `scripts/kind-probe.sh:48` (`fresh`), test `scripts/smoke.sh:5292-5298` |
| REQ-5 | MET | code `scripts/kind-probe.sh:450` (`run`), test `scripts/smoke.sh:5299-5306` (stand-in `claude` never called, tree unchanged) |
| REQ-6 (waived) | MET | `scripts/kind-probe.sh:450`. The smoke check at `scripts/smoke.sh:5352-5362` also runs it against a stand-in. |
| REQ-7 | MET | code `scripts/kind-probe.sh:500,623`, test `scripts/smoke.sh:5402-5404` |
| REQ-8 | MET | code `scripts/kind-probe.sh:500`, test `scripts/smoke.sh:5378-5400` (`none`, `uncited` and `e2e+property` rows) |
| REQ-9 | MET | code `scripts/kind-probe.sh:500`, test `scripts/smoke.sh:5385-5387` and `:5405-5422`. The e2e-named file holds a tag plus "not a property test". |
| REQ-10 | MET | code `scripts/kind-probe.sh:500`, test `scripts/smoke.sh:5394-5396` and `:5420` |
| REQ-11 | MET | code `scripts/kind-probe.sh:500`, test `scripts/smoke.sh:5379-5396` |
| REQ-12 | MET | code `scripts/kind-probe.sh:583`, test `scripts/smoke.sh:5397-5399` |
| REQ-13 | MET | `scripts/kind-replies/*/tasks.md` (six files), test `scripts/smoke.sh:5404` |
| REQ-14 | MET | `scripts/kind-replies/property-unnamed/tasks.md`, test `scripts/smoke.sh:5395` |
| REQ-15 | MET | code `scripts/kind-probe.sh:315`, test `scripts/smoke.sh:5318-5339` |
| REQ-16 | MET | code `scripts/kind-probe.sh:450`, test `scripts/smoke.sh:5340-5345` |
| REQ-17 (waived) | MET | `scripts/kind-probe.sh:450`. The smoke check at `scripts/smoke.sh:5355-5362` also exercises it against a stand-in. |
| REQ-18 | MET | code `scripts/kind-probe.sh:626`, test `scripts/smoke.sh:5425-5436` |
| REQ-19 | MET | `scripts/kind-replies/plan-differential.md` and `plan-none.md`, test `scripts/smoke.sh:5425-5427` |
| REQ-20 | MET | code `scripts/kind-probe.sh:46`, test `scripts/smoke.sh:5307-5317` |
| REQ-21 | MET | code `plugins/shipkit/scripts/spec-check.sh:155`, test `scripts/prop.py:217` (`agreement`) with its broken-copy check at `scripts/smoke.sh:5471` |
| REQ-22 | MET | code `plugins/shipkit/scripts/spec-check.sh` (unchanged), test `scripts/prop.py:237`, broken-copy check `scripts/smoke.sh:5472` |
| REQ-23 | MET | code `plugins/shipkit/scripts/spec-check.sh` (unchanged), test `scripts/prop.py:252`, broken-copy check `scripts/smoke.sh:5473` |
| REQ-24 | MET | code `plugins/shipkit/scripts/spec-check.sh` (unchanged), test `scripts/prop.py:267`, broken-copy check `scripts/smoke.sh:5474` |
| REQ-25 | MET | code `plugins/shipkit/scripts/brief.sh:94`, test `scripts/prop.py:296`, broken-copy check `scripts/smoke.sh:5475` |
| REQ-26 | MET | code `scripts/prop.py:34,353,383`, test `scripts/smoke.sh:5455-5462,5468` |
| REQ-27 | MET | code `scripts/prop.py:353` (`derandomize=True`), test `scripts/smoke.sh:5476-5477` |
| REQ-28 | MET | code `scripts/prop.py`, test `scripts/smoke.sh:5463-5475` (five `pr_break` calls, each checks that the copy differs and exit is 1 with `FAIL <name>`) |
| REQ-29 | MET | code `scripts/prop.py:41`, test `scripts/smoke.sh:5478-5482` |
| REQ-30 | MET | code `scripts/prop.py:383`, test `scripts/smoke.sh:5460-5462` |
| REQ-31 | MET | code `.github/workflows/lint.yml:33,63,93,99`, test `scripts/smoke.sh:5493-5510` |
| REQ-32 | MET | code `plugins/shipkit/scripts/red-check.sh:131`, test `scripts/smoke.sh:5557,5571` |
| REQ-33 | MET | code `plugins/shipkit/scripts/red-check.sh:131`, test `scripts/smoke.sh:5565-5567` |
| REQ-34 | MET | code `plugins/shipkit/scripts/red-check.sh:146,166`, test `scripts/smoke.sh:5562-5563` |
| REQ-35 | MET | code `plugins/shipkit/scripts/red-check.sh:166-178`, test `scripts/smoke.sh:5557-5560` |
| REQ-36 | MET | code `plugins/shipkit/scripts/red-check.sh`, test `scripts/smoke.sh:5573-5575` |
| REQ-37 | MET | code `plugins/shipkit/scripts/red-check.sh:151`, test `scripts/smoke.sh:5576-5578` |
| REQ-38 | MET | code `plugins/shipkit/scripts/red-check.sh`, test `scripts/smoke.sh:5579-5581` |
| REQ-39 | MET | code `plugins/shipkit/scripts/red-check.sh:134,144-145`, test `scripts/smoke.sh:5587-5597` |
| REQ-40 | MET | code `plugins/shipkit/scripts/red-check.sh`, test `scripts/smoke.sh:5555,5596-5597` |
| REQ-41 | MET | code `plugins/shipkit/scripts/red-check.sh`, test `scripts/smoke.sh:5557-5559,5593` |
| REQ-42 | MET | code `plugins/shipkit/scripts/red-check.sh`, test `scripts/smoke.sh:5582-5586` |
| REQ-43 | MET | code `plugins/shipkit/scripts/ship-check.sh:241`, test `scripts/smoke.sh:4053,4118,4122` (cited at 4027) |
| REQ-44 (waived) | MET | `GUIDE.md:1022` ("Red at base") gives the four verdict words and says a `--link` folder is shared with the project it points at. It also says the script is run by hand and is not a gate step. |
| REQ-45 (waived) | MET | `.shipkit/specs/tests-worth-having/design.md:548-573` (W1 to W4) |
| REQ-46 (waived) | MET | `.shipkit/specs/tests-worth-having/design.md:575-585` (W5). The diff to the migration skill's SKILL.md does not touch its description. |
| REQ-47 (waived) | MET | design.md V16 record at `:27`, V17 at `:127`, V18 at `:214`, each with a "Falsifiability" reversal line |
| REQ-48 (waived) | MET | `docs/design/eval-history.md:219-222` (W2 and W3 applied after 1 of 5 right; W4 not applied after missing only once; W1 applied with W2 and W3) |
| REQ-49 (waived) | MET | `docs/design/eval-history.md:223` (1 of 3 at baseline, W5 applied, 3 of 3 after) |
| REQ-50 (waived) | MET | `docs/design/eval-history.md:174` (`RED-AT-BASE`, 24.8 s, on the clone) |
| REQ-51 | MET | code `plugins/shipkit/scripts/brief.sh:154-155`, test `scripts/smoke.sh:5621-5626` |
| REQ-52 | MET | code `plugins/shipkit/scripts/brief.sh:137`, test `scripts/smoke.sh:5627-5628` |

## Changes beyond the spec
The spec's `> Tests:` line names `scripts/smoke.sh` and `scripts/prop.py`, so I did not list `scripts/smoke.sh`. Everything below is neither under `> Paths:` nor under `.shipkit/` outside another spec's folder. Most of it looks like other sprints on this branch. Several are skill and agent files, which the spec's Out of scope names (its T10 covers only `reference.md` and the migration skill).
- `.claude-plugin/marketplace.json`
- `CHANGELOG.md`, `README.md`, `ROADMAP.md`
- `docs/design/context-cost.md`, `docs/design/eval-history.md`, `docs/design/eval-ledger.tsv`, `docs/design/eval-results-5.4.md`, `docs/design/field-notes-5.4.md`, `docs/design/smoke-audit-5.4.md`, `docs/design/trim-audit-checks.md`
- `docs/plans/verifier-sprint-plan.md`
- `plugins/shipkit/.claude-plugin/plugin.json`, `plugins/shipkit-workflows/.claude-plugin/plugin.json`
- `plugins/shipkit-workflows/skills/commit/SKILL.md`, `plugins/shipkit-workflows/skills/migration-plan/SKILL.md`
- `plugins/shipkit/agents/reviewer.md`
- `plugins/shipkit/evals/README.md`, `plugins/shipkit/evals/intake/limit/case.yaml`
- `plugins/shipkit/hooks/hooks.json`
- `plugins/shipkit/scripts/commit-gate.sh`, `plugins/shipkit/scripts/guard-commit.sh`, `plugins/shipkit/scripts/verify-run.sh`
- `plugins/shipkit/skills/escape/SKILL.md`, `plugins/shipkit/skills/setup/SKILL.md`, `plugins/shipkit/skills/ship/SKILL.md`, `plugins/shipkit/skills/ship/reference.md`, `plugins/shipkit/skills/spec/SKILL.md`, `plugins/shipkit/skills/spec/reference.md`
- `plugins/shipkit/stacks/elixir/.claude/skills/verify/SKILL.md`, `plugins/shipkit/stacks/rails/.claude/skills/verify/SKILL.md`, `plugins/shipkit/stacks/static/.claude/skills/verify/SKILL.md`
- `scripts/evals-map.tsv`, `scripts/evals.sh`
- Other specs' folders, which count as beyond the spec: `.shipkit/specs/gate-as-software/tasks.md`, `graders-and-eve/design.md`, `honest-evidence/tasks.md`, `misses-to-checks/tasks.md`, `numbers-as-data/design.md` and `tasks.md`, `portfolio-run/design.md`, `rule-evals/design.md`, all four files of `running-the-change/`, and all four files of `sixth-run/`.

## Decisions not followed
None. I checked these decisions against the code:
- the probe outside the suite
- the reader's tag-then-words rule
- one fixture
- the migration fixture
- Hypothesis pinned with `derandomize` and `database=None` (`scripts/prop.py:34,353`)
- both CI jobs
- agreement read from `CONFLICT` lines, with no new mode
- `red-check.sh` run by hand with every verdict exiting 0
- the detached worktree in a `mktemp` template directory (`red-check.sh:134-146`)
- one run for all listed files
- the repeated citation search
- `--link` as symlinks
- the suggestion as the last line of `evidence.md` (`ship-check.sh:241`)

## Not covered by this review
General bugs, style, performance and security: run `/code-review` for those.

Requirements: 52 MET, 0 NOT MET, 0 CANNOT TELL (14 waived).
VERDICT: PASS

### 5. Migration rollback
`git diff --name-only 6fea503...HEAD` filtered for migration paths → none of the 76 files match
result: PASS — no migration in the diff

### 6. Decisions
Each live decision in design.md and its falsifiability clause (13 decisions, none superseded):
- Measure first, with a probe outside the suite — add the table unmeasured if fewer than 4 of 5 …
- The reader goes by a tag, then a short list of words — replace the word list on a stated count of the fifteen `--read` lines
- One fixture holds the three requirements — split in three if in all 5 baseline runs …
- The migration fixture carries both versions and the changelog — move to a real library if 2 or more of 3 baseline runs …
- Hypothesis, at one version, same inputs every run — move to (3) if `pip install hypothesis==6.170.16` fails in either CI job
- The properties run in both CI jobs — take the step out of one job if a property fails there only
- Agreement is read from `CONFLICT` lines — add (2) if a difference between the two parsers' ids or files is found
- `red-check.sh` is run by hand — becomes an observed step of `ship-check.sh` when the Sprint 35 clone run gives the right verdict in under five minutes
- Base tree is a detached worktree — move to (2) if a signal-ended run leaves a line in `git worktree list`
- One run of the suite with all listed files — add (2) if a reading is `RED-AT-BASE` while a file alone gives `GREEN-AT-BASE`
- `red-check.sh` repeats the citation search — one shared file when the citation rule next changes
- `--link` links, never copies — copy if one run leaves the linked project unable to build or test
- Suggestion is the last line of `evidence.md` — move it if a Sprint 35 report drops it or puts it inside a step's block
result: PASS — each is an event, metric or threshold

### 7. Clean tree
`git status --porcelain`, captured before step 1
empty
result: PASS — nothing uncommitted

### 8. Decisions fired
`sh <plugin root>/scripts/decision-check.sh . --run` → exit 0
No FIRED line. MANUAL lines for this spec's decisions (all other MANUAL lines are in the run's output, not repeated):

MANUAL .shipkit/specs/tests-worth-having/design.md (Measure first, with a probe outside the suite): We would add the table unmeasured, as (2), if fewer than 4 of the 5 baseline runs in Sprint 35 leave a `tasks.md` that `--read` can read.
MANUAL .shipkit/specs/tests-worth-having/design.md (The reader goes by a tag, then by a short list of words): We would replace the word list if, on the fifteen lines `--read` prints for the five baseline task lists in Sprint 35, its fourth field differs from the owner's reading on 2 or more.
MANUAL .shipkit/specs/tests-worth-having/design.md (One fixture holds the three requirements): We would split the fixture in three, as (2), if in all 5 baseline runs the three requirements read alike: all three `right`, or all three `missed`.
MANUAL .shipkit/specs/tests-worth-having/design.md (The migration fixture carries both versions and the changelog): We would move to a real library, as (2), if 2 or more of the 3 baseline runs end without a plan, or with a plan that says the changelog could not be read.
MANUAL .shipkit/specs/tests-worth-having/design.md (Hypothesis, at one version, with the same inputs on every run): We would move to (3) if `pip install hypothesis==6.170.16` fails in either CI job, or the step that runs `prop.py` takes more than 120 seconds there in two runs running.
MANUAL .shipkit/specs/tests-worth-having/design.md (The properties run in both CI jobs): We would take the step out of one job if a property fails there only and the owner rules the fix out of this plan; the record then names the awk and the input.
MANUAL .shipkit/specs/tests-worth-having/design.md (Agreement is read from `CONFLICT` lines, with no new mode): We would add (2) if a difference between the two parsers' ids or files is found by other means, a smoke check or an escape record, on an input this generator can make.
MANUAL .shipkit/specs/tests-worth-having/design.md (`red-check.sh` is run by hand, and every verdict exits 0): It becomes an observed step of `ship-check.sh` when the run on the clone of the owner's project in Sprint 35 gives the right verdict in under five minutes.
MANUAL .shipkit/specs/tests-worth-having/design.md (The base tree is a detached worktree in a directory of its own): We would move to (2) if a run of `red-check.sh` that ended on a signal it can catch leaves a line in `git worktree list`.
MANUAL .shipkit/specs/tests-worth-having/design.md (One run of the suite with all the listed files): We would add (2), as an option, if a reading is `RED-AT-BASE` while one of its listed files, copied in alone, gives `GREEN-AT-BASE`.
MANUAL .shipkit/specs/tests-worth-having/design.md (`red-check.sh` repeats the citation search): We would move the search into one file that both scripts read when the citation rule next changes: a third exclusion, or a second line like `> Tests:`.
MANUAL .shipkit/specs/tests-worth-having/design.md (`--link` links a folder, and never copies it): We would copy, as (2), if one run with `--link` leaves the project it was pointed at unable to build or to run its tests until the folder is rebuilt.
MANUAL .shipkit/specs/tests-worth-having/design.md (The suggestion is the last line of `evidence.md`): We would move the line if a ship report written in Sprint 35 by `gate-as-software`'s T7 drops it or puts it inside a step's block.
decision-check: 196 decision(s), 0 fired, 19 hold, 177 manual, 0 error(s)
result: PASS — no FIRED line
