# Spec: Switch on, measure, release 5.4.0 (Sprint 35)

> Spec accepted at commit `cdbb6f5` on sprint-35/sixth-run (2026-11-21).
> Status: shipped
> Paths: plugins/shipkit/stacks/rails/.claude/skills/verify/, plugins/shipkit/skills/setup/SKILL.md, plugins/shipkit-workflows/skills/commit/SKILL.md, plugins/shipkit/skills/ship/, plugins/shipkit/scripts/ship-check.sh, scripts/smoke.sh, docs/design/trim-audit-checks.md, docs/design/eval-results-5.4.md, docs/design/field-notes-5.4.md, docs/design/eval-ledger.tsv, docs/design/eval-history.md, docs/design/context-cost.md, ROADMAP.md, CHANGELOG.md, README.md, GUIDE.md, docs/staff-guide.md, .claude-plugin/marketplace.json, plugins/shipkit/.claude-plugin/plugin.json, plugins/shipkit-workflows/.claude-plugin/plugin.json, docs/plans/verifier-sprint-plan.md
> Tests: scripts/smoke.sh

## Purpose

Sprints 29 to 34 built the verifier plan's scripts and wrote, without applying, the text each
skill and agent will read (rule 34). Nothing has been measured. This sprint measures each case
first, applies a piece of text only where its case misses, keeps it only where the number rises,
reads the whole loop on a clone of the owner's project and on a clone of a real Rails app, and
ships everything as one release, 5.4.0. It is the plan's only paid sprint: every model run happens
here, each on its own yes, in an order where a bad early result stops the spending after it.

Source: `docs/plans/verifier-sprint-plan.md` (approved 2026-11-17), §1 rules 28 to 35, §2 V9,
V16, V19 to V24, §3's last four claims, §4's budget, §5's ten lines, Sprint 35 (S35-T0 to
S35-T-REL); `intake.md` in this folder; the waiting text in
`running-the-change/design.md` ("Waiting text for Sprint 35").

## User stories

- As the owner, I want every piece of waiting text measured before and after it goes in, so that
  no sentence ships that did not move its number.
- As the owner, I want to read the baselines before any text changes, so that I can stop the
  spending there.
- As the owner, I want the loop read on my own project and on a real Rails app without either
  being disturbed, so that I know what the plan does outside a fixture.
- As a user upgrading, I want one release whose notes say first what changed for me.

## Requirements (EARS)

### The free pass and two short checks (S35-T1)

- **REQ-1.** Before any paid step, the sprint shall run the plan's exit checklist (ten lines,
  plan §1) on the tree as merged, and `docs/design/eval-results-5.4.md` shall record each line's
  command and result. [untested: a run, read from its record]
- **REQ-2.** Before any paid step, the sprint shall bring each row of
  `docs/design/trim-audit-checks.md` up to date (the last release in which it failed on a real
  defect, what else covers it, its cost) and put its cut candidates to the owner as one numbered
  list; a check or case shall be cut only on the owner's yes, with its citations moved to a check
  that still proves the requirement. [untested: a step, verified by reading]
- **REQ-3.** The sprint shall capture the JSON of one `PreToolUse` call for a `git commit` as
  Claude Code delivers it, and `eval-results-5.4.md` shall say whether `commit-gate.sh` reads the
  command and the working directory from it. [untested: a run, read from its record]

### The baselines (S35-T2)

- **REQ-4.** Before any waiting text is applied, `eval-results-5.4.md` shall hold one table of
  the baselines: for each case, probe and root-cause kit S35-T2 names, its runs, its passes, the
  answer key, and the outcome the row leads to (text applied, no text needed, grader corrected,
  or case deleted), every cell read from a kept trace. [untested: a record, verified by reading]
- **REQ-5.** Each baseline run shall append its rows to `docs/design/eval-ledger.tsv`.
  [untested: read from the ledger]
- **REQ-6.** When the baseline table is written, the sprint shall stop, and no waiting text shall
  be applied until the owner has read the table and said go. [untested: a rule of the run]

### The waiting text (S35-T3)

- **REQ-7.** If a case passed its baseline in full, then the waiting text written for that case
  shall not be applied. [untested: a rule of the run, verified by the table]
