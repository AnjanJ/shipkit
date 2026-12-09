---
description: "The ship gate: eight checks on one spec'd feature (spec-check, tests, tasks, an independent reviewer, migration rollback, decisions, clean tree, no decision fired) and a report that starts READY or NOT READY. TRIGGER when: the user asks if a feature is ready. DO NOT TRIGGER when: it has no spec."
user-invocable: true
argument-hint: "<feature-slug> [base-ref]"
---

<!-- Runs INLINE (no context: fork) on purpose: it starts the `reviewer` agent, and only the
     main session starts agents (decision 0006). It may also ask the user for the test command
     and for permission to mark the spec shipped. -->

# /shipkit:ship — Is It Ready? With Evidence

Run the gate on one feature and write down what you found. The answer is `READY` or
`NOT READY`, and every step carries the evidence a reader needs to check it without trusting
you. This skill **never** deploys, pushes, merges, tags, or edits code. On `NOT READY` it
lists what to fix and stops.

Arguments: $ARGUMENTS — `<feature-slug> [base-ref]`

- `<feature-slug>` — the spec at `.shipkit/specs/<feature-slug>/`. No such spec: say so and stop.
- `[base-ref]` — where the feature's work started. Default: `git merge-base HEAD <default branch>`
  (`main`, or `master`). State the base you used.

`<plugin root>` below is in the `shipkit: plugin root is …` context line.

## Before step 1

Run `sh "<plugin root>/scripts/ship-check.sh" . <slug> <base>` once, adding `--test
'<command>'` only when the user gave a test command. Its first line is the scratch directory;
keep it, every later path is inside it. The script runs steps 1, 2, 3, 7 and 8 and lists step
5's migration files, and writes a block for each to `evidence.md` there. Do not run those
commands yourself and do not retype a block.

## The gate — eight steps, in this order

Do **every** step even after one fails: the report must show the whole picture. Record each as
`PASS`, `FAIL` or `SKIPPED`, with the reason, and keep the evidence: the exact command and the
last lines of its output. **Never record a result for a command you did not run.**

| # | Step | How | PASS means |
|---|------|-----|-----------|
| 1 | Spec check, as shipped | `ship-check.sh`'s block, read from `evidence.md` | its `result:` line says `PASS` |
| 2 | Tests | `ship-check.sh`'s block, read from `evidence.md` | its `result:` line says `PASS` |
| 3 | Tasks ticked | `ship-check.sh`'s block, read from `evidence.md` | its `result:` line says `PASS` |
| 4 | Independent review | Start the **`reviewer`** agent (below); write its reply to `review.out` in the scratch directory, then read the file | its last line is `VERDICT: PASS` |
| 5 | Migration rollback | `ship-check.sh`'s list; for each file it names, is the way to roll it back written down? | no migration, or a written rollback |
| 6 | Decisions | Every live decision in `design.md` has a concrete reversal condition | none is vague or missing |
| 7 | Clean tree | `ship-check.sh`'s block, read from `evidence.md` | its `result:` line says `PASS` |
| 8 | Decisions fired | `ship-check.sh`'s block, read from `evidence.md` | its `result:` line says `PASS` |

Notes on the steps:

- **A command step's result** is the script's `result:` line. If it reads `FAIL — no test
  command known`, ask the user for the command once and run the script again with `--test`; if
  no user is present, the step stays `FAIL`.
- **Step 1 — changed requirements.** Step 1's result is `spec-check`'s exit code alone. The
  lines under "Requirements changed on this branch" mean requirements changed on this branch;
  paste them, and do not fail the step for them.
- **Searches.** Use the Grep tool or, in Bash, `git grep -n`, `-E` for alternation, and never
  write `\|`: a shell's search command can be an alias for another program, and `git grep` reads
  the same on every machine. Step 3 adds `--untracked`: plain `git grep` skips a `tasks.md` that
  was never committed and exits 1, which would read as PASS.
- **Step 4 — the reviewer.** Start the `reviewer` agent (`shipkit:reviewer`) and give it
  **only** the slug and the base ref — for example: "Review the spec `refunds` against the base
  ref `a1b2c3d`." Do not tell it what was built, what you think of it, or what the other steps
  showed: its value is that it has not heard any of that. When its reply arrives, `Write` it,
  whole and unchanged, to `review.out` in the scratch directory (`Write` takes a literal path
  and expands no variable), and paste the report's review block from that file.
  A reply pasted from a file arrives whole; one copied from memory arrives as a summary (the
  4.7.0 and 4.9.0 gates both did that, where the template asks for every line).
  A reply with no `VERDICT:` line is not a review: start the reviewer once more with the same
  two facts, and use that reply.
  `VERDICT: FAIL`, or a second reply with no verdict line, is `FAIL`.
- **Step 5 — migrations.** The script lists each changed migration file. "Written
  down" means a `down`/reverse in the migration itself, or a rollback note in the spec or the
  pull request. A migration with neither is `FAIL`.
- **Step 6 — decisions.** Read each `## Decision:` in `design.md` that is not marked
  superseded. Its reversal condition must be a metric, an event or a threshold. "If it turns
  out wrong" or no clause at all is `FAIL`; name the decision. An honest "no clear reversal
  condition identified" is `PASS`. No `design.md`, or no decisions: `PASS — none recorded`.
- **Step 7 — the tree.** Uncommitted work is not shipped work. The script reads the tree as it
  was before any step ran; an earlier report for the same slug does not count against it, and
  files the test run left behind are a note, not a failure.
- **Step 8 — decisions fired.** A `FIRED` line is `FAIL`; name the decision. The result stays
  `NOT READY` until the owner writes a superseding record (`/shipkit:decide`) or says to
  proceed — then record `PASS — owner said to proceed` with the `FIRED` line quoted. If no user
  is present, it stays `FAIL`.

## The report

Write `.shipkit/releases/<YYYY-MM-DD>-<slug>.md` in the shape in @reference.md. Its **first
line is exactly `READY` or `NOT READY`** — `READY` only if all eight steps are `PASS`. A
`SKIPPED` step makes it `NOT READY`. Then the `> Evidence:` line, copied whole from
the one `evidence.md` holds, the table of eight results, the commit sha, and the evidence for every step:
for steps 1, 2, 3, 5, 7 and 8, each block pasted whole from `evidence.md`. Then run `sh "<plugin
root>/scripts/ship-check.sh" --clean <the scratch directory>`: the report holds its content.
Writing the report and removing that directory are the only changes you make.

Then tell the user, in a few lines: the first line of the report, the evidence line, each step
that did not pass and what would fix it, and where the report is. When `evidence.md`
holds the sentence "The result rests on reading alone: no requirement has a test.", say it in those words. If the capture from before step 1 holds an
untracked report for this slug with an earlier date, say that the new report supersedes it, by
its path, and leave it: deleting it, or keeping it out of the commit, is the user's call.

## After a READY result

Ask the user whether to set the spec's `> Status:` to `shipped`. Name each requirement the
report lists under "Requirements changed on this branch" in the question, so the yes is given
knowing what changed. Change that one line **only** after a yes. If no user is present, do not change it; say that it is still `open`.

## What this skill never does

- Deploy, push, merge, tag, or open a pull request.
- Edit code, tests, the spec's requirements, or `tasks.md` — not even to tick a box or fix a
  finding. It reports; the fixing is separate work.
- Record `PASS` without the evidence in the report.
- Let the reviewer hear anything but the slug and the base ref.
