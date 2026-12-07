READY

# Ship report: running-the-change

> Checked on 2026-12-07 at commit `6e48f87` on `sprint-35/sixth-run`, against base `49a3284`.
> Evidence: 26 of 35 requirements have a cited test; 9 read only (waived as `[untested]`: REQ-12, 14, 16, 17, 27, 28, 29, 33, 34). The `EVIDENCE running-the-change` line itself was not printed by the single-slug run; the counts are the reviewer's and the 9 `WAIVED` lines'.

| # | Step | Result | Reason |
|---|------|--------|--------|
| 1 | Spec check, as shipped | PASS | exit 0, 0 gaps |
| 2 | Tests | PASS | `bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh .` → exit 0 |
| 3 | Tasks ticked | PASS | no unticked line found (exit 1) |
| 4 | Independent review | PASS | VERDICT: PASS |
| 5 | Migration rollback | PASS | no migration in the diff |
| 6 | Decisions | PASS | 12 live decisions, each with a metric or event as its reversal condition |
| 7 | Clean tree | PASS | nothing uncommitted |
| 8 | Decisions fired | PASS | 196 decisions, 0 fired, 19 hold, 177 manual, 0 error |

Requirements: 35 (9 waived as `[untested]`).

## Evidence

### 1. Spec check, as shipped
`sh <plugin root>/scripts/spec-check.sh . running-the-change --as-shipped; echo "exit $?"` → exit 0
```
WAIVED running-the-change REQ-12
WAIVED running-the-change REQ-14
WAIVED running-the-change REQ-16
WAIVED running-the-change REQ-17
WAIVED running-the-change REQ-27
WAIVED running-the-change REQ-28
WAIVED running-the-change REQ-29
WAIVED running-the-change REQ-33
WAIVED running-the-change REQ-34
spec-check: 1 spec(s) checked, 0 gap(s)
```
result: PASS — exit 0

