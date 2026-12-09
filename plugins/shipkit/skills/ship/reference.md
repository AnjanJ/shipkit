# /shipkit:ship — Report format

`.shipkit/releases/<YYYY-MM-DD>-<slug>.md`. The first line is read by scripts and by people in
a hurry: exactly `READY` or `NOT READY`, nothing else on it. Both dates come from `date +%F`.

```markdown
NOT READY

# Ship report: refunds

> Checked on <YYYY-MM-DD> at commit `a1b2c3d` on `feature/refunds`, against base `9f8e7d6`.
> Evidence: 2 of 3 requirements have a cited test; 1 read only.

| # | Step | Result | Reason |
|---|------|--------|--------|
| 1 | Spec check, as shipped | PASS | exit 0 |
| 2 | Tests | PASS | `python3 -m unittest discover -s tests` → exit 0 |
| 3 | Tasks ticked | FAIL | 1 task not ticked: T2 |
| 4 | Independent review | PASS | VERDICT: PASS |
| 5 | Migration rollback | PASS | no migration in the diff |
| 6 | Decisions | PASS | 1 decision, reversal condition concrete |
| 7 | Clean tree | PASS | nothing uncommitted |
| 8 | Decisions fired | PASS | 1 Fired-if command, HOLDS |

Requirements: 3 (1 waived as `[untested]`).
Checks this diff triggered: 1 (1 BROKEN, 0 HELD, 0 CANNOT TELL), reported and not judged.

## To fix before shipping
- Step 3: tick T2 in `.shipkit/specs/refunds/tasks.md` once it is done, or finish it.

## Evidence

### 1. Spec check, as shipped
`sh <plugin root>/scripts/spec-check.sh . refunds --as-shipped` → exit 0
<the script's output>
result: PASS — exit 0
evidence: EVIDENCE refunds tested=2 waived=1 uncited=0
Requirements changed on this branch:
<every line spec-diff.sh printed, or "none">

### 2. Tests
`python3 -m unittest discover -s tests` → exit 0
<the last 20 lines of the test command's output>
result: PASS — exit 0
Ran the change: <each line ship-check.sh printed, or its "no commit" line>

### 3. Tasks ticked
`git grep -n --untracked '^- \[ \]' .shipkit/specs/refunds/tasks.md` → exit 0
<the lines found, or "no line found">
result: FAIL — 1 task(s) not ticked

### 4. Independent review
<the reviewer's whole reply, pasted from review.out — its `## Review:` heading, every requirement row, every section, the count line and the verdict line>

### 5. Migration rollback
`git diff --name-only 9f8e7d6...HEAD` → exit 0
<the migration files found, or "no migration in the diff">
result: PASS — no migration in the diff
<for each migration file, where its rollback is written>

### 6. Decisions
<each live decision's title and its reversal condition, quoted>

### 7. Clean tree
`git status --porcelain --untracked-files=all`, captured before step 1
<its output, or "empty">
result: PASS — nothing uncommitted
<the script's note on any files the gate's own test run left behind>

### 8. Decisions fired
`sh <plugin root>/scripts/decision-check.sh . --run` → exit 0
<every FIRED, HOLDS, MANUAL and ERROR line and the summary line>
result: PASS — no FIRED line
```

Rules:

- One row per step, always all eight, numbered 1 to 8 in the first column.
- `Result` is `PASS`, `FAIL` or `SKIPPED` and nothing else.
- When the first line is `READY`, leave out "To fix before shipping".
- The evidence section is not optional: a result with no evidence under it is not a result.
- The blocks of steps 1, 2, 3, 5, 7 and 8 are pasted from `ship-check.sh`'s `evidence.md`, whole
  and unchanged. Nothing in the evidence is typed from memory.
- The `> Evidence:` line is copied whole from `evidence.md`, where `ship-check.sh` writes it from
  step 1's `EVIDENCE` line: `tested` of `tested + waived + uncited`, and `waived` read only. It is
  never counted or worded by hand.
- The "Checks this diff triggered" line counts the rows of the reviewer's section of that
  name. When the reviewer wrote "None.", the line reads `Checks this diff triggered: 0`.
- Write the plugin's location as `<plugin root>` in commands, never the absolute path: the
  report is committed, and a path from one machine is noise on every other.
