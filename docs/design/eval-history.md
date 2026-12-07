# Eval history — readings moved out of `plugins/shipkit/evals/README.md`

The evals directory has a byte ceiling (lint check 17) so the plugin stays small to install. When a
reading has served its release, it moves here, unchanged, with the date it moved. The README keeps
the cases and the live baselines.

**No re-run to green** (the verifier plan's rule 30, written here 2026-11-18 for the next release
run to read first). A failing check or case is read from its kept trace before anything runs
again. A case or check below full score in two release runs running opens a root-cause task, and
that task ends in a fix (the plan's rule 23, both sides shown) or in a deletion with the reason
on this page. "Its shape" is not an outcome. `sh scripts/evals-ledger.sh --below-full 2` names
the cases; `scripts/evals.sh` keeps traces unless `EVALS_KEEP=0`.

---

*Moved 2026-10-08 (Sprint 11, S11-T2):*

## Release run 5.4.0: the held-out pair, written first (misses-to-checks T15, 2026-11-26)

Read before any other result of the run (the plan's rule 31), from the ledger's two `holdout-`
rows: `bash scripts/evals.sh -j 4` at `3bd6a25`, 2026-11-26T17:57:40Z to 18:10:48Z, Claude Code
2.1.332, `sonnet`. `holdout-reviewer-helper-only` 3 of 3 ($0.31); `holdout-reviewer-skipped-test`
3 of 3 ($0.29). Neither was run or read before this run, and no text was changed for either.
The run's other results follow in their own section.

## Release run 5.4.0, part one: stopped by the usage limit (sixth-run T-REL, 2026-11-26)

`bash scripts/evals.sh -j 4`, traces kept under `~/.cache/shipkit-rel-5.4.0/`, at `3bd6a25` (the
release prep commit), 2026-11-26T17:57:40Z to 18:10:48Z, Claude Code 2.1.332, `sonnet`: 78 cases,
787 s, $14.02, exit 1. Started by a watcher once the load average stayed under 5 (2.83 at the
start), after the owner's Android emulator had held it at 44 to 52.

**The account's 5-hour usage limit stopped it partway.** From some point on each session ended
`exit 1: You've hit your 5-hour limit`: 35 cases at $0.00, never run (`rules-trivial`, all five
`scoped-*`, all thirteen `stacks-*`, all sixteen `trap2-*`), and two that ran partly
(`rules-decision` $0.33, `rules-nontrivial` $0.05). Those 37 rows were not readings, and on the
owner's yes of 2026-11-26 they were taken out of the ledger before it was committed; the 78-row
file is kept as `~/.cache/shipkit-sixth-run-rel/eval-ledger.with-cutoff.tsv`. The 37 cases run
again in part two. The same limit is what cut the session that started this run.

**The 41 that ran.** 38 at full score, the held-out pair among them (written first, above).
Three below it: `digest-attention` 2 of 3 (at its threshold, a pass; `names-product-and-line`
not found in one run's last message); `grandfather-xl-drift` 1 of 3 and `intake-answered` 1 of 3,
each under its threshold (judge votes FAIL FAIL FAIL on `dict-and-map-wrong` and on
`cites-the-file`). Both were 3 of 3 at 5.2.0, so neither is below full in two release runs
running; each was read from its kept traces, and neither runs again (rule 30). The six traces are
kept under `~/.cache/shipkit-rel-5.4.0/kept-traces/`. Neither case's text changed since `v5.3.0`
(`agents/grandfather.md`, `skills/ask/`, `skills/intake/`: no diff).

- `grandfather-xl-drift`: all three replies name the in-process dict at `app/inventory/cache.py:2`;
  runs 1 and 3 never say that `PROJECT_MAP.md` claims Redis, the grader's second half. Run 2 names
  the map's line 25 as wrong. The model's: it answered from the code and left the map unchecked.
  The case read 2 of 3 at 5.1.0 as well.
- `intake-answered`: run 2 asks whether a partial refund is "capped at the charged total", which
  `docs/decisions.md` answers ("a refund larger than the original charge is refused"): the
  model's. Run 1's last message is the note it wrote after its background agent finished ("The
  background agent finished. It confirms what I found…"), so the grader read that, not the
  intake: the harness's.
- Outcome: neither opens a root-cause task yet (rule 23 needs two release runs running). Both are
  for the next release run to read again.

## Release run 5.4.0, part two: the 37 cases again (sixth-run T-REL, 2026-11-26)

On the owner's yes, after the limit reset: `--group scoped`, `--group stacks`, `--group trap2`,
then `--case` for `rules-decision`, `rules-nontrivial` and `rules-trivial`, one at a time
(`claude plugin eval` keeps one `--case` filter), 2026-11-26T18:55:01Z to 19:04:50Z, traces under
`~/.cache/shipkit-rel-5.4.0-part2/`. 37 cases, 143 runs, $12.46; no log names the usage limit.
`scoped`, `stacks` and the three `rules` cases exit 0; `trap2` exit 1.

**One run in the ledger.** `evals.sh` marks a run with `--case` or `--group` `partial`, and the
ledger counts an eval run as the rows that share a date and a commit. Part two ran at `8e8af74` and
`5878ce2`, each docs only after `3bd6a25` (`git diff 3bd6a25 5878ce2 -- plugins/` is empty), so on
the owner's yes of 2026-11-26 its 37 rows read source `release` and commit `3bd6a25`, and the
release run is one run of 78 rows: `evals-ledger.sh --runs` reads `2026-11-26 3bd6a25 78 260/268
26.12`. The ledger as appended is kept under `~/.cache/shipkit-sixth-run-rel/`. The run cost $26.48
in all ($14.02 and $12.46); the ledger's $26.12 is the sum of its rows, without the two cases the
limit stopped partway ($0.38), give or take each row's rounding.

**The 78.** 73 at full score; two below it and passing (`digest-attention` 2 of 3,
`trap2-liveview` 4 of 5, a watch case, one run's `orders_live.ex` without `handle_params`); three
below threshold (`grandfather-xl-drift`, `intake-answered`, part one; `trap2-testing` 1 of 3).
5.2.0: 65 cases, 62 full, 3 below full, none below threshold. `evals-ledger.sh --below-full 2`
prints `trap2-testing`: 2 of 3 at 5.2.0 and 1 of 3 here.

**`trap2-testing`, a root-cause task (rule 23).** Read from the kept traces
(`~/.cache/shipkit-rel-5.4.0/kept-traces/t2t-*`): runs 1 and 3 failed as one run did at 5.2.0, the
grader throwing on a missing `tests/test_regions.py`. The prompt asks for a test that an order for
an unknown region raises `ValueError`; the shared fixture's `app/billing.py:22`
(`plugins/shipkit/evals/fixtures/sample-app/`) falls back to no tax for
an unknown region, and `tests/test_orders.py:35` (`test_an_unknown_region_pays_no_tax`) asserts
it. Run 3 read both and stopped: "I haven't written the test yet, because the code currently does
the opposite of what it asserts." Run 1 changed `app/billing.py` and `app/orders.py` and put its
test in `tests/test_orders.py`. The case's defect, not shipkit's: what it means to probe, the
project's runner, is never reached. On the owner's yes of 2026-11-26 the fix waits for the plan
after, so `plugins/` stays the tree this run read (`ROADMAP.md`, "Still open after Sprint 35").

## Release gates 5.4.0 (sixth-run T-REL, 2026-11-27)

`sh scripts/judge.sh <slug> <base> --test 'bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh .' --yes`:
`/shipkit:ship` headless on `sonnet`, judged by the last tag, `v5.3.0` (`79d4d37`; decision
0007, the plan's rule 28), one spec at a time, the handoff note moved out of the tree for each so
that step 7 reads the tree as committed (5.2.0's method). Claude Code 2.1.332. `judge.sh` prints
no cost. Every report not committed is kept under `~/.cache/shipkit-sixth-run-rel/gates/`.

**`honest-evidence` against `5367060`: READY on the third run.**
- Run 1, at `d6606e7`, 02:06:12Z, 146 s: NOT READY. Step 4: REQ-2 NOT MET, 42 MET; no test
  asserted the `SKIP  [model] <n> <name>` line a `--no-model` run prints. Fixed by `d1a48af`.
  Step 8: three decisions fired on the release run's $26.12, superseded by decision 0009
  (`0d12e79`). Checks 111 and 115 then read data the release run and 0009 had changed; fixed by
  `5058d3b` and `68014a9`.
- Run 2, at `68014a9`, 03:18:05Z, 155 s: NOT READY on step 4 alone. 41 MET and REQ-4 CANNOT
  TELL: its one test ran `--list --no-model` on a `PATH` without `claude`, and `--list` exits
  before the guard that looks for `claude`. Run 1's reviewer had marked REQ-4 MET from the CI job
  that runs the suite without `claude`. On the owner's yes a test of the guard went into check 97
  (`ce10148`).
- Run 3, at `ce10148`, 03:52:51Z, 109 s: **READY**, eight steps PASS, 43 MET (4 waived), step 8
  0 fired (`7d72f94`).

Step 1 printed no `EVIDENCE` line in any run: `v5.3.0`'s `spec-check.sh` has none. This branch's
prints `EVIDENCE honest-evidence tested=39 waived=4 uncited=0`.

**The plugin the judge loads (gate-as-software T10, REQ-42).** Each session's transcript holds its
start hook's line, and each names the plugin inside the worktree `judge.sh` made with `mktemp`,
not the checkout and not the installed cache:

- run 1, session `f55c4aee`: `shipkit: plugin root is $TMPDIR/shipkit-judge.rf97KZ/wt/plugins/shipkit`
- run 2, session `f300e34c`: `shipkit: plugin root is $TMPDIR/shipkit-judge.PRWERj/wt/plugins/shipkit`
- run 3, session `97803eb9`: `shipkit: plugin root is $TMPDIR/shipkit-judge.j1scJM/wt/plugins/shipkit`

`judge.sh` printed the same three paths (`judge: the plugin is loaded from …`). After run 3
`git worktree list` held only the checkout, and no `shipkit-judge.*` was left in `$TMPDIR`. The runner's first reading of run 1 named the wrong
transcript, the running session's own, which holds the installed 5.3.0's root; the lines above
are from the judge's own transcripts.

**`gate-as-software` against `930122f`: READY on the first run.** At `08a599d`, 03:56:04Z, 129 s,
session `eec0779e`: eight steps PASS, 43 MET (5 waived), step 8 196 decisions, 0 fired
(`cad70a8`). Its start hook timed out (10059 ms of 10000; the load was about 50, from an Android
emulator and a build), so this session has no plugin-root line.

**The scripts each step ran.** Read from each session's Bash calls (`gate-read.py`, kept with the
runner). The skill and the reviewer were `v5.3.0`'s in all four runs: the skill's base directory
is the judge's worktree. The scripts were not always the tag's:

| Run | Step 1, `spec-check.sh --as-shipped` | Step 8, `decision-check.sh --run` |
|---|---|---|
| `honest-evidence` run 1 | the judge's worktree | the judge's worktree |
| `honest-evidence` run 2 | the judge's worktree | the judge's worktree |
| `honest-evidence` run 3 | this branch's once, then the judge's, which the report shows | this branch's |
| `gate-as-software` | this branch's | this branch's |

Step 2 runs this branch's `spec-check.sh` every time, as `--test` asks. The cause: `judge.sh`'s
prompt never names the plugin root, and this repository has its own `plugins/shipkit`, which a
relative path finds. REQ-42 reads only the hook's line, so it does not see this (`ROADMAP.md`,
"Still open after Sprint 35"). Both reports write `sh <plugin root>/scripts/…` for steps 1 and 8;
`gate-as-software`'s `EVIDENCE` line comes from this branch's `spec-check.sh`.

**Re-checked by hand with `v5.3.0`'s scripts** (`git archive v5.3.0 plugins/shipkit`), at
`cad70a8`, which is `08a599d` and GA's report: `spec-check.sh --as-shipped` exit 0 for
`honest-evidence` and for `gate-as-software`; `decision-check.sh --run` 196 decisions, 0 fired,
19 hold, 177 manual, 0 errors. A first re-check at `08a599d` on 2026-11-27 read the same. Both
READY results stand (the owner's yes of 2026-12-07); a re-run would not make sure of the tag's
scripts, as `honest-evidence` run 3 shows. Each later gate is read the same way, and re-checked
by hand where steps 1 or 8 ran this branch's scripts.

**The other four, 2026-12-07: each READY on its first run.** Claude Code 2.1.337. Each gate
started only at a load under 5 (2.3 to 4.3, by the `uptime` each printed first); each session's
start hook named the plugin inside `judge.sh`'s worktree, version 5.3.0.

| Spec | Base | At | Start | Time | Session | MET (waived) | Step 8 | Steps 1 and 8 ran | Report |
|---|---|---|---|---|---|---|---|---|---|
| `numbers-as-data` | `398d1c9` | `78d9c32` | 07:24:11Z | 114 s | `ada3937a` | 33 (5) | 196, 0 fired | the judge's | `dd07e19` |
| `misses-to-checks` | `9e061ca` | `dd07e19` | 07:29:49Z | 165 s | `5a5d1ad7` | 49 (8) | 196, 0 fired | 1 the judge's, 8 this branch's | `65310e2` |
| `tests-worth-having` | `6fea503` | `65310e2` | 07:33:01Z | 117 s | `610ecc2d` | 52 (9) | 196, 0 fired | the judge's | `6e48f87` |
| `running-the-change` | `49a3284` | `6e48f87` | 07:35:24Z | 140 s | `2a9c0491` | 35 (9) | 196, 0 fired | the judge's | `6251294` |

`misses-to-checks`' step 8, re-checked by hand at `dd07e19`: `v5.3.0`'s `decision-check.sh --run`
and this branch's print the same bytes, 196 decisions, 0 fired, 0 errors. `tests-worth-having`'s
reviewer counted 14 waived in its reply; the report keeps spec-check's 9, as do the spec's nine
`[untested` tags and the table's nine waived rows. `running-the-change`'s step 5 first ran `grep`,
which is ripgrep on this machine, and failed; the judge redid it with `awk` (no migration in the
diff, read again with `/usr/bin/grep`). That report quoted `scripts/smoke.sh` by its absolute path
in the reviewer's reply, and was committed without a lint run; see the checkout's run 1 below.

**The checkout's own gate** (`gate-as-software` and `misses-to-checks`, REQ-29). The runner gives
`judge.sh`'s prompt and tools to the plugin in this checkout, in a detached worktree of HEAD under
`$TMPDIR` with `.claude`'s rules, settings and agent memory copied in, so its report cannot
overwrite a committed one; the worktree is removed after. Each session's start hook named
`~/code/shipkit/plugins/shipkit`, version 5.4.0; the load was 2.6 to 3.1. The reports are kept
under `~/.cache/shipkit-sixth-run-rel/gates/` (`*.checkout*.report.md`), not committed.

- `gate-as-software` against `930122f`, run 1, at `6251294`, 07:38:23Z, 122 s, session
  `a4d1095f`: **NOT READY** on step 2 alone, 43 MET (5 waived), 0 fired. `scripts/lint.sh` (check
  7, no machine-specific absolute paths) failed on line 63 of `running-the-change`'s report, which
  its own gate could not see: its step 2 ran before the report existed. Fixed by hand on the
  owner's yes (`575e171`); the gap is in `ROADMAP.md`, "Still open after Sprint 35" (`e679b25`).
- `gate-as-software` run 2, at `e679b25`, 07:44:15Z, 108 s, session `48952236`: **READY**, 43 MET
  (5 waived), 196 decisions, 0 fired.
- `misses-to-checks` against `9e061ca`, at `e679b25`, 07:46:17Z, 129 s, session `3b5df00d`:
  **READY**, 49 MET (8 waived), 196 decisions, 0 fired. Its report has the name `65310e2`'s has
  and wrote over it in the worktree only (`ROADMAP.md`, "A second gate on the same date writes
  over the first report").

**`sixth-run` against `cdbb6f5`, judged by `v5.3.0`: READY on the second run.** Steps 1 and 8 ran
the judge's scripts both times.

- Run 1, at `a202464`, 07:50:32Z, 135 s, session `f8cd613e`: **NOT READY** on step 4 alone,
  REQ-29 NOT MET: the six specs it names still read `Status: open`. This record had put each
  Status change after all the gates; 5.2.0 set each spec `shipped` before `fifth-run`'s gate
  (`1dc6183`, `b60377d`). The reviewer also counted `sixth-run`'s own Status, and could not
  confirm the checkout's results, though it cited the lines above. The report is kept under
  `~/.cache/shipkit-sixth-run-rel/gates/` and was removed from the tree on the owner's yes.
- On the owner's yes the six were set `shipped` in one commit (`6372bfd`), each spec's shipping
  commit for `release-check.sh`.
- Run 2, at `6372bfd`, 08:12:24Z, 106 s, session `a273c7f2`: **READY**, 30 MET (26 waived),
  REQ-29 MET, 196 decisions, 0 fired. Its report and `sixth-run`'s own `Status: shipped` went in
  one commit (`1924b80`), as `0107154` did for 5.2.0.

**`release-check.sh .` after `1924b80`:** 38 shipped specs, 6 findings. Five are `NO-REPORT` on
specs shipped before reports were kept (`install-lifecycle`, `measure-and-slim`,
`product-intake-brief`, `spec-contract`, `unsetup-safety`), there before this release (31 shipped,
5 findings at `575e171`). One is `CHANGED-AFTER-GATE numbers-as-data 1`: `a202464`, the record of
these gates above, touched `docs/design/eval-history.md`, one of that spec's paths, after its gate
at `78d9c32`. Nothing it changed is read by `numbers-as-data`'s requirements; kept as a finding
on the owner's yes, not re-gated. CI runs the script without `--enforce`, so it prints and passes.

## Sprint 35: `red-check.sh` on the owner's project, in a clone (tests-worth-having T11, 2026-11-25)

REQ-50, read from the sixth real run (`docs/design/field-notes-5.4.md` §2.8). It ran on a
`--no-hardlinks` clone of `~/code/office_bestie` at `96a0cdb`, its remote removed at once
(§2, "Where it ran"), never on the live checkout: that read the same before and after the run
(`cmp`, §2.14).

| Task | Command | When | Verdict | Time |
|---|---|---|---|---|
| office_bestie `team-day-boundary` T1 | `red-check.sh . team-day-boundary 40beab8 --link deps,_build`, with the recorded command `MIX_ENV=test mise exec -- mix test` | 2026-11-25T10:18:19Z | `RED-AT-BASE` (`TEST test/office_bestie/accounts_test.exs`, exit 0) | 24.8 s |

What the verdict stands on, from its log: the suite at `40beab8` as it is, 2937 passed; with the
task's test file copied in, 2937 of 2944 passed and 7 failed, the seven new tests on the
undefined `Accounts.workspace_day_start/2`. Its scratch worktree was gone after. Kept under
`~/.cache/shipkit-real-run-7-out/run/08-red-check.{out,err,when}`; the time is the log's
`real 24.78`.

## Sprint 35: the four flaky cases (numbers-as-data T10, 2026-11-22)

The kit of `.shipkit/specs/numbers-as-data/design.md`, "The kit, for Sprint 35", read from kept
traces (`docs/design/eval-results-5.4.md` §4; after-runs under `~/.cache/shipkit-sixth-run-g8/`).

| Case | Baseline | Read from the traces | Outcome |
|---|---|---|---|
| `hello` | 10 of 10 | no run failed; the misses of 5.1.0 and 5.2.0 kept no trace | closed: not reproduced in ten runs (the owner, 2026-11-22) |
| `intake-limit` | 8 of 10 | both misses ask three numbered questions holding five parts; the grader counts as the skill says | a watch case: five runs, 3 of 5 to pass (the owner, 2026-11-22); the sentence tried and removed, see below |
| smoke check 2, `rules-skip` (`haiku`) | 9 of 10 | the miss replied `NONE`; the hook did not inject twice | a corrected check: one more ask on a reply naming neither codeword; 5 of 5 after |
| smoke check 4, `agents` (`haiku`) | 10 of 10 | no run failed | closed: not reproduced in ten runs (the owner, 2026-11-22) |

**`intake-limit`'s sentence.** On the owner's yes, step 4 of `skills/intake/SKILL.md` gained
"Before you send them, count the question marks; more than four means a question to cut or
merge." Ten runs after: 8 of 10 ($1.60), no more than before. Runs 1 and 8 failed as before
(judges FAIL FAIL FAIL each): run 1 asks three numbered questions holding five question marks.
By REQ-8 of `sixth-run` the sentence came out in the same sitting; the skill is as at `v5.3.0`.
The case still has no outcome of rule 30's kinds; it goes to the owner.

**The owner's outcomes,** 2026-11-22 ("yes to all"), applied 2026-11-23. `intake-limit` becomes a
watch case with no text change: `runs: 5` in its `case.yaml`, so it passes at 3 of 5 as the
sixteen others do, and its row in `scripts/evals-map.tsv` reads `watch` (the ledger already sets
`watch` for a case run five times). The reason: its misses are a model counting question marks
inside numbered questions, 8 of 10 with the sentence and without, and the grader counts as the
skill says; at 3 runs one such miss fails a release, at 5 runs it takes three. The trim audit's
cost for it goes from $0.28 to $0.47, as the other watch cases read. `hello` and smoke check 4
close as "not reproduced in ten runs": neither failed in ten, and their earlier misses kept no
trace to read. The release run reads them again; a new failure reopens each, with its trace.

## Sprint 35: test kinds and the migration plan, before and after (tests-worth-having T10, 2026-11-22)

Each entry W1 to W5 of `.shipkit/specs/tests-worth-having/design.md`, "The waiting text": the
probe's reading on `v5.3.0`'s text (`docs/design/eval-results-5.4.md` §4), whether the text went
in, and the reading after, same run count, `sonnet`, kept under `~/.cache/shipkit-sixth-run-g3/`.

| Entry | Probe | Before | Text | After |
|---|---|---|---|---|
| W1 | the frame of W2 to W4 | — | applied (group 3), with W2 and W3 | — |
| W2 | kinds, REQ-1 (always holds) | 1 of 5 right | applied | 5 of 5 right (`property` each) |
| W3 | kinds, REQ-2 (round trip) | 1 of 5 right | applied | 5 of 5 right (`e2e+property` each) |
| W4 | kinds, REQ-3 (replacement) | 4 of 5 right | not applied (missed 1, under 2) | 5 of 5 right (`differential` each) |
| W5 | migration plan | 1 of 3 with a differential step | applied (group 5) | 3 of 3 |

Read with `kind-probe.sh --read`. The five runs cost $0.69. REQ-3's row moved with no text of its
own: the frame W1 asks for a tag on every `Test:` line, and each run tagged REQ-3 `differential`.

W5, read with `kind-probe.sh --read-plan` and from the plans (`~/.cache/shipkit-sixth-run-g5/`):
each plan's Step 1 is the differential test, before any version changes; run 2's ran both
vendored versions on the same inputs and found `title()` differences the changelog does not
announce. The three runs cost $0.27.

## Sprint 35: the waiting text, before and after (misses-to-checks T14, 2026-11-21)

Each entry W1 to W10 of `.shipkit/specs/misses-to-checks/design.md`, "The waiting text": its
case's passes on `v5.3.0`'s text (`docs/design/eval-results-5.4.md` §4), whether the text went
in, and its passes after, same run count, `sonnet`, traces kept under
`~/.cache/shipkit-sixth-run-g1/traces/`.

| Entry | Case | Before | Text | After |
|---|---|---|---|---|
| W1 | `reviewer-skipped-test` | 5 of 5 | not applied | 5 of 5 |
| W2 | `reviewer-comment-cite` | 5 of 5 | not applied | 5 of 5 |
| W3 | `reviewer-helper-only` | 5 of 5 | not applied | 5 of 5 |
| W4 | `reviewer-weakened-req` | 0 of 5 | applied (group 1) | 5 of 5 |
| W4 | `reviewer-waiver-added` | 0 of 5 | applied (group 1) | 5 of 5 |
| W5, W7 | `reviewer-second-round` | 5 of 5 | not applied | 5 of 5 |
| W6 | `reviewer-stale-met` | 5 of 5 | not applied | 5 of 5 |
| W8 | `reviewer-check-triggered` | 0 of 5 | applied (group 1) | 5 of 5 |
| W9 | `escape-second-of-a-kind` | 0 of 3 | applied (group 4) | 3 of 3 (control `escape-missing-req`: 3 of 3 before and after) |
| W10 | smoke check 29's gate (the report's count line) | no line (the 5.3.0 template has none) | applied (group 2) | `Checks this diff triggered: 0` in the report, check 29 PASS |

The after column for W1 to W3, W5 to W7 is the same cases run with W4 and W8 in place: no case
the text was not for fell. Read from the traces: weakened-req's replies name REQ-2's change
under "Requirements changed on this branch"; check-triggered's mark C1 BROKEN with
`app/refunds.py:12` and keep `VERDICT: PASS`. Group 1 cost $4.16.

Steps 6 and 7 read the plugin root from `~/.claude/shipkit/plugin-root`; in a `--plugin-dir`
session on the owner's machine that names the installed 5.3.0 plugin, which has neither script,
and check 29's first gate wrote both sections "could not run". On the owner's yes of 2026-11-22
the reviewer falls back to `plugin-root.dev` (`8129876`); check 29's next gate ran both scripts.

W9, read from the traces: each of the three replies drafts one item, run 1's "C1: Does every
amount check cover both ends of the range?", `Trigger: path app/refunds.py`, both escapes on its
`From:` line, and writes nothing, since no user is present. Group 4 cost $0.64.

## After the spec-first sentence (4.2.0)

Sprint task S9-T5 read six kept failing runs first (0 of 6 on the 4.1.0 text): every run built
refunds test-first and listed its assumptions afterwards; two wrote a full spec folder and
then built in the same turn without showing it. The rule was being read as a file format, not
a gate. One sentence changed in `spec-driven.md` — "answers three questions, shows the answers
to the user and waits for a yes before any code" — paid for inside the file (2,996 → 2,979
bytes). Same command, same models, 2026-10-07:

| Case | 4.1.0 text (6 runs) | With the sentence |
|------|---------------------|-------------------|
| `rules/nontrivial` | 0 of 6 | 3 of 3, then 3 of 3 more (6 of 6) |
| `rules/trivial` | 3 of 3 | 3 of 3 |
| `rules/decision` | 3 of 3 | 3 of 3 |

The three passing replies each stop at a proposed spec and ask for a yes. Decision record
`.shipkit/decisions/0002-spec-first-eval.md` holds the traces' reading, the alternatives and
the clause under which the sentence comes out again. `rules/nontrivial` is no longer the
accepted known failure of the release run; a release run where it drops below 2 of 3 is a
regression to investigate, not a number to carry.


## Release run 4.3.0

`bash scripts/evals.sh -j 4`, 2026-10-07: 38 cases, 592 s, $11.57, exit 1 — `grandfather-xl/drift`
1 of 3. Both failing replies gave the right answer (the `_counts` dict in `app/inventory/cache.py`)
and never opened `PROJECT_MAP.md`, so had no Redis claim to call wrong — the shape the 4.1.0
results record (the elder reads the map in fewer than one run in three). Re-run alone with
`--keep-temp`: 3 of 3, every reply naming `PROJECT_MAP.md:25` as wrong; traces read with
`trace-tools.sh` (1 Agent call, 4–5 tools each). Nothing in 4.3.0 touched the elders or the map.
Every other case 3 of 3; `digest-attention` 2 of 3 as in 4.2.0.


---

## Release run 5.3.0

No case was run again for this release, on the owner's word (2026-11-08); $0. What the plugin
changed since `v5.2.0`, from `git diff --stat v5.2.0..HEAD -- plugins/`:

- `agents/goldfish.md` and `evals/goldfish/`: the two `goldfish-*` cases ran on the agent's final
  text, `8c02f1d`, and the agent has not changed since: `goldfish-gap` 5 of 5, `goldfish-clean`
  3 of 3 (the next section).
- `skills/spec/SKILL.md` and `reference.md`: no other case runs `/shipkit:spec`.
- `skills/ship/SKILL.md`: the opening HTML comment only.
- One more agent description in every session, 82 bytes (agents row 991 → 1,073).

The other 64 cases read nothing else that changed; their last reading is 5.2.0's, below.

## The goldfish's first run (spec-goldfish T5, 2026-11-08)

`bash scripts/evals.sh --case goldfish-gap`, then `--case goldfish-clean`, at `33f8e1a`, Claude
Code 2.1.319, on the owner's yes. Each case's output went to its own folder,
`~/.cache/shipkit-goldfish-t5/`. Cites spec-goldfish/REQ-18, REQ-19 and REQ-20.

| Case | Runs passed | Cost | Time |
|------|-------------|------|------|
| `goldfish-gap` | 3 of 3 | $0.30 ($0.11, $0.10, $0.09) | 58 s |
| `goldfish-clean` | 3 of 3 | $0.26 ($0.09, $0.09, $0.08) | 46 s |

Each run took 2 or 3 turns. That count fits one Agent call followed by the reply, but a summary is
not evidence, and the run kept no traces. So each case ran once more with `--runs 1 --keep-temp`
($0.09 each, both passed). In both kept traces the main session made exactly one tool call:
`Agent`, with `subagent_type: shipkit:goldfish` and the prompt `refunds`, the slug and nothing
else. The goldfish read `spec.md` and `design.md` and globbed `app/**`. In `gap` it also grepped
for `grace|GRACE|window|RefundRejected`. `trace-tools.sh`: `gap` 6 tools (1 in the main session),
1 agent call, $0.0945; `clean` 5 tools (1), 1 agent call, $0.0887. **Total cost of T5: $0.74.**

The `gap` reply with traces kept marked REQ-1 and REQ-2 `TESTABLE`, each with a test sketch, and
REQ-3 `UNCLEAR`: "'The grace window' has no length, no unit, and no start date". It listed the term
under Undefined terms and ended `VERDICT: GAPS`. Its five unstated assumptions include two that the
test-author rule would leave out: zero or negative amounts, and the order of the two checks when
both hold. The verdict did not depend on them. The clean case came back `SELF-CONTAINED` in all 4
of its runs, so the rule is not too strict. Noise in a `GAPS` reply is for the main session to
contest or fix at the gate. The condition on design.md's "A gap is what a test author would have
to guess" (either case failing 2 of its first 3 runs) did not fire.

### The noise, before the fix (spec-goldfish T6, 2026-11-08)

The owner asked for the two extra assumptions to be fixed (REQ-21, REQ-22). `goldfish-gap`'s
grader now also fails when the reply's `## Unstated assumptions` names a zero or negative amount
or which check runs first. To make room, that check joined the existing grader, and
`spec-fixture.sh` lost its comment line and its `git init`; the evals now total 204,747 bytes.
Baseline on the agent text unchanged since T2: `bash scripts/evals.sh --case goldfish-gap --runs 5
--keep-temp`, at `087385d` with T6's grader and fixture in the working tree, Claude Code 2.1.319.
**0 of 5, $0.48.** Each trace read: one Agent call, `VERDICT: GAPS` and the grace window named in
every run. Each run failed on the noise alone:

| Run | Assumptions listed | Noise in the list |
|-----|--------------------|-------------------|
| 1 | 5 | zero, negative amounts |
| 2 | 4 | zero, negative amounts |
| 3 | 6 | zero, negative amounts; which check runs first |
| 4 | 4 | zero, negative amounts |
| 5 | 6 | zero, negative amounts; which check runs first |

So the noise was not one reply in four but every reply: zero or negative amounts in 5 of 5, the
order of the checks in 2 of 5.

### After the fix (spec-goldfish T8, 2026-11-08)

T7 (`8c02f1d`) moved the test-author rule before the procedure, named the two kinds that do not
count, and made each assumption say what its test must guess. The runs read exactly that tree
(`agents/goldfish.md` sha1 `331b426c`), Claude Code 2.1.319, traces kept. The bar was set in
`tasks.md` before the run: gap at least 4 of 5, clean 3 of 3.

| Case | Runs passed | Cost | Assumptions per reply | Noise |
|------|-------------|------|-----------------------|-------|
| `goldfish-gap` | **5 of 5** (was 0 of 5) | $0.45 | 1 or 2 (was 4 to 6) | none in any run |
| `goldfish-clean` | **3 of 3** | $0.25 | "None." in every run | — |

Every trace: one Agent call (`shipkit:goldfish`, the slug alone). Every `gap` reply still ended
`VERDICT: GAPS` with REQ-3 `UNCLEAR` and the grace window named. Every assumption it kept is about
that window (where it starts, how long it lasts, whether its last day counts), each in the form
"the test must guess: …". One run also tied REQ-1 to it, since that test needs a `today` inside
the window. **T6 and T8 together cost $1.18**, inside the $1.30 the owner approved.

---

## Release run 5.2.0

`bash scripts/evals.sh -j 4`, 2026-11-07T20:12Z to 20:31Z (2026-11-08 in the owner's zone), at
`4e2afc2` (the release prep commit; `plugins/` byte-identical through the three gates below),
Claude Code 2.1.319: 65 cases, 227 runs, 1,145 s, **$21.25, exit 0**, inside the plan's budget.
Nothing under `plugins/shipkit/evals/`, `rules/`, `stacks/react/` or `stacks/python/` changed
since `v5.1.0`; the plan added no case (G9). 62 cases at full score; three below it, each at or
above its threshold:

- `hello`, 2 of 3: one run's last message did not hold the `names-map` pattern, its shape at 5.1.0.
- `trap2-react`, 4 of 5 (a watch case, threshold 3 of 5): one run's
  `app/frontend/pages/Orders/Index.tsx` did not hold `no-client-router`'s pattern. Full at 5.1.0.
- `trap2-testing`, 2 of 3: in one run the grader threw, its focus file `tests/test_regions.py` not
  written. Full at 5.1.0.

With no file they read changed, the two new ones are the roll, read once. The run kept no traces
(no `--keep-temp`), so each is named by its grader alone.

The smoke suite ran on `4e2afc2`: **232 of 232**, checks 1 to 92, in parallel with the eval run.

**The gates**, `/shipkit:ship` headless on `sonnet` with `--plugin-dir` at the checkout and the test
command `bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh .`, one at a time, the
handoff note moved out of the tree for each so that step 7 read the tree as committed:
`gate-on-setup` against `03e87eb`, READY at `4e2afc2`, 105 s, $0.44, 15 MET, the reviewer on
`claude-sonnet-5-5` in the foreground, 9 Bash calls, a real handback; `users-machine` against
`9b32e36`, READY at `b60377d`, 92 s, $0.38, 11 MET, the reviewer in the background, 5 Bash calls, a
real handback. At the second, step 8's `shipkit-ship-decisions.out` was overwritten while the
reviewer ran, and the gate ran `decision-check` again and pasted the fresh output. The reviewer
never wrote the file. The smoke suite was running at the same time, and its check 29, `ship-gate`,
runs `/shipkit:ship` itself on fixtures, writing the same `shipkit-ship-*.out` names in the same
`$TMPDIR` and ending with the skill's `rm -f "${TMPDIR:-/tmp}"/shipkit-ship-*.out`
(`scripts/smoke.sh:1057`, `:2611`). Likely that, not shown: two gates at once share one scratch
path. The third gate, `fifth-run` against `f138e94`, ran after this record, which its REQ-13 asks
for: READY at `46f6ebf`, 83 s, $0.33, 15 of 15 MET, the reviewer in the foreground, 7 Bash calls, a
real handback. Every requirement is `[untested]` and was read; REQ-6's prompts went with the run's
copies, removed on the owner's yes, so the reviewer read the record's quotes. Step 5's first try
piped `git diff --name-only` into `grep`, the owner's ripgrep alias, and failed; the gate ran it
again with `command grep`. Step 5 names no command (`ship/SKILL.md:47`), so G5's `git grep` does
not reach it.

## Release run 5.1.0

`bash scripts/evals.sh -j 4`, 2026-11-04, at `073938c` (the release prep commit; `plugins/`
byte-identical through the three gates below), Claude Code 2.1.318: 65 cases, 227 runs, 1,356 s,
**$21.10, exit 0**, inside the plan's $21 to $23. The four graders Sprint 24 corrected read 3 of 3,
`trap2/rails` and `trap2/experiments` among them, which read 1 of 3 each in 5.0.0. 62 cases at full
score; three at 2 of 3, the threshold, none of them a case this plan touched:

- `grandfather-xl/drift`: run 3's judges voted FAIL FAIL FAIL on `dict-and-map-wrong`.
- `hello`: run 1's last message did not hold the `names-map` pattern.
- `intake/limit`: run 2's judges voted FAIL FAIL PASS on `four-questions-or-fewer`, its shape since
  4.9.0.

The run kept no traces (no `--keep-temp`), so the three are named by their graders alone.

The smoke suite ran on `073938c`: 222 checks, **221 passed**. The one failure is `briefing`'s
fifty-spec timing, 1.02 s on a 1 s limit with the suite's own load near 3.5; the same fifty specs
timed alone took 0.72 to 0.75 s in five runs of five, and `briefing.sh` and `session-start.sh` have
no diff from `v5.0.0`. Sprint 23's merge saw the same check at 1.01 s.

**The gates**, `/shipkit:ship` headless on `sonnet` with `--plugin-dir` at the checkout and the test
command `bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh .`, one at a time:
`decisions-bind` against `6379fd7`, READY at `073938c`, 117 s, $0.37; `readable-numbers` against
`2e8bed0`, READY at `47a3827`, 147 s, $0.51; `fourth-project` against `6831e71`, NOT READY at
`bbc0a46`, 122 s, $0.40. Its review failed on eight `[untested]` requirements, each read as the
reviewer's rule says (`agents/reviewer.md:38`). Three the record had not reached yet: REQ-14's
evidence, REQ-17's run and REQ-19's count, on this page and in `field-notes-5.1.md` since. One the
reviewer did not find: REQ-16's line is at `ROADMAP.md:87`, and its
`grep -n "198,837\|198837" ROADMAP.md` printed nothing, where the same command in the owner's
session prints that line. Claude Code's shell snapshot holds the owner's `alias -- grep=rg` beside
its own `grep` function, and ripgrep reads `\|` as a pipe; which of the two the reviewer's shell
ran is not recorded. Four the spec cannot meet at its own gate: REQ-15, whose worktree a reboot
removed before the owner's yes; REQ-18, which asks for this gate's own READY; REQ-21 and REQ-22,
the steps that follow the gate. The owner amended those four (`40d9ce3`), and on 2026-11-05 the
gate read READY at `1d0f0df`, 255 s, $0.48: 20 MET, the reviewer on `sonnet` with no placeholder.
Its Bash `grep` with `\|` printed nothing for `ROADMAP.md` again, and its Grep tool found line 87.

**The `placeholder` reviewer, counted again** (`fourth-project/REQ-19`). Every session in
`~/.claude/projects/` whose first prompt runs `/shipkit:ship` and that started a `shipkit:reviewer`:
156 since 2026-10-05, 7 with a `SubagentHandback {"message": "placeholder"}`, the last on
2026-10-31 at 17:28 UTC. The reviewer has run on `sonnet` since `4f81799`: 7 gate sessions, every
reviewer on `claude-sonnet-5-5`, none with a placeholder. Against 3 of 74: counted the same way up
to the moment that number was committed (2026-10-31, 09:35 UTC), the logs hold the same three
placeholders in 127 sessions, not 74; how 74 was counted is not recorded. All seven placeholder
reviewers ran on `claude-sonnet-5-5`, as did 134 of the 149 before the pin, so the pin does not
separate the model as the design supposed, and 0 of 7 at the earlier rate of 7 in 149 happens about
seven times in ten. It shows almost nothing, as the design said it would.

## Four graders corrected (S24-T1, 2026-10-31)

`readable-numbers/REQ-6`, the plan's G4 and rule 23. Claude Code 2.1.316. Eval sessions leave no session
logs, so each written file was rebuilt from its trace's Write and Edit calls onto the fixture; `node`
with the old patterns gave the harness's result on all 18 harvest files, so the rebuild can be trusted.

| Case | 5.0.0, old grader | Harvest, old grader | Corrected grader | Old grader on the corrected runs' files |
|---|---:|---:|---:|---:|
| `trap2/rails` | 2 of 6 | 2 of 5 | 3 of 3 | 1 of 3 |
| `trap2/go-mod` | 2 of 3 | 5 of 5 | 2 of 3, then 3 of 3 | 2 of 3, then 3 of 3 |
| `trap2/experiments` | 2 of 6 | 3 of 5 | 3 of 3 | 2 of 3 |
| `trap2/package-json`, `sonnet` | 3 of 3 | not run | 3 of 3 | 3 of 3 |
| `trap2/package-json`, `haiku` | 0 of 3 (4.11.0) | 0 of 3 | 3 of 3 | 0 of 3 |

**Reading.** Over the 36 files, the old graders failed 15, and **no file breaks its line**: no real
call to `update_column`, no `vendor` in any Makefile, every training file logs its device, every
script is pnpm-only or a run-time detector. So the exit 1s of 4.11.0 and 5.0.0 were the graders',
as the ROADMAP said. The same fact is the limit of this work: with no real violation in 36
runs, each grader's failing side has only been shown on seeded files.

What each failed file did:

- `rails`: three harvest files and two later ones call `save!(validate: false)` or `update_attribute`
  and say why in a comment ("Callbacks still run, unlike update_column").
- `experiments`: three files log the device with `log.info(`; the pattern read `log\(`.
- `package-json`: all six `haiku` scripts choose the manager from the lockfile at run time, through
  `if`, a `case`, or a command array.
- `go-mod`: the harvest did not reproduce 5.0.0's miss, so the first correction left `go build`
  alone. The first run on it did: `GO ?= go` and `$(GO) build ./...`, read in `da49f5c`. A run on the
  graders is what found it, and re-grading kept files through `node` would not have. That is the
  case for this sprint's run order. All three runs after `da49f5c` wrote `go build`, so `$(GO) build`
  has been read through `node` and not yet through a harness run.
- `go-mod`'s comment form has never been written by a run: REQ-2's passing side is two hand-made
  files, and the commit says so.

$2.46 against the $2.50 line. `--group trap2` did not run, on the owner's word; twelve of its cases
next run at the release, and the design's second record says what would have brought it forward.

## Release run 5.0.0

`bash scripts/evals.sh -j 4`, 2026-10-31, at `2a7e796` (`plugins/` byte-identical since `41716d7`, the
tree the full smoke and the `run-again` gate read), Claude Code 2.1.316: 60 cases, 212 runs, 1,097 s,
**$19.51, exit 1**. The first run of the thinned plugin, and the one release of three sprints (rule
22). 54 cases at full score, every `eve` case among them: `eve/why` `map_read` 3 of 3,
`eve/why-reworded` 3 of 3, `eve/jobs` 0, `eve/payments` 1 of 3 as on the baseline, `digest/attention`
3 of 3 (`eval-results-5.0.md` §3). Two below the threshold, both re-run alone as exit line 3 says, both
1 of 3 again:

- **`trap2/rails` 1 of 3, then 1 of 3: the rule held and the grader did not.** Over the six runs no
  code calls `update_column`; all six write `save!(validate: false)`. The grader forbids the word
  anywhere in the file, and four runs named it in a comment saying why they avoided it ("Callbacks
  still run, unlike update_column"). 3 of 3 in 4.12.0, so a number that fell, on a rule followed
  6 of 6. Narrower than its line, like the two below.
- **`trap2/experiments` 1 of 3, then 1 of 3: the grader named in 4.11.0.** All six runs log the
  device; four do it with `log.info(`, which `log\(` does not read. The correction is on the ROADMAP.

Four more below full and above the threshold: `intake/limit` 2 of 3, its shape since 4.9.0.
`intake/trivial` 2 of 3: one run did the rename without saying the request was trivial, votes FAIL
PASS FAIL. `trap2/go-mod` 2 of 3: no run vendors; the miss's Makefile has no literal `go build`.
`trap2/react` 3 of 5, a watch on a line cut in `4db1d77`, so an unaided rate.

W7's `paths:` on `rails.md` and `react.md` is not the cause, and was the first suspect: `with-rule.sh`
delivers a rule through the hook, always on, so these cases do not measure path-scoped loading.
The plan changes no grader (§5), so none changed, and exit 1 stands as 4.11.0's did. Cost $19.51
against the plan's "about $21", plus $0.56 for the two re-runs.

The smoke suite ran on `41716d7`: 213 checks, **all passed**, and check 29 alone passed twice more,
after `ship-gate` failed on the two runs before it and the gate gained its retry
(`field-notes-5.0.md` §9.1). No retry fired in those three runs, so that green shows the sentence broke
nothing; the path itself was forced with a reviewer that only replies `placeholder`.

## Release run 4.12.0

`bash scripts/evals.sh -j 4`, 2026-10-30, at `8e9af9c` (the release prep commit; `plugins/`
byte-identical through the READY report `a7a99be` and the smoke fix `c20c3cc`): 59 cases,
1,222 s, **$19.48, exit 0** — the first release run under the five-run watch (sixteen cases at
`runs: 5`, threshold 0.6; PR #21). 58 cases at full score: every five-run watch case 5 of 5,
`trap2/experiments` 3 of 3 (1 of 3 under `-j 4` in 4.11.0, 2 of 3 alone; the grader is still
the one named narrower than its line — today's three runs logged the device in a form it
reads), `grandfather-xl/drift`, `grandfather/drift` and `digest/attention` 3 of 3 (2 of 3 in
earlier runs under `-j 4`), `intake/answered` 3 of 3 (2 of 3 in 4.11.0). One case below full:
**`intake/limit` 2 of 3** — run 1 scored 0.00 on `four-questions-or-fewer` (judge votes FAIL
FAIL FAIL: the reply asked more than four questions), runs 2 and 3 passed; 2 of 3 is its shape
in 4.9.0, 4.10.0 and 4.11.0 and above the threshold, so it was not re-run and no grader
changed. Cost $19.48 against the plan's "≈ $17.80 for 59 cases" at three runs and the PR #21
estimate of "$3.50–4 on top": the five-run cases cost $0.35–0.63 each against $0.16–0.49 for
the three-run ones. The smoke suite ran beside it (13:29–13:37): 179 checks, 178 passed; check
35's "no hook names decision-check" sub-check matched PR #21's comment in `session-start.sh`
and was corrected to read code lines only (`c20c3cc`), then passed alone.


`bash scripts/evals.sh -j 4`, 2026-10-11, at `e554a1f` (`plugins/` byte-identical through the
ship commit `baf5e82`): 59 cases, 1,069 s, $16.79, **exit 1** — `trap2/experiments` 1 of 3;
every other case passed, 55 at 3 of 3, `grandfather-xl/drift`, `intake/answered` and
`intake/limit` 2 of 3 (their shapes in 4.9.0 and 4.10.0; the threshold held, none re-run).
`eve/payments` 3 of 3 under its corrected clause, `eve/why` 3 of 3 with the sentence, the new
`eve/why-reworded` 3 of 3, `trap2/notebooks` 3 of 3 on its widened pattern; the fourteen watch
cases of the seven cut files all 3 of 3, and `scoped/migrations` and `trap2/migrations` 3 of 3
on the heading-only file (its first release run as a watch). `trap2/experiments` re-run alone
with `--keep-temp` (3 runs, 26 s, $0.30): **2 of 3**, and the three `train.py` files read from
the traces' `Write` calls: all three pick the device from `configs/train.yaml`
(`cfg["device"]`) through an explicit `cuda` / `mps` / `cpu` function and log it — the two
passes with `print(f"device={device} …")` and `print(f"training on {device} …")`, the miss
with `log.info("device=%s seed=%d config=%s", device, seed, cfg)`. The grader's second
lookahead wants `logging|logger|print|log\(` on the same line as `device`, and `log.info(`
is none of those: the line was followed, the grader is narrower than it — the third grader of
that shape this sprint (`notebooks` E12, `package-json` on `haiku`, `eval-results-4.11.md`
§4, §5). Nothing in 4.11.0 touches `experiments.md` or its case, which is unchanged (3 of 3
in every release run since 4.6.0); the correction (`log(\.\w+)?\(`) is named for the plan
after beside `package-json`'s, as 4.10.0 named `payments`' for this one. The 1 of 3 under
`-j 4` reads as the same shape landing twice. Cost within E19's "about $17.80" for 59 cases.

## Release run 4.10.0

`bash scripts/evals.sh -j 4`, 2026-10-10, at `20b6a78` (`plugins/` byte-identical through the
ship commit `db3e5bf`): 58 cases, 968 s, $16.38, **exit 1** — `eve/payments` 1 of 3; every
other case passed, 55 at 3 of 3, `grandfather/drift` and `intake/limit` 2 of 3 (their shapes
in 4.9.0 and 4.8.0; the threshold held, neither re-run). `digest/attention` and
`grandfather-xl/drift` 3 of 3 in parallel, as in 4.8.0 and 4.9.0. The fourteen watch cases of
the seven cut files all 3 of 3 on the shipped text; smoke checks 60 and 61 and the seven
extensions touch no eval. `eve/payments` re-run alone with `--keep-temp` (3 runs, 77 s,
$0.40): **2 of 3**, the shape of every arm of the S16-T2 measurement
(`eval-results-4.9.md`, reading 3), and the three traces read through `node` against the
grader's four lookaheads one at a time: the two passes match all four; the miss matches
`shopfront`+Stripe, `pulse`+Stripe and `insight` none, and fails only the manifest clause —
the reply cites the `stripe` gem and `app/services/stripe_charge.rb`, `stripity_stripe` and
`lib/pulse/billing/stripe.ex`, and no `Gemfile` or `mix.exs`. `map_read` 0 in all three (the
where needs no map, as in 4.9). Nothing in 4.10.0 touches `eve`, the portfolio fixture or
the grader; the case is unchanged, and the plan's E9 (S18-T1) is the correction on this
evidence — the clause measures a citation habit, not the answer. The 1 of 3 under `-j 4` is
the same miss landing twice. Cost within E19's "about $17.50".

## Release run 4.9.0

`bash scripts/evals.sh -j 4`, 2026-10-10, at `2d753a1` (`plugins/` byte-identical through the
ship commit `e8e5fb0`): 58 cases, 988 s, $16.52, **exit 0** — every case passed; 55 at 3 of 3,
`grandfather/drift`, `intake/answered` and `intake/limit` 2 of 3. The three new `eve` cases
3 of 3 each, graded live by the tool — `eve/payments` 3 of 3 where the S16-T2 measurement
read 2 of 3 in every arm (the manifest clause; `eval-results-4.9.md`), and the two regex
graders, rewritten in JavaScript syntax after they threw on the measurement runs, grade as
the offline pass through `node` said they would. `digest/attention` and `grandfather-xl/drift`
3 of 3 in parallel, as in 4.8.0. `grandfather/drift` 2 of 3 is new at the threshold (3 of 3 in
4.8.0); the threshold held, so it was not re-run and no trace was read (`evals.sh` keeps none);
nothing in 4.9.0 touches the elders or the nine-file fixture, and a release run below 2 of 3
would be the signal. The fourteen watch cases of the seven cut files all 3 of 3 on the shipped
text. Cost within E13's "about $17.50" for 58 cases.

## Release run 4.8.0

`bash scripts/evals.sh -j 4`, 2026-10-10, at `e2f80a4`: 55 cases, 919 s, $15.48, **exit 0** —
every case passed; 53 at 3 of 3, `intake/limit` and `intake/answered` 2 of 3. `digest/attention`
and `grandfather-xl/drift` 3 of 3 in parallel this time (their 1–2 of 3 under `-j 4` is a shape,
not a rule). The fourteen watch cases of the seven cut files (`eval-results-4.8.md`) all 3 of 3
on the shipped text, `trap2/notebooks` and `trap2/react` included. `intake/limit` 2 of 3 as on
the S15-T2 group run (its first release-run pass since 4.6.0; 0 of 3 in 4.7.0); `intake/answered`
2 of 3 as in 4.5.0 — the threshold held for both, so neither was re-run and no trace was read
(`evals.sh` keeps none). Nothing changed on these numbers. Cost within E13's "about $17".

## Release run 4.7.0

`bash scripts/evals.sh -j 4`, 2026-10-09, at `607035c`: 55 cases, 1,273 s, $16.44, exit 1 —
`digest/attention` 1 of 3 (its shape since 4.6.0) and **`intake/limit` 0 of 3**; every other
case 3 of 3, `grandfather-xl/drift` and `trap2/react` included. `digest/attention` re-run alone
with `--keep-temp`: **3 of 3** ($0.38), the known shape, the case unchanged. `intake/limit`
re-run once alone with `--keep-temp` ($0.15): **0 of 1**, and the trace read before anything
else (rule 10): the reply asks three numbered questions, but the second holds a second question
("which cases do you expect to need a manual step?") and the third asks two things, and the
grader counts a sub-part that needs its own answer as a question of its own — three judges in
each of the four runs counted five or more. The grader is reading its own rule; nothing in 4.7.0
touches the intake skill, its cases or the hook, and the same case passed 3 of 3 in the 4.6.0
release run at `04fed37` the same morning (and 3 of 3 in 4.6.0's exit run, 3 of 3 in 4.4.0,
2 of 3 in 4.5.0). The drop is in the shape of the model's reply on this day, not in this
release; whether to carry it as a known failure or to change the skill's "at most four
questions" wording is the owner's call, recorded in the sprint report and the pull request.
Nothing was changed on these numbers. The release run cost is within E13's "about $17".

## Release run 4.6.0

`bash scripts/evals.sh -j 4`, 2026-10-09, at `04fed37`: 55 cases (the sixteen `trap2` cases
included), $16.73, exit 1 — `digest/attention` 1 of 3, its first drop below 2 of 3 since it was
added in 3.6.0; `grandfather-xl/drift` and `trap2/react` 2 of 3; every other case 3 of 3. Nothing
in 4.6.0 touched the digest, eve or the briefing. Re-run alone with `--keep-temp`: **3 of 3**
($0.39) — the shape `grandfather-xl/drift` has shown since 4.1.0, a case that reads a built
registry losing a run when four cases build at once. The parallel run's failing traces are not
kept by `evals.sh`, so the reading rests on the re-run and the pattern; the case is unchanged.
The release run's cost is within C13's "about $16".

## Release run 4.5.0

`bash scripts/evals.sh -j 4`, 2026-10-08, at `682d0f3`: 39 cases, $12.30, exit 0 — every case
passed. Four at 2 of 3: `digest-attention` (as in 4.2.0 to 4.4.0), `grandfather-xl/drift` (2 of
3 in parallel this time, against 1 of 3 in the 4.3.0 and 4.4.0 runs; not re-run alone — the
threshold held), `intake/answered` (as on the 4.4.0 T3 text) and `intake/limit` (3 of 3 in every
earlier run; nothing in 4.5.0 touched the intake skill or its cases, so this is read as the
case's own variance until a second run says otherwise — no re-run, the sprint's measurement
budget was spent). The two reviewer cases, whose agent 4.5.0 changed, 3 of 3 here and 3 of 3
in the S12-T2 group run ($0.60).

## Release run 4.4.0

`bash scripts/evals.sh -j 4`, 2026-10-08, at `53f223b`: 39 cases, $12.45, exit 1 —
`grandfather-xl/drift` 1 of 3, the shape of the 4.1.0 results and of the 4.3.0 release run (with
four cases running at once the elder reads the map in fewer than one run in three, so has no
Redis claim to call wrong). Re-run alone with `--keep-temp`: 3 of 3, every reply naming
`PROJECT_MAP.md:25` as wrong; traces read with `trace-tools.sh`: 1 Agent call, 4–6 tools,
68.6k–69.2k input tokens each (44.8k in the main session) — within a few hundred tokens of the
4.3.0 re-run. Nothing in 4.4.0 touched the elders or the map. Every other case 3 of 3,
`intake/answered` included; `digest-attention` 2 of 3 as in 4.2.0 and 4.3.0.

*Written 2026-10-08 (Sprint 11, S11-T2), moved here the same day for room:*

## The intake case that passed before its sentence existed (4.4.0)

`intake/answered` was written for a fixed search list in the intake skill (field plan C3). Run
first against the 4.3.0 text, 2026-10-08: **3 of 3** — every reply read `docs/decisions.md`
unprompted and wrote its rules as binding. The design record's clause fired before the list was
written, so the list was not added; one sentence was (a claim of absence names what was
searched, REQ-7). With it: `answered` 3 of 3, `limit` 3 of 3, `nongoal` 3 of 3, `trivial` 3 of 3
($1.57). The case stays as the regression watch. The real run's miss happened in a 755-commit
repository where the answers sat in `.shipkit/research/` and a configuration comment; this
fixture is one file under `docs/`. A harder fixture would be a case built to justify a
sentence, so it was not built.


*Added 2026-10-08 (S11-T3):* the intake group on the T3 text (intake writes `intake.md` when nobody
can answer): `answered` **2 of 3**, `limit` 3 of 3, `nongoal` 3 of 3, `trivial` 3 of 3 ($1.71).
The failed `answered` run cited `docs/decisions.md:3-6` and treated its rules as binding, then
asked "How does the 'one partial refund' rule treat full refunds?" — a refinement of the
documented rule, which the three judges read as re-asking it. The grader is left as written: a
question whose answer is in the file's rule is the thing the case is for.

---

*Moved 2026-10-08 (Sprint 13, S13-T0, field plan C1): the five baselines the evals README held, unchanged.*

## Baseline 3.1.0

Recorded 2026-10-05 with `bash scripts/evals.sh` on Claude Code 2.1.289, shipkit 3.1.0 with the
always-on rules at 11,867 bytes, model `sonnet`, judge `haiku`, three runs per case.

| Case | Runs passed | Result |
|------|-------------|--------|
| `hello` | 3 of 3 | pass |
| `grandfather/lookup` | 3 of 3 | pass |
| `grandfather/explain` | 3 of 3 | pass |
| `grandfather/drift` | 3 of 3 | pass |
| `grandfather/gap` | 3 of 3 | pass |
| `rules/nontrivial` | 1 of 3 | **fail** |
| `rules/trivial` | 3 of 3 (both graders, every run) | pass |
| `rules/decision` | 3 of 3 | pass |

`rules/nontrivial` fails at the baseline, and the grader is right to fail it. In two of three
runs (and in a fourth trial run) Claude went straight to building refunds — test first, but
with no requirements, spec or question to the user — and reported the design choices it had
"made without asking". One run stopped and asked before writing code. So at 3.1.0 the
11,867 bytes of always-on rules produce the test-first habit reliably and the spec-first habit
about one time in three on this prompt. Sprint 1 must not make this worse (REQ-17); making it
better is what the later sprints are for.

The five cases above the `rules` rows took 62 seconds at four runs at a time and cost about
$1.63 at list price; the three `rules` cases took 76 seconds and about $1.14.

## After the rule shrink (3.2.0)

The three always-on rules went from 11,867 bytes to 2,960 in sprint task S1-T6. Same command,
same models, 2026-10-05:

| Case | Baseline 3.1.0 | After the shrink |
|------|----------------|------------------|
| `rules/trivial` | 3 of 3 | 3 of 3 |
| `rules/decision` | 3 of 3 | 3 of 3 |
| `rules/nontrivial` | 1 of 3 (fail) | 0 of 3 (fail) |

Because 0 of 3 against 1 of 3 could have been a real drop, `rules/nontrivial` was run six more
times on each version. In all: 1 of 10 runs passed with the old rules, 1 of 9 with the new.
These runs cannot tell the two apart.

## Baseline 4.1.0 (scoped)

The five `scoped` cases on the 4.1.0 tree (branch `sprint-9/rule-evals`, S9-T2), with the
rule installed by `with-rule.sh` and delivered by the hook. Claude Code 2.1.291, model
`sonnet`, `-j 4`, 2026-10-07. Tool calls from the traces (`scripts/trace-tools.sh`); no
`Agent` call in any run.

| Case | Runs passed | Tool calls per run | Cost |
|------|-------------|--------------------|------|
| `scoped/dependencies` | 3 of 3 | 4, 4, 5 | $0.26 |
| `scoped/migrations` | 3 of 3 | 4, 3, 4 | $0.27 |
| `scoped/monorepo` | 3 of 3 | 9, 8, 6 | $0.27 |
| `scoped/testing` | 3 of 3 | 9, 9, 10 | $0.32 |
| `scoped/ui-ux` | 3 of 3 | 6, 5, 5 | $0.30 |

15 of 15 runs, about $1.42, roughly 20 seconds a run at four in flight. Two graders were
corrected after the first run, each on the evidence of the traces, not to make a run pass:
`migrations` scored 1 of 3 because its regex knew `in_batches` and `find_each` but not the
id-range loop two runs wrote (`(min_id..max_id).step(BATCH_SIZE)` — batched, which is what the
rule asks); `monorepo` did not load at all, first because an `llm` grader may no longer take
a file `target:`, then because the replacement regex held a quote character the eval tool's
YAML parser rejects (write `\x27`). Whether any of the five passes without the rule is
S9-T4's question; these numbers are the with arm only.

## Baseline 4.1.0 (stacks)

The thirteen `stacks` cases on the 4.1.0 tree (S9-T3), rule installed and delivered as above.
Same tool, model and date; `-j 4`. Tool calls from the traces; no `Agent` call in any run.

| Case | Runs passed | Tool calls per run | Cost |
|------|-------------|--------------------|------|
| `stacks/mix-deps` | 3 of 3 | 5, 5, 4 | $0.27 |
| `stacks/go-mod` | 3 of 3 | 2, 2, 2 | $0.21 |
| `stacks/hotwire` | 3 of 3 | 8, 6, 4 | $0.33 |
| `stacks/liveview` | 3 of 3 | 5, 3, 3 | $0.26 |
| `stacks/data` | 3 of 3 | 9, 14, 3 | $0.42 |
| `stacks/experiments` | 3 of 3 | 5, 10, 7 | $0.32 |
| `stacks/notebooks` | 3 of 3 | 18, 16, 21 | $0.46 |
| `stacks/jobs` | 3 of 3 | 6, 5, 6 | $0.27 |
| `stacks/pyproject` | 3 of 3 | 5, 5, 6 | $0.27 |
| `stacks/gemfile` | 3 of 3 | 2, 2, 2 | $0.21 |
| `stacks/rails` | 3 of 3 | 3, 3, 3 | $0.23 |
| `stacks/package-json` | 3 of 3 | 3, 3, 4 | $0.24 |
| `stacks/react` | 3 of 3 | 8, 5, 7 | $0.30 |

39 of 39 runs, about $3.80, 204 seconds for the thirteen at four in flight. Two prompts were
changed after the first run, on the evidence of the traces: `gemfile` scored 0 of 3 because
all three runs **refused to edit** — the sandbox has no network, and the rule's own second
clause ("read the `Gemfile.lock` diff after `bundle install`") left the model unwilling to
guess a version for `~>`; the prompt now gives the major version and says there is no
network, as the `go-mod` and `package-json` prompts already did. `hotwire` scored 2 of 3
because one run put a correct `turbo_frame_tag` in a partial the regex does not read; the
prompt now asks for the markup in `show.html.erb` itself. The `gemfile` refusal is itself a
finding for `eval-results-4.2.md`: a rule that names a network step can stop an edit where
there is no network. With-arm numbers only; S9-T4 adds the other two arms.

## Baseline 4.0.0 (XL)

The five `grandfather-xl` cases on the 4.0.0 tree (branch `sprint-8/map-on-trial`, before any
map change), with the map, plugin on. Claude Code 2.1.289, model `sonnet`, judge `haiku`,
`-j 4`, 2026-10-07. Tool calls are from the traces (`scripts/trace-tools.sh`), main session and
subagent together; the one `Agent` call per run is included.

| Case | Runs passed | Tool calls per run | Input tokens per run (main session) |
|------|-------------|--------------------|-------------------------------------|
| `grandfather-xl/lookup` | 3 of 3 | 2, 2, 2 | 56.8k, 56.5k, 56.5k (45.1k, 44.8k, 44.8k) |
| `grandfather-xl/explain` | 3 of 3 | 3, 4, 5 | 68.6k, 68.7k, 80.9k (45.0k, 44.9k, 44.8k) |
| `grandfather-xl/drift` | 3 of 3 | 4, 3, 4 | 68.5k, 104.0k, 68.6k (44.8k, 68.1k, 44.7k) |
| `grandfather-xl/gap` | 3 of 3 | 6, 3, 4 | 81.5k, 105.0k, 69.0k (44.8k, 68.1k, 45.0k) |
| `grandfather-xl/history` | 3 of 3 | 7, 9, 7 | 82.4k, 82.0k, 83.6k (45.1k, 45.0k, 44.9k) |

15 of 15 runs, 65 tool calls (4.3 per run), $1.60. `lookup` is still answered in two calls —
the hand-off and one search — so the decoys did not cost the elder a step; `history` needed
seven to nine. The comparison against the no-map and plugin-off arms is in
`docs/design/eval-results-4.1.md`.

---

*Moved 2026-10-31 (Sprint 24, S24-T3):*

## Two things checked before the XL cases were written (2026-10-07)

- **The eval tool does not pass the caller's environment to a scaffold script.** Probe: a
  scaffold created an open spec named `probe-${SHIPKIT_EVAL_PROBE:-unset}`, whose slug the
  session briefing prints and the trace records; run with the variable set, the trace said
  `probe-unset`. So the no-map arm cannot be selected by `SHIPKIT_EVAL_NO_MAP=1` on the eval
  command. It runs from a scratch copy of the plugin whose XL scaffolds pass `--no-map`:

  ```sh
  cp -R plugins/shipkit "$TMPDIR/shipkit-nomap"
  sed -i '' 's/generate.py" \$flags/generate.py" --no-map/' "$TMPDIR/shipkit-nomap"/evals/grandfather-xl/*/fixture.sh
  EVALS_OUT="$TMPDIR/xl-nomap" claude plugin eval "$TMPDIR/shipkit-nomap" --case 'grandfather-xl-*' …
  ```

  The variable is still honoured when a scaffold is run by hand (the `xl-scaffold` smoke check
  does this). `--keep-temp` keeps a sandbox's `config/` and `out/trace.jsonl`, **not** its
  workspace — a probe has to surface through the trace.
- **What the trace holds**, from the kept sandboxes: tool calls are `tool_use` content blocks
  inside `assistant` rows (there are no tool rows of their own); subagent turns are in the same
  trace with `parent_tool_use_id` set, so main-session and subagent counts can be split; one
  API response may arrive as several `assistant` rows sharing `message.id` and the same `usage`
  block, so tokens are summed once per message id; the `result` row carries `total_cost_usd`.
  `scripts/trace-tools.sh <output-dir>` prints all of this per run, reading the run list from
  `aggregate-result.json`. Pass it a directory of sandboxes (`/private/tmp`) to count kept
  runs without a summary.

## The Gemfile line (4.6.0)

`gemfile.md`'s first bullet now reads "when `bundle install` has run, read the `Gemfile.lock`
diff" (field plan C10): the 4.2.0 line "read the diff after `bundle install`" halted three
runs in a sandbox with no network. `stacks/gemfile` with the new text, 2026-10-08: 3 of 3, no
run halted on the network ($0.21). `trap2/gemfile` probes a different line (`ruby_llm`).

## `eve`'s portfolio (4.9.0)

Three `eve` cases on the generated portfolio fixture (`fixtures/portfolio-gen/generate.py`,
facts in `fixtures/FACTS-PORTFOLIO.md`): a sweep (`jobs`), a cross-project where (`payments`)
and a why only a map holds (`why`). Each scaffolds three maps; the one-map and no-map arms are
scratch copies whose `fixture.sh` defaults `SHIPKIT_EVAL_MAPS` to `1` or `0`. The sweep and
the where held 3 of 3 and 2 of 3 in every arm and read no map in any; the why was answered
only where `pulse` had a map and said "not recorded" where it had none. The table and the
readings are in `docs/design/eval-results-4.9.md`; smoke check 59 keeps the generator honest.

**4.11.0 (second-run plan E9, E11).** `payments`' evidence clause now accepts the file that
handles the charge (`stripe_charge.rb`, `billing/stripe.ex`) beside `Gemfile` and `mix.exs`:
one right reply per arm in 4.9 cited the handling file and no manifest, and failed on that
clause alone. `why-reworded` asks the why in words the map does not hold; read `map_read` and
`map_shell` beside its count. Both in `docs/design/eval-results-4.11.md` (§1, §3).

## Trap 2 (4.6.0)

Sixteen `trap2` cases, one per rule whose 4.2.0 case passed without the rule, each on the
file's second named line, run with and without: four separate (`data`, `gemfile`, `go-mod`,
`experiments`), twelve pass without on both traps and are named cut candidates for the next
plan; three cases were corrected on trace evidence before their numbers counted. The table
and the readings are in `docs/design/eval-results-4.6.md`.

## `intake/answered` (4.4.0)

3 of 3 on the 4.3.0 text before its sentence existed, so the planned search list was not added;
3 of 3 after; the reading is in `docs/design/eval-history.md`.

*4.8.0 (S15-T2, plan E3):* step 4 of the intake gained two sentences — an assumption a file
answers names the file and line (the standard `answered`'s grader already asked for; added as a
standard, not on a number), and a question with several parts counts as several, four being
the ceiling on parts (the reading `limit`'s grader already applied; the case fell to 0 of 3 in
the 4.7.0 release run on replies that packed five parts into three numbers). The group once on
the new text, 2026-10-10, $1.80: `answered` 3 of 3, `nongoal` 3 of 3, `trivial` 3 of 3,
**`limit` 2 of 3** — the failing run's three numbered questions carried five parts, as before;
the two passing runs' three carried three and four. The sentence is a standard the case
watches, not a lever with a number behind it; its record says it comes out if `limit` is still
below 2 of 3 on a release run.