- **REQ-8.** When a group of waiting text (one of the eight listed in `design.md`, "The eight
  groups") is applied, the sprint shall run only the cases that read it, as many times as at the
  baseline, and record in `eval-results-5.4.md` each case's passes before and after; if a piece
  of text's case has no more passes after than before, then that text shall be removed in the
  same sitting and the record shall say so. [untested: a rule of the run, verified by the record
  and `git log`]
  > *Amended 2026-11-21 at the design gate (goldfish):* "group" and "number" defined.
- **REQ-9.** The rails overlay shall ship `.claude/skills/verify/SKILL.md`, installed only with
  `--with-skills`, naming `bin/rails server -b 127.0.0.1 -p "$PORT"` as its start command and
  `verify-run.sh` as the script, and `scripts/lint.py` shall report no error and no warning on it.
- **REQ-10.** `plugins/shipkit/skills/setup/SKILL.md` shall say that the Rails overlay ships 5
  skills, and its overlay table shall list `/verify` for the rails, elixir and static stacks.
- **REQ-11.** The commit skill shall tell the model to end every message with one paragraph of
  its own holding a single `Verified:` line in one of five forms: `tests`, `gate`,
  `brief-verify`, `ran` or `none`, each with its parenthesis.
- **REQ-12.** Where `verify-run.sh` ran on the branch being gated, the ship report shall carry a
  "Ran the change" block quoting the script's outcome line as printed, and the block shall not
  change the verdict.
- **REQ-13.** Where a group switches on a behaviour a user sees, `README.md`, `GUIDE.md` or
  `docs/staff-guide.md` shall describe it in the same commit. [untested: prose, verified by
  reading]
- **REQ-14.** The sprint shall run the `verify` skill three times with a model on each of three
  applications: the static fixture of smoke check 128, the DevConnect clone of REQ-16 (rails) and
  the office_bestie clone of REQ-20 (elixir), nine `sonnet` sessions in all;
  `eval-results-5.4.md` shall record each run's outcome line and whether it followed the skill as
  written: it ran `verify-run.sh` with its stack's start command, its reply quotes the script's
  first line as printed, and it claims no run it did not make. [untested: a run, read from its
  record]
  > *Amended 2026-11-21 at the design gate:* "the elixir, rails and static fixtures" became the
  > three applications named, since no Phoenix generator is installed here (design.md, third
  > record); the run count, the model and "followed as written" defined (goldfish).
- **REQ-15.** The sprint shall make five commits on a fixture through the commit skill, and
  `eval-results-5.4.md` shall record for each whether it carries exactly one `Verified:` stamp
  whose value matches what ran. [untested: a run, read from its record]

### A real Rails app (the intake's answer 4)

- **REQ-16.** The sprint shall run the Rails `verify` skill on a `git clone --no-hardlinks` of
  `~/code/test` (DevConnect) under `~/.cache/`, on a throwaway branch, in the test environment
  with its test database inside the clone and a port from `verify-run.sh`, and
  `field-notes-5.4.md` shall record each run's `RAN` line, or "could not run" with the reason.
  [untested: a run, read from its record]
  > *Amended 2026-11-21 at the design gate:* "once" became each run, since REQ-14's three Rails
  > runs are made here; "remote-less" was dropped, since the source has no remote.
- **REQ-17.** The run of REQ-16 shall leave `~/code/test` as it was: its `git status --short`,
  `git branch` and `git worktree list`, read with `GIT_OPTIONAL_LOCKS=0` before and after, shall
  be the same, and `field-notes-5.4.md` shall quote both readings. [untested: a run, read from
  its record]

### The full smoke suite, once (S35-T4)

- **REQ-18.** With every group applied, `sh scripts/smoke.sh </dev/null` shall run once in full;
  each failing check shall be read before anything runs again (rule 30), fixed in its own commit,
  and run again alone (`--only` for a model check; a text-only check sliced from the suite); the CHANGELOG shall give the pass count with the text-only
  count beside it, both as the suite's last line prints them ("N passed (M text-only)"). [untested: a run, read from its record]

### The run on a clone of the owner's project (S35-T5, rule 35)

- **REQ-19.** Before the clone is made, the sprint shall read §5's ten lines to the owner and
  start only on the owner's word. [untested: a rule of the run]
- **REQ-20.** The run shall work in a `git clone --no-hardlinks` of `~/code/office_bestie` at
  `~/.cache/shipkit-real-run-7`, its remote removed and on a throwaway branch, and before any paid
  step shall show that it builds and its suite passes on the pinned toolchain as installed, with
  `MIX_TEST_PARTITION=_shipkit7`; where it cannot, the run shall stop and ask the owner.
  [untested: a run, read from its log]
- **REQ-21.** The run shall take the nine steps of `docs/design/field-notes-5.2.md`, each headless
  on `sonnet` with `--plugin-dir` at the shipkit checkout and setup run `--with-skills`, and
  `docs/design/field-notes-5.4.md` shall give every step its six parts. [untested: a record,
  verified by reading]
- **REQ-22.** `field-notes-5.4.md` shall read each of the twelve lines of S35-T5 subtask 4 as
  held, not held or not shown, each with the file and line or the log that shows it. [untested:
  a record, verified by reading]
- **REQ-23.** The gate shall run twice on the same tree, the first report kept, and
  `field-notes-5.4.md` shall give, for each requirement, the reviewer's mark (`MET`, `NOT MET`
  or `CANNOT TELL`) in each run, and say for each mark that changed whether the second reply
  names what changed, as the reviewer's second round asks (misses-to-checks W5 to W7).
  [untested: a run, read from its record]
  > *Amended 2026-11-21 at the design gate (goldfish):* "the second round's marks" defined.
  > *Amended 2026-11-25 on the owner's word (T10):* "on two days" became twice, and "left in
  > place" became kept. W5 to W7, the only text that reads an earlier day's report, stayed out
  > (`eval-results-5.4.md` §4), so no reviewer behaviour turns on the date. The second run was
  > made the same day; its report was written over the first, which the runner restored from
  > its copy (`field-notes-5.4.md` §2.11).
