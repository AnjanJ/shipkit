# Tasks: Switch on, measure, release 5.4.0 (Sprint 35)

One commit per task. The steps are in `docs/plans/verifier-sprint-plan.md` under Sprint 35
(S35-T0 to S35-T-REL); the groups are in `design.md`, "The eight groups". **Paid runs, each on the
owner's yes (rule 15):** T2 (about $0.10), T3 (about $14 to $18), the after-runs of T4 to T7 and
of the other specs' groups (about $10 to $17), T9 (about $3 to $4), T10 (about $2 to $8), T-REL
(about $27 to $31). T0 and T1 make no model call. Nothing under `plugins/` is edited while a paid
run is in progress. Every scratch copy and clone is removed on the owner's yes, after it is read.

The other six specs' waiting tasks fall between these, each ticked in its own `tasks.md` in the
commit that does it: misses-to-checks T14 (groups 1 and 4), gate-as-software T7 and
honest-evidence T10 (group 2, with this spec's T4), honest-evidence T11, gate-as-software T8 and
tests-worth-having T10 (groups 3 and 5), gate-as-software T9 (group 7, with this spec's T6),
numbers-as-data T10 (group 8), gate-as-software T10 (in T2), tests-worth-having T11 (in T10),
numbers-as-data T9 and misses-to-checks T15 (in T-REL).

- [x] **T0** Write the sprint spec (S35-T0) → REQ-1 to REQ-30, the spec itself
  - Files: .shipkit/specs/sixth-run/
  - Test: `sh plugins/shipkit/scripts/spec-check.sh . sixth-run --as-open` → 0 gaps; `sh plugins/shipkit/scripts/decision-check.sh . --run` → no FIRED or ERROR; `bash scripts/lint.sh` → 0/0; every `shall` read against rule 27
  - After: none
  - Done when: 0 gaps; lint 0/0; the owner's approval of the requirements and the design in the thread; stamped at `cdbb6f5`, `Status: open`; `sh scripts/smoke.sh --no-model </dev/null` exit 0
- [x] **T1** `ship-check.sh` prints "Ran the change" under step 2 (design, first record) → REQ-12
  - Files: plugins/shipkit/scripts/ship-check.sh, scripts/smoke.sh
  - Test: scripts/smoke.sh check 107 (`ship-check`), extended: on the finished-feature fixture, a commit stamped `Verified: ran (RAN 200 /health)` puts `Ran the change:` and `<sha> ran (RAN 200 /health)` under step 2's result line in `evidence.md`, and step 2's result is unchanged; with no such stamp, the "no commit" line. Shown failing before the script changes
  - After: T0
  - Done when: `sh scripts/smoke.sh --no-model </dev/null` → exit 0, check 107 `PASS` (`--only` takes model checks only); `sh -n scripts/smoke.sh`; check 133 `PASS` (no check added, so no row added)
- [x] **T2** The free pass, the prune, the hook call (S35-T1) → REQ-1, REQ-2, REQ-3
  - Files: docs/design/eval-results-5.4.md, docs/design/trim-audit-checks.md, scripts/smoke.sh
  - Test: the exit checklist's ten lines on the tree as merged; each row of `trim-audit-checks.md` brought up to date and its candidates put to the owner as one numbered list; then, on the owner's yes, one short headless session whose `git commit` call's `PreToolUse` JSON is captured (gate-as-software T10's session, the tag's plugin loaded from a worktree, is made in the same sitting)
  - After: T1
  - Done when: `eval-results-5.4.md` holds the ten lines' commands and results, the captured JSON and whether `commit-gate.sh` reads its command and cwd; each cut made only on the owner's yes, with its citations moved; `sh scripts/smoke.sh --no-model </dev/null` exit 0 after any cut; lint 0/0
- [x] **T3** The baselines: one batch, one table, one stop (S35-T2) → REQ-4, REQ-5, REQ-6
  - Files: docs/design/eval-results-5.4.md, docs/design/eval-ledger.tsv
  - Test: none: one batch of S35-T2's runs on the owner's yes, traces kept, read from the traces
  - After: T2
  - Done when: the table has no empty cell, each row with its answer key and its outcome; the rows are in the ledger; the owner's go on the table is in the thread before any group's commit
- [x] **T4** Group 2: the report template's "Ran the change" line → REQ-12
  - Files: plugins/shipkit/skills/ship/reference.md
  - Test: scripts/smoke.sh check 29 (`ship-gate`), as gate-as-software T7 extends it: step 2's block in the model's report, `Ran the change:` lines included, is found line for line in `ship-check.sh`'s `evidence.md`
  - After: T3
  - Done when: the line is under `### 2. Tests` in the template, in the commit of group 2 or the one after it; group 2's three gates on the fixture are read; `bash scripts/lint.sh` → 0/0
- [x] **T5** Group 6: the commit skill's `Verified:` paragraph, and five commits → REQ-11, REQ-15
  - Files: plugins/shipkit-workflows/skills/commit/SKILL.md, scripts/smoke.sh, docs/design/eval-results-5.4.md, GUIDE.md
  - Test: scripts/smoke.sh check 131 (`commit-gate`), extended, text-only: `commit/SKILL.md` names the five forms `tests (`, `gate (`, `brief-verify (`, `ran (`, `none (` and the paragraph of its own. Shown failing before the text goes in; then five commits through the skill on a scratch fixture, on the owner's yes
  - After: T4
  - Done when: `sh scripts/smoke.sh --no-model </dev/null` → exit 0, check 131 `PASS`; `eval-results-5.4.md` gives each of the five commits' stamp and whether it matches what ran; lint 0/0
- [x] **T6** Group 7: the Rails `verify` skill, setup's count and table → REQ-9, REQ-10
  - Files: plugins/shipkit/stacks/rails/.claude/skills/verify/SKILL.md, plugins/shipkit/skills/setup/SKILL.md, scripts/smoke.sh, docs/design/context-cost.md
  - Test: scripts/smoke.sh checks 130 (`verify-skills`, gains `vk_one rails` with check 67's arguments), 67 (`skills-flag`, 5 skills) and 69 (`skills-cut`, 5 and `ships 5 skills`). Shown failing before the skill and setup's text go in
  - After: T5
  - Done when: `sh scripts/smoke.sh --no-model </dev/null` → exit 0, checks 67, 69 and 130 `PASS`; `context-cost.md` gives the Rails skill's bytes; lint 0/0
- [x] **T7** The `verify` runs on the static fixture and the DevConnect clone → REQ-14, REQ-16, REQ-17
  - Files: docs/design/eval-results-5.4.md, docs/design/field-notes-5.4.md
  - Test: none: `~/code/test` read with `GIT_OPTIONAL_LOCKS=0` (`git status --short`, `git branch`, `git worktree list`); `git clone --no-hardlinks` into `~/.cache/shipkit-rails-run-7`, a throwaway branch; Ruby 4.0.6's `bin` first on `PATH`; `bundle check` (a miss stops for the owner's word); `RAILS_ENV=test bin/rails db:prepare`; then, on the owner's yes, three `sonnet` sessions of the `verify` skill there and three on check 128's static fixture; `~/code/test` read again
  - After: T6
  - Done when: `eval-results-5.4.md` gives six runs' outcome lines and whether each followed the skill as written; `field-notes-5.4.md` gives the three Rails `RAN` lines (or "could not run" and why) and both readings of `~/code/test`, identical
- [x] **T8** The groups' record: before and after, and the text that came out → REQ-7, REQ-8, REQ-13
  - Files: docs/design/eval-results-5.4.md, README.md, GUIDE.md, docs/staff-guide.md
  - Test: none: read from the ledger and `git log` once group 8 is committed
  - After: T7
  - Done when: `eval-results-5.4.md` has, for each of the eight groups, each case's passes before and after in the same run count, and each piece of text removed for no gain with its commit; no text went in for a case at full baseline; each behaviour a group switched on is in `README.md`, `GUIDE.md` or `docs/staff-guide.md`
- [x] **T9** The full smoke suite, once (S35-T4) → REQ-18
  - Files: CHANGELOG.md, docs/design/eval-results-5.4.md
  - Test: `sh scripts/smoke.sh </dev/null` once, on the owner's yes; each failure read from its output first (rule 30), fixed in its own commit, then that check alone: `--only` for a model check, the sliced check for a text-only one
  - After: T8
  - Done when: every check passes, or each failure has its reading and its fix; the CHANGELOG's `[Unreleased]` entry gives the suite's `smoke: N passed (M text-only)` counts
- [x] **T10** The run on a clone of office_bestie (S35-T5, rule 35) → REQ-14, REQ-19, REQ-20, REQ-21, REQ-22, REQ-23, REQ-24, REQ-25, REQ-26
  - Files: docs/design/field-notes-5.4.md, docs/design/eval-results-5.4.md, ROADMAP.md
  - Test: none: §5's ten lines read to the owner and the start on their word; the live repository's `git worktree list` and `git branch` read with `GIT_OPTIONAL_LOCKS=0`; the clone, its remote removed, a throwaway branch; `mise exec -- mix deps.get`, compile and `MIX_ENV=test MIX_TEST_PARTITION=_shipkit7 mise exec -- mix test`, the count recorded; the nine steps headless on `sonnet` with `--plugin-dir`, setup `--with-skills`; the elixir `verify` skill three times; each step's output copied to `~/.cache/shipkit-real-run-7-out/` as it ends; the gate on two days
  - After: T9
  - Done when: every step has its six parts; the twelve lines each read; the marks of both days per requirement; §5's ten lines read back with evidence; each finding a ROADMAP line; the clones, the `_shipkit7` database and the copies removed on the owner's yes, each looked at first, and said so
- [x] **T11** The roadmap for the plan after (S35-T6) → REQ-27
  - Files: ROADMAP.md
  - Test: `bash scripts/lint.sh` → 0/0; every new item read for a file and a section
  - After: T10
  - Done when: the plan's section has its seven rows and 5.4.0; "Still open after Sprint 35" holds the runs' findings, the plan's §6 and the intake's out-of-scope items; the status line names 5.4.0
- [x] **T-REL** Release 5.4.0 (S35-T-REL, V22, V24) → REQ-28, REQ-29, REQ-30
  - Files: .claude-plugin/marketplace.json, plugins/shipkit/.claude-plugin/plugin.json, plugins/shipkit-workflows/.claude-plugin/plugin.json, CHANGELOG.md, README.md, ROADMAP.md, docs/design/eval-history.md, docs/design/eval-ledger.tsv, docs/design/trim-audit-checks.md
  - Test: the prune list read again; `bash scripts/evals.sh -j 4` on the owner's yes, traces kept, the held-out pair's numbers written first; then `scripts/judge.sh <slug> <base> --yes` on the six specs, one at a time, and the checkout's own gate on `gate-as-software` and `misses-to-checks`
  - After: T11
  - Done when: the run in `eval-history.md` and its rows in the ledger; the six `READY` by the judge and both of the checkout's results in `eval-history.md`; each spec `shipped` on the owner's yes; the five version lines read 5.4.0; the CHANGELOG entry opens "What changed for you" with its two lead lines
  - Note (2026-12-07): ticked before this spec's own gate, so its task check can pass, as 5.2.0 did (`4e2afc2`). Each spec's `Status: shipped` waits on the owner's yes after that gate.

## Found on the way

Not fixed here; each goes to the ROADMAP in T11 with its file and section.

- `commit-gate.sh:38,48` and `guard-commit.sh:25` match the text `git commit`, so a commit written
  `git -c <key>=<value> commit` passes both hooks unseen; `guard-commit.sh:16` names only
  `git -C dir commit` among its limits (T2, `eval-results-5.4.md` §3).
- `claude plugin eval` keeps one `--case` filter: T3's first batch passed eight `--case`
  arguments and only the last case ran (`~/.cache/shipkit-sixth-run-t3/a.log`, "1 case(s)").
  `scripts/evals.sh:60-64` (`--for-diff`) builds the same repeated `--case` command, so a diff
  that picks several cases runs one. The smoke check for `--for-diff` uses a stand-in tool and
  cannot see it. T3 ran each case on its own.
- The smoke fixtures' `git commit`s are signed through the owner's own git settings (1Password):
  when the agent refused, seven model-free checks failed together in one run (T3,
  `eval-results-5.4.md` §4). The suite could set `commit.gpgsign=false` for its fixtures.
- gate-as-software T10 stays open: T2's session showed the tag's plugin root from a worktree, but
  with its own prompt on `haiku`, not the command `judge.sh` prints; the release gates read it.

## After the gate

Not tasks: by rule 27 this spec's gate cannot read them.

- `/shipkit:ship sixth-run`, judged by `v5.3.0`, last of the seven; the report committed; the
  spec `shipped` on the owner's yes.
- A pull request, a green check on its head sha, a merge commit, the annotated tag `v5.4.0` on the
  remote (`git ls-remote`), each on the owner's yes.
- V24's items, each on its own yes: the clones and kept traces; the owner's plugin cache to
  5.4.0 last.