### 2. Tests
`( bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh . ) > shipkit-ship-tests.out 2>&1; echo "exit $?"` → exit 0
Last lines of the output:
```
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
Ran the change: not run (`ship-check.sh` is not a step of this gate's instructions).

### 3. Tasks ticked
`git grep -n --untracked '^- \[ \]' .shipkit/specs/running-the-change/tasks.md; echo "exit $?"` → exit 1
no line found
result: PASS

### 4. Independent review
## Review: running-the-change against 49a3284

I read the code and tests and ran none, as instructed. Test lines are in `/Users/anjan/code/shipkit/scripts/smoke.sh`. Checks 128-133 cite their requirements as `running-the-change/REQ-N`. Check 128 cites REQ-1 to REQ-10 and is the check for REQ-1 to REQ-10 below.

| Requirement | Verdict | Evidence |
|---|---|---|
| REQ-1 | MET | code `plugins/shipkit/scripts/verify-run.sh:126-146` (random port tried until `curl` exits 7, `PORT` exported, background start); test `smoke.sh:5673-5686` (port above 1023 read from the app's environment) |
| REQ-2 | MET | code `verify-run.sh:57-62,136-141`; test `smoke.sh:5673-5685` (A=1, B=2 reach the app) |
| REQ-3 | MET | code `verify-run.sh:152-158`; test `smoke.sh:5688-5691` (a server that starts listening 2 s late is waited for) |
| REQ-4 | MET | code `verify-run.sh:160-169` (probe is on `/shipkit-verify-probe`, the request is made once); test `smoke.sh:5676-5682` (first line, status line, 10 body lines, exactly one `GET /page.html` in the server log) |
| REQ-5 | MET | code `verify-run.sh:154,120-124`; test `smoke.sh:5693-5697` (`EXITED 3`, then `line10` to `line29`, exit 1) |
| REQ-6 | MET | code `verify-run.sh:156`; test `smoke.sh:5699-5702` |
| REQ-7 | MET | code `verify-run.sh:92-118` (process group stopped with TERM then KILL; temp dir removed; `trap` on EXIT, INT, TERM, HUP); test `smoke.sh:5657-5668` (`vr_left` checks processes, TMPDIR and the bystander `sleep 6129`) and `smoke.sh:5724-5733` (INT during the wait) |
| REQ-8 | MET | code `verify-run.sh:120-124,160-169` (app output goes to a file and reaches stdout only through `finish`); test `smoke.sh:5676,5680,5695` (no `NOISE` on stdout, first line is the outcome line) |
| REQ-9 | MET | code `verify-run.sh:40-74` (all checks run before `mktemp` or any start); test `smoke.sh:5704-5717` (7 bad forms, exit 2, stderr non-empty, marker file absent) |
| REQ-10 | MET | code `verify-run.sh:75-76`; test `smoke.sh:5719-5723` (PATH with `sh` and `awk` but no `curl`) |
| REQ-11 | MET | test `smoke.sh:5744-5766` (check 129, ten runs, no server left, TMPDIR empty); code as REQ-1 to REQ-7 |
| REQ-12 (waived) | MET | `verify-run.sh:33-37` says it needs curl, POSIX sh and awk, and that a port taken between pick and start shows as `EXITED` or `NOT-READY`. It adds "nothing else beyond the utilities every POSIX system has", a mild hedge on "and nothing else". |
| REQ-13 | MET | both files exist (`plugins/shipkit/stacks/elixir/.claude/skills/verify/SKILL.md`, `plugins/shipkit/stacks/static/.claude/skills/verify/SKILL.md`); test `smoke.sh:5809-5810` (lint names neither file). `python3 scripts/lint.py` also reports `0 error(s), 0 warning(s)` for the tree. |
| REQ-14 (waived) | MET | elixir skill `SKILL.md:11-23` (`mix phx.server`, plugin root, report the first line as printed, never a run not made); static skill `SKILL.md:11-26` (same, with `python3 -m http.server "$PORT"` as the fallback start command) |
| REQ-15 | MET | test `smoke.sh:5782-5795,5796-5797` (install without the flag leaves no `verify`; with `--with-skills` the file is byte-identical, using the elixir and static arguments) |
| REQ-16 (waived) | MET | `.shipkit/specs/running-the-change/design.md:421-433` (Rails skill text, the `setup/SKILL.md:262` change, checks 67 and 69) |
| REQ-17 (waived) | MET | `docs/design/context-cost.md:21` (Rails 4 skills, 11,758 bytes; the row then adds "5 skills ... since Sprint 35") and `:51-70` (bytes of each `verify` skill). The Rails count of 4 is stated, but beside the later 5. |
| REQ-18 | MET | code `plugins/shipkit/scripts/commit-gate.sh:30-50`; test `smoke.sh:5852-5855,5860` |
| REQ-19 | MET | code `commit-gate.sh:30-34`; test `smoke.sh:5856-5860` (mode unset, `off` and `bogus`) |
| REQ-20 | MET | code `commit-gate.sh:63-71`; test `smoke.sh:5862-5868` |
| REQ-21 | MET | code `commit-gate.sh:67-69`; test `smoke.sh:5869-5875` (including a stamp in the second `-m`) |
| REQ-22 | MET | code `commit-gate.sh:73-77`; test `smoke.sh:5876-5883,5886-5889` |
| REQ-23 | MET | code `commit-gate.sh:74`; test `smoke.sh:5884-5885` |
| REQ-24 | MET | code `commit-gate.sh:63-66`; test `smoke.sh:5890-5896` |
| REQ-25 | MET | code `commit-gate.sh:36,52,59-60`; test `smoke.sh:5897-5904` |
| REQ-26 | MET | code `plugins/shipkit/hooks/hooks.json:41-49` (second command, timeout 5); test `smoke.sh:5917-5944`. The lint clause is held by check 42 (`smoke.sh:1911`, lint clean on a copy of the tree) and by the clean `lint.py` run above, not by check 132 itself. |
| REQ-27 (waived) | MET | `commit-gate.sh:19-27` |
| REQ-28 (waived) | MET | `design.md:312-318` (measured cost, 4.72 ms with the gate unset, on a call that is not a commit) and `design.md:435-446` (waiting text for the `Verified:` line) |
| REQ-29 (waived) | MET | `GUIDE.md:1074-1111` (three modes, the log, both `git log` lines) |
| REQ-30 | MET | code `docs/design/trim-audit-checks.md`; test `smoke.sh:5946-5987` (check 133 reads the rows against `registry()` and `evals-map.tsv`, holds each cell to its form, and fails on a copy with a row removed or a cost in the wrong form) |
| REQ-31 | MET | test `smoke.sh:5965,5981,5983-5985` (a trap-2 case marked `yes` is rejected) |
| REQ-32 | MET | code `trim-audit-checks.md:132` (`2b rules-fallback ... cut 2026-11-20`; 2b is no longer in `smoke.sh`); test `smoke.sh:5966-5968,5982` |
| REQ-33 (waived) | MET | `smoke.sh:421` (8b `incomplete-install`) cites `install-lifecycle/REQ-5`, so the requirement still has a proving check. I did not run `spec-check.sh`. |
| REQ-34 (waived) | MET | `docs/plans/verifier-sprint-plan.md:168-172` |
| REQ-35 | MET | code `plugins/shipkit/scripts/guard-commit.sh:29-32`; test `smoke.sh:734-741` (indented JSON naming the project from another directory exits 2 and names `config/server.key`) |

## Changes beyond the spec
The branch also carries later sprints, so many files outside the spec's `> Paths:` changed:
- `.claude-plugin/marketplace.json`, `CHANGELOG.md`, `README.md`, `ROADMAP.md`
- `docs/design/eval-history.md`, `docs/design/eval-ledger.tsv`, `docs/design/eval-results-5.4.md`, `docs/design/field-notes-5.4.md`, `docs/design/smoke-audit-5.4.md`
- `plugins/shipkit/.claude-plugin/plugin.json`, `plugins/shipkit-workflows/.claude-plugin/plugin.json`
- `plugins/shipkit-workflows/skills/commit/SKILL.md`, `plugins/shipkit-workflows/skills/migration-plan/SKILL.md`
- `plugins/shipkit/agents/reviewer.md`
- `plugins/shipkit/scripts/ship-check.sh`
- `plugins/shipkit/skills/escape/SKILL.md`, `plugins/shipkit/skills/setup/SKILL.md`, `plugins/shipkit/skills/ship/SKILL.md`, `plugins/shipkit/skills/ship/reference.md`, `plugins/shipkit/skills/spec/SKILL.md`, `plugins/shipkit/skills/spec/reference.md`
- `plugins/shipkit/stacks/rails/.claude/skills/verify/SKILL.md` (the spec lists the Rails `verify` skill as out of scope; it came with `sixth-run`)
- `scripts/evals.sh`
- Other specs' folders under `.shipkit/specs/`: `gate-as-software/tasks.md`, `graders-and-eve/design.md`, `honest-evidence/tasks.md`, `misses-to-checks/tasks.md`, `numbers-as-data/design.md` and `tasks.md`, `portfolio-run/design.md`, `rule-evals/design.md`, `sixth-run/*`, `tests-worth-having/tasks.md`

`scripts/lint.py` is in `Paths` and did not change. `plugins/shipkit/evals/README.md` and `plugins/shipkit/evals/intake/limit/case.yaml` are under `evals/` and so are in scope.

## Decisions not followed
None. I read all 12 non-superseded `design.md` decisions against the code:
- `PORT` in the environment
- a random high port probed with `curl`
- one process group stopped as a group
- a probe path of its own
- exit codes 0, 1 and 2
- the skill finding the script through the plugin root line
- the start commands the skills name
- `sed` reading the hook JSON with white space allowed
- blocks counted from the log
- a separate script for the gate
- the audit held to the registry by a smoke check

## Not covered by this review
General bugs, style, performance and security: run `/code-review` for those.

Requirements: 35 MET, 0 NOT MET, 0 CANNOT TELL (9 waived).
VERDICT: PASS

### 5. Migration rollback
`git diff 49a3284...HEAD --name-only`, filtered for `db/migrate/`, `migrations/`, `alembic/`, `*.sql` → 0 files
no migration in the diff
result: PASS — no migration in the diff

### 6. Decisions
Every non-superseded `## Decision:` in `.shipkit/specs/running-the-change/design.md`, with its reversal condition:
- PORT in the environment: "if Sprint 35's run on the clone reads `NOT-READY` because the application ignored `PORT` and no `--env` could make it listen"
- Random high port with `curl`: "if a model-free smoke run … fails REQ-11's ten runs because of a port taken by something else"
- One process group: "if a smoke run finds a process of the static fixture left after a run, or if `dash` refuses `set -m`"
- Readiness probe path: "if a Sprint 35 run reads `RAN` with a status the same request does not give a second later"
- Exit codes 0/1/2: "if … a run treats exit 1 as a fault of the script and does not report its line"
- Plugin root line: "if … one run in three cannot find the script"
- Start commands: "if Sprint 35's three static runs use a start command other than the one this text names"
- `sed` reads hook JSON: "if Sprint 35's captured hook call holds a field this reading gets wrong"
- Blocks counted from the log: "if the log on the owner's machine passes 1 MB"
- Separate script: "if T2 measures `commit-gate.sh` above 15 ms per call on a call that is not a commit"
- Audit table held by a smoke check: "if … no row's 'last failed' column has changed since 5.4.0"
result: PASS — every condition is a metric, an event or a threshold

### 7. Clean tree
`git status --porcelain`, captured before step 1
empty
result: PASS — nothing uncommitted
No earlier report for this slug exists under `.shipkit/releases/`.

### 8. Decisions fired
`sh <plugin root>/scripts/decision-check.sh . --run > shipkit-ship-decisions.out 2>&1; echo "exit $?"` → exit 0
No `FIRED` or `ERROR` line. 19 `HOLDS` lines (decisions 0002, 0003, 0008, 0009 and 15 spec decisions) and 177 `MANUAL` lines; none belongs to this spec's decisions, whose `Fired-if` is `manual` and whose MANUAL lines are in the output file.
```
decision-check: 196 decision(s), 0 fired, 19 hold, 177 manual, 0 error(s)
```
result: PASS — no FIRED line