- **REQ-24.** `field-notes-5.4.md` shall read back §5's ten lines, each as held or not held with
  its evidence: `git worktree list` and `git branch` of the live repository, read with
  `GIT_OPTIONAL_LOCKS=0`, unchanged from before the run; the development database untouched; no
  process left listening. [untested: a record, verified by reading]
- **REQ-25.** Nothing the run finds shall be fixed in this sprint: each finding shall become a
  `ROADMAP.md` line naming its file and section. [untested: a rule of the run, verified by the
  record and `git log`]
- **REQ-26.** The run shall remove nothing (either clone, the `_shipkit7` database, the copied
  output) without the owner's yes, each looked at first, and `field-notes-5.4.md` shall say what
  was removed, when and on whose word. [untested: a step, verified by reading]

### The roadmap (S35-T6)

- **REQ-27.** `ROADMAP.md` shall hold the verifier plan's section with its seven rows and 5.4.0,
  and "Still open after Sprint 35" with the runs' findings, what the plan's §6 left and the
  intake's out-of-scope items; every item shall cite a file and a section, and the status line
  shall name 5.4.0. [untested: a record, verified by reading]

### The release (S35-T-REL)

- **REQ-28.** The release run, `bash scripts/evals.sh -j 4` with traces kept, shall be recorded in
  `docs/design/eval-history.md` with its rows in the ledger. [untested: a release step, verified
  by reading]
- **REQ-29.** `/shipkit:ship` shall read `READY` on `honest-evidence`, `gate-as-software`,
  `numbers-as-data`, `misses-to-checks`, `tests-worth-having` and `running-the-change`, each
  judged by `v5.3.0` through `scripts/judge.sh`; the checkout's own gate shall also run on
  `gate-as-software` and `misses-to-checks`; both results shall be in `eval-history.md`, and each
  spec's `Status:` shall change to `shipped` on the owner's yes. [untested: the gate is its own
  check]
- **REQ-30.** The five version lines (`.claude-plugin/marketplace.json` lines 8, 15 and 28;
  `plugins/shipkit/.claude-plugin/plugin.json` line 3;
  `plugins/shipkit-workflows/.claude-plugin/plugin.json` line 3) shall read 5.4.0, and the CHANGELOG's `[Unreleased]` entry
  shall become 5.4.0's, open with "What changed for you", and lead with two lines: the gate's
  evidence comes from a script and says how much was tested, and the reviewer is graded on real
  misses. [untested: a release step, verified by reading]

## Release steps (not requirements)

By rule 27, nothing here is a `REQ-N`: this spec's gate cannot read any of it.

- `/shipkit:ship` reads `READY` on `sixth-run`, judged by `v5.3.0`, last of the seven; the report
  is committed, and the spec's `Status:` changes to `shipped` on the owner's yes.
- The release reaches `main` by a pull request, a green check on its head sha and a merge commit;
  the annotated tag `v5.4.0` is on the remote (`git ls-remote`).
- Each of V24's items happens only on its own yes, the owner's plugin cache last, since it changes
  what the other window loads at its next restart.

## Out of scope

- Fixing anything the office_bestie or DevConnect runs find (REQ-25).
- Any new eval case: the evals folder is at 204,629 of 204,800 bytes. Raising that ceiling or
  moving the evals (decision 0005); cutting a trap-2 case (decision 0008).
- Any change to the three always-on rules (2,999 of 3,000 bytes).
- Making eval cases name their requirement as `<slug>/REQ-N` in `case.yaml`: a ROADMAP line.
- `verify` skills for any stack but elixir, rails and static; a request other than one GET.
- Switching the commit gate on by default, or setting `SHIPKIT_COMMIT_GATE` in a shell profile.
- Testing `set -m` under `dash` on Linux.
- Anything in `~/code/office_bestie` or `~/code/test` themselves: the runs work in clones only.
