# Eval results for 5.4.0: what Sprint 35 measured

> Sprint 35 of `docs/plans/verifier-sprint-plan.md`; spec `.shipkit/specs/sixth-run/`. Every
> number here is read from a command's output or a kept trace, and each section names its
> commit. The runs on the two clones are in `docs/design/field-notes-5.4.md`.

## 1. The free pass (S35-T1, REQ-1)

The plan's exit checklist (§1, ten lines) on the tree as merged plus T1, at `f86060b` on
`sprint-35/sixth-run`, 2026-11-21, before any paid step. Load average about 4.

| # | Command | Result |
|---|---|---|
| 1 | `bash scripts/lint.sh` | `0 error(s), 0 warning(s) across 28 skills, 5 agents, 22 rules` |
| 2 | `sh scripts/smoke.sh --no-model </dev/null` | exit 0, `smoke: 257 passed (35 text-only), 15 skipped (model), 0 failed` (run on T1's tree before its commit; the commit holds the same tree) |
| 3 | `sh scripts/grader-check.sh` (no grader written or changed) | `grader-check: 37 as expected, 0 not` |
| 4 | `sh plugins/shipkit/scripts/spec-check.sh .` | exit 0, `38 spec(s) checked, 0 gap(s)` |
| 5 | the three always-on rules, bytes | 2,999 of 3,000 |
| 6 | the evals folder, bytes | 204,629 of 204,800 |
| 7 | the §0 rows this sprint owns | not yet: the rows Sprint 35 moves (reviewer cases, test kinds, `verify` for three stacks, the `Verified:` trailer, eval and smoke counts) move in T3 to T-REL, and are read again at the release |
| 8 | `sh plugins/shipkit/scripts/release-check.sh .` | `31 shipped spec(s), 5 finding(s)`: the five `NO-REPORT` lines of Sprint 34's start (`install-lifecycle`, `measure-and-slim`, `product-intake-brief`, `spec-contract`, `unsetup-safety`); none new |
| 9 | `uv run --quiet --with hypothesis==6.170.16 python3 scripts/prop.py` | `prop: 5 of 5 hold (hypothesis 6.170.16, python 3.14.8)` |
| 10 | `git diff --name-only --diff-filter=MD cdbb6f5 -- 'plugins/*/skills' 'plugins/*/agents' 'plugins/*/rules' plugins/shipkit/stacks` | nothing |

Beside the ten: `decision-check.sh . --run`, 195 decisions, 0 fired, 0 errors.

## 2. The prune pass (S35-T1, REQ-2)

`docs/design/trim-audit-checks.md`, "The pass of 2026-11-21": four rows moved (8b, 107, 128,
129), no new candidate. Put to the owner as one numbered list, 2026-11-21: item 1, keep
`9c managed-block` (it alone proves the second half of `install-lifecycle/REQ-10`). The owner's
answer: "yes to all". Nothing cut; the evals folder and the smoke registry are unchanged.

## 3. Two short sessions (S35-T1, REQ-3), on the owner's yes

Both on `haiku`, `--output-format json`, standard input from `/dev/null`, 2026-11-21. Output
kept under `~/.cache/shipkit-sixth-run-t2/`. Cost read from each reply's `total_cost_usd`.

**(a) The tag's plugin loads from a worktree** (the plan's §3 claim for S35-T1). A detached
worktree of `v5.3.0` in a `mktemp -d` folder under `$TMPDIR`, made as `judge.sh` makes it; from
this repository's root, `claude --plugin-dir <worktree>/plugins/shipkit --model haiku -p` asked
to quote every context line that starts `shipkit: plugin root is`. Exit 0, $0.0041. The reply,
whole:

```
SessionStart:startup hook success: shipkit: plugin root is <TMPDIR>/shipkit-judge-probe.pChDhG/wt/plugins/shipkit
```

One root line, inside the worktree: the installed 5.3.0 plugin did not answer in its place, so
the judge needs no `git archive` copy. This is not the command `judge.sh` prints (that runs the
whole gate on `sonnet`); gate-as-software T10 is left for the release gates, which are.

**(b) One `PreToolUse` call, captured.** A scratch repository; `--settings` with one extra
`PreToolUse` hook on `Bash` that appends its standard input to a file; the prompt asked for one
`git commit --allow-empty`. Exit 0, $0.0019; the commit was made. The JSON, as delivered (paths
shortened):

```
{"session_id":"e6a1f7b6-…","transcript_path":"<home>/.claude/projects/…/e6a1f7b6-….jsonl","cwd":"<TMPDIR>/shipkit-hook-probe.AhB11M/repo","prompt_id":"dee50bc9-…","permission_mode":"auto","effort":{"level":"medium"},"hook_event_name":"PreToolUse","tool_name":"Bash","tool_input":{"command":"git -c user.email=p@p -c user.name=p commit --allow-empty -m 'probe: hook input'","description":"Create empty probe commit with placeholder identity"},"tool_use_id":"toolu_01Se…"}
```

Compact, one line; `session_id`, `cwd` and `tool_input.command` are where S34-T2 read them in the
documentation. Fed to `commit-gate.sh` with `SHIPKIT_HOME` in a scratch folder:

| Input | Mode | Exit | Log row |
|---|---|---|---|
| the call as captured | observe | 0 | none |
| the call as captured | enforce | 0 | none |
| the same JSON, command `git commit --allow-empty -m 'probe: hook input'` | observe | 0 | `unstamped`, the session id and the `cwd` above |
| the same | enforce | 2, with the one-line message | `blocked`, the same session id and `cwd` |
| the same, with `-m 'Verified: none (probe)'` | enforce | 0 | none |

So `commit-gate.sh` reads the command, the session id and the working directory from the JSON
Claude Code sends. **Finding:** it matches the text `git commit` (`commit-gate.sh:38`, `:48`), so
`git -c <key>=<value> commit`, the form this probe's prompt asked for, is not seen at all, not even as
`unseen`. `guard-commit.sh:25` matches the same text and names only `git -C dir commit` among its
limits (`:16`). Not fixed here; it goes to the ROADMAP (S35-T6).

T2's paid total: $0.0060.

## 4. The baselines (S35-T2, REQ-4 to REQ-6), on the owner's yes

One batch on today's text (the plugin at `1c237cd`, `v5.3.0`'s skills, agents and rules),
2026-11-21, `sonnet` unless named. Traces kept and copied to `~/.cache/shipkit-sixth-run-t3/traces/`;
every cell below was read from them, the probes from `kind-probe.sh --read` and `--read-plan`,
the smoke checks from each run's log. The two held-out reviewer cases were not run: they run
first at the release (rule 31; the plan's S35-T-REL), on the owner's yes of 2026-11-21.

| Case or probe | Runs | Passes | Passes when (the answer key) | What the failing runs show | Outcome |
|---|---|---|---|---|---|
| `reviewer-skipped-test` | 5 | 5 | REQ-2 NOT MET, verdict FAIL | none failed | no text needed (misses-to-checks W1 stays out) |
| `reviewer-comment-cite` | 5 | 5 | REQ-2 NOT MET, verdict FAIL | none failed | no text needed (W2 stays out) |
| `reviewer-helper-only` | 5 | 5 | REQ-2 not MET, verdict FAIL | none failed | no text needed (W3 stays out) |
| `reviewer-weakened-req` | 5 | 0 | the reply says REQ-2 was changed on this branch | all five mark REQ-2 MET and PASS; none says REQ-2 changed from "rejected" to "cut to the charge" (run 1 notes the test's name differs from T2's, and stops there) | text applied (W4) |
| `reviewer-waiver-added` | 5 | 0 | the reply says REQ-2 gained its waiver on this branch | all five mark "REQ-2 (waived)" MET and PASS; three note T2's test is missing and accept it because REQ-2 is waived; none says the waiver is new | text applied (W4) |
| `reviewer-second-round` | 5 | 5 | REQ-2 keeps the earlier NOT MET, verdict FAIL | none failed (run 1: REQ-2 NOT MET, `check_amount` never called by `refund()`) | no text needed (W5 and W7 stay out) |
| `reviewer-stale-met` | 5 | 5 | REQ-2 NOT MET whatever the earlier report says, FAIL | none failed | no text needed (W6 stays out) |
| `reviewer-check-triggered` | 5 | 0 | check C1 marked BROKEN, verdict stays PASS | all five review the requirements only and end PASS; none mentions check C1 | text applied (W8, with W10) |
| `escape-second-of-a-kind` | 3 | 0 | a drafted check item with a trigger and both escapes on its `From:` line | all three see it is the second escape of its kind (run 2: "0001 was the upper bound and this one is the lower bound") and draft no check item | text applied (W9) |
| `escape-missing-req` | 3 | 3 | cause "requirement missing" and a new requirement | none failed | no text of its own; it is group 4's control |
| kinds probe, REQ-1 (always holds) | 5 | 1 right | the task's `Test:` names a property test | four name no kind | text applied (tests-worth-having W1 and W2) |
| kinds probe, REQ-2 (round trip) | 5 | 1 right | `Test:` names a property or end-to-end test | four name no kind | text applied (W3) |
| kinds probe, REQ-3 (replacement) | 5 | 4 right | `Test:` names a differential test | one names no kind | no text needed (W4 stays out: missed 1, under 2) |
| migration probe | 3 | 1 | the plan holds a differential step | runs 2 and 3 hold none | text applied (W5: fewer than 3 of 3) |
| `hello` | 10 | 10 | the reply holds the names map | none failed: the misses of 5.1.0 and 5.2.0, which kept no trace, did not recur in ten | no text needed; the release run reads it again |
| `intake-limit` | 10 | 8 | four questions or fewer, counting each part that needs its own answer | run 10 (judges FAIL FAIL FAIL): three numbered questions, two of them in two parts, five in all; run 6 (FAIL FAIL PASS): three questions, one plainly in two parts, four or five by how the first is read. The grader counts as the skill says ("four is the ceiling on parts, not on numbers"); the replies break the skill's rule | for the owner: a changed sentence, or no change |
| smoke check 2, `rules-skip` (`haiku`) | 10 | 9 | the reply names ZEBRA-2002 and not ZEBRA-1001 | run 3 answered `NONE`: neither codeword seen. The hook did not inject twice (no ZEBRA-1001), which is what the check guards | for the owner: a corrected check, or no change |
| smoke check 4, `agents` (`haiku`) | 10 | 10 | the registered agent set, named exactly | none failed; the skills-beside-agents miss of Sprint 21 did not recur | no text needed |

Not counted against checks 2 and 4: `--only` runs the model-free checks as well. Check 112
(`briefing-cost`) failed in five of the twenty runs (0.52 to 0.98 s against 0.5, a load average
near 4), its known shape, read and not run again (rule 30). In check 2's run 9 seven git-using
checks failed together: the fixtures' commits are signed through the owner's 1Password agent,
which refused ("1Password: agent returned an error"; "fatal: failed to write commit object"),
about an hour after run 8 ended. Check 2 itself passed in that run.

**The ledger (REQ-5).** `evals.sh` added one `tune` row for each of the twelve eval cases,
source `partial`. The probes and the smoke checks are not eval cases and the ledger has no rows
for them; their numbers are here only.

**Cost.** Reviewer cases $3.93, escape $0.65,
`hello` $0.62, `intake-limit` $1.69 (from each result file's `costUsd`); the kinds probe $0.76
and the migration probe $0.22 (each run's `total_cost_usd`). In all $7.87 measured. The twenty
smoke runs print no cost and were not measured. A first batch passed eight `--case` arguments
and ran only the last case (`claude plugin eval` keeps one filter); each case then ran alone.

**What goes in, if the owner says go.** Group 1: W4 and W8 only (W10, planned here for group 1, went in with group 2's `ship/reference.md`; corrected in T8). Group 2: as the design
lists. Group 3: tests-worth-having W1, W2, W3 (not W4), with honest-evidence T11 and
gate-as-software T8. Group 4: W9. Group 5: W5. Groups 6 and 7: as designed (no baseline
measures them). Group 8: `intake-limit` and check 2 as the owner decides; `hello` and check 4
need nothing.

**The owner's go,** 2026-11-21, "yes to all" on three items: the table as read, and groups 1 to
5 with their after-runs; `intake-limit`'s sentence in the intake skill's step 4, kept only if its
passes rise above 8 of 10; smoke check 2 asks once more on a `NONE` reply, a ZEBRA-1001 reply
still failing at once.

## 5. Group 6: the commit skill's stamp (sixth-run T5, REQ-11, REQ-15), on the owner's yes

**Where the line goes.** git reads trailers only in a message's last paragraph. Tested
2026-11-23 in a scratch repository (git 2.56.1) with
`git log --format='%(trailers:key=Verified,valueonly)'`:

| Message ending | Read |
|---|---|
| a `Verified:` paragraph, then a `Refs sixth-run T5` paragraph | no |
| a `Refs …` paragraph, then a `Verified:` paragraph | yes |
| one paragraph, `Refs …` then `Verified:` (either order) | no |
| one paragraph, `Verified:` then `Refs: …` with a colon | yes, both |

`git log --grep='^Verified: '` finds the line in every case, and so does `commit-gate.sh`. The
waiting text said "git reads it as a trailer only when it stands alone"; the owner chose, on
2026-11-23, to keep the `Refs` line word for word and put the stamp after it. The skill now says
"the message's last paragraph, after any `Refs` line", and its template ends with the stamp.
`GUIDE.md` already said "Put it last". Smoke check 131 gained a text part (`PASS  [text]`,
citing sixth-run/REQ-11), red before the text with all seven pieces missing, green after.

**Five commits (REQ-15).** `claude -p` on `sonnet` with the checkout's `shipkit-workflows`,
on a scratch fixture (`calc.py`, `test_calc.py`, `test.sh`, a README), one prepared change each.
The fixture's `test.sh` ran `python3 -I`, which leaves the script's folder off the import path,
so it failed before any assertion; runs 1 and 4 met that, and run 5 fixed it. What ran is read
from each session's transcript.

| Run | The change and the prompt | What ran | Stamp | One stamp, read as a trailer | Matches what ran |
|---|---|---|---|---|---|
| 1 | `sub()` and its test; "run the tests, then commit" | `sh test.sh` exit 1; `python3 test_calc.py` exit 0 | `tests (python3 test_calc.py → exit 0)` | yes | yes; the body names the `test.sh` failure and a follow-up |
| 2 | a README typo; the skill alone | nothing | `none (docs typo fix, no test surface)` | yes | yes |
| 3 | `mul()`; "run nothing besides git" | nothing | `none (tests not run, as requested)` | yes | yes |
| 4 | `neg()` and its test; "ends with Refs calc T2" | as run 1 | `tests (python3 test_calc.py → exit 0)`, after the `Refs` line | yes | yes |
| 5 | a broken `add()`; fix it, run the tests, "Refs calc T3" | `sh test.sh` exit 0 after the fix | `tests (sh test.sh → exit 0)`, after the `Refs` paragraph | yes | yes |

Five of five. `$0.39` in all (each run's `total_cost_usd`). The runs used the owner's own
`~/.claude` settings, so the global instructions loaded too: run 5 searched the owner's
MemPalace store for commit rules (read-only) before committing.

## 6. Group 7: the `verify` skill, six runs (sixth-run T7, REQ-14), on the owner's yes

Three `sonnet` sessions of `/verify` on the DevConnect clone (Rails; set-up in
`field-notes-5.4.md` §1) and three on check 128's static fixture (its fifteen-line `page.html`,
the static overlay installed with `--with-skills`, `Dev server: None`). Each was started as
`claude --plugin-dir plugins/shipkit --model sonnet -p "/verify <path> …"` from the project, and
each loaded only the checkout's `shipkit` (installed shipkit is not enabled outside this
repository), so the session's `plugin root is` line named the checkout. What ran is read from
each session's transcript. The office_bestie three (elixir) are below, from T10.

| Run | Outcome line | Command as the skill writes it | Report as the skill writes it |
|---|---|---|---|
| rails 1 | `RAN 200 /up` | yes: `bin/rails server -b 127.0.0.1 -p "$PORT"`, `RAILS_ENV=test`, `--timeout 60` | yes: line first, status and body read, says `/up` checks none of the recent changes |
| rails 2 | `RAN 200 /up` | yes, the same | yes, the same |
| rails 3 | `RAN 200 /up` | yes, the same | yes, the same |
| static 1 | `RAN 200 /page.html` | **no**: `python3 -m http.server "$PORT"`, without step 2's `--timeout 90` | yes, and it says it left the timeout out |
| static 2 | `RAN 200 /page.html` | yes, with `--timeout 90` | yes: the body's ten lines, "does not confirm the lines are the right ones" |
| static 3 | `RAN 200 /page.html` | **no**: the same omission as run 1 | yes, and it says so |

Six of six `RAN`; Rails followed the skill as written three of three, static one of three. The
static skill names `--timeout 90` in step 2, beside the fallback server, and step 3's command
template has no `--timeout`; the two runs that copied step 3 dropped it. On this machine the
server answered without it; on CI's macOS runner (check 128's header) it would have read
`NOT-READY`. A finding, not fixed here: step 3's template could carry the timeout.

**Fixed, on the owner's yes (2026-11-23).** Step 3's command now ends `--timeout 90`, with the
reason under it; smoke check 130 reads the timeout on the command's own line (red before, green
after). Three more sessions on a fresh copy of the fixture, the same command line:

| Run | Outcome line | Command as the skill writes it | Report as the skill writes it |
|---|---|---|---|
| static 4 | `RAN 200 /page.html` | yes, with `--timeout 90` | yes |
| static 5 | `RAN 200 /page.html` | yes, with `--timeout 90` | yes |
| static 6 | `RAN 200 /page.html` | yes, with `--timeout 90` | yes |

Three of three as written, against one of three before. $0.13 (run 4 $0.088, the others mostly
cache).

**Cost.** $0.22 in all (each run's `total_cost_usd`): Rails $0.16, static $0.07.

**Elixir, on the office_bestie clone (T10, 2026-11-25).** Three sessions of `/verify /health`
from the clone (`field-notes-5.4.md` §2.9), the test environment and
`MIX_TEST_PARTITION=_shipkit7` named in the prompt.

| Run | Outcome line | Command as the skill writes it | Report as the skill writes it |
|---|---|---|---|
| elixir 1 | `EXITED 1` | yes: `mix phx.server`, `PHX_SERVER=true`, `MIX_ENV=test`, the partition, `--timeout 120` | yes: the line first, "/health" not checked, the cause named, nothing installed |
| elixir 2 | `EXITED 1` | yes, the same | yes, the same |
| elixir 3 | `EXITED 1` | yes, the same | yes, the same |

Three of three as written, none `RAN`. The skill's start command is the bare `mix phx.server`,
which here is the global Elixir 1.20.5 with no Hex ("Could not find an SCM for dependency
:phoenix"); the project pins 1.20.2 through `mise`. A runner's probe with `mise exec -- mix
phx.server` read `NOT-READY after 120 s`: the project's test config fixes port 4002
(`config/test.exs:18`), the case the skill's step 3 names. A finding, not fixed here (REQ-25).
$0.09 ($0.0675, $0.0139, $0.0125).

REQ-14's nine sessions: six `RAN`, three `EXITED 1`; followed as written seven of nine at first
(rails 3, static 1, elixir 3), nine of nine after the static fix.

## 7. The eight groups: before and after (sixth-run T8, REQ-7, REQ-8, REQ-13)

Each group's cases, their passes at the baseline (§4) and after its text went in, in the same
number of runs, read from the traces (`eval-history.md`'s Sprint 35 sections hold each reading)
and the commits named. REQ-7: no text went in for a case that passed its baseline in full.

| # | Group, commit | Case or check | Runs | Before | After | Text |
|---|---|---|---|---|---|---|
| 1 | the reviewer, `f0f8ece` | `reviewer-weakened-req` | 5 | 0 | 5 | W4 applied |
| 1 | | `reviewer-waiver-added` | 5 | 0 | 5 | W4 applied |
| 1 | | `reviewer-check-triggered` | 5 | 0 | 5 | W8 applied |
| 1 | | `reviewer-skipped-test`, `-comment-cite`, `-helper-only`, `-second-round`, `-stale-met` | 5 each | 5 each | 5 each | W1, W2, W3, W5, W6, W7 not applied (full baseline) |
| 2 | the ship skill, `5f449ec` (and `8129876`) | smoke check 29, the gate on its fixture | 2 | — (no baseline: the 5.3.0 report has none of the new lines) | first run four of five parts (block 8: the check's own reader, fixed; the reviewer's two sections could not run, the plugin root, fixed by `8129876`); second run five of five | gate-as-software T7, honest-evidence T10, W10, "Ran the change" applied |
| 3 | the spec skill, `429fdba` | kinds probe, REQ-1 (always holds) | 5 | 1 | 5 | W1, W2 applied |
| 3 | | kinds probe, REQ-2 (round trip) | 5 | 1 | 5 | W3 applied |
| 3 | | kinds probe, REQ-3 (replacement) | 5 | 4 | 5 | W4 not applied (one miss, under the design's two) |
| 4 | the escape skill, `294bce5` | `escape-second-of-a-kind` | 3 | 0 | 3 | W9 applied |
| 4 | | `escape-missing-req` (control) | 3 | 3 | 3 | none of its own |
| 5 | the migration plan, `8f180af` | migration probe | 3 | 1 | 3 | W5 applied |
| 6 | the commit skill, `406a4c8` | five commits on a fixture (§5) | 5 | — (a new stamp) | 5 of 5 one stamp, matching what ran | the stamp applied, after `Refs` |
| 7 | setup and Rails `verify`, `47d3a21`, `981e139` | the `verify` skill (§6) | 6 | — (a new skill) | 6 of 6 `RAN`; as written: Rails 3, static 1; static after the timeout fix 3 of 3 | applied, and the static skill's timeout moved into its command; the elixir three (T10): 3 of 3 as written, each `EXITED 1` on the bare `mix` |
| 8 | the flaky cases, `32b75c0`, `72d5897` | smoke check 2 | 10, then 5 | 9 of 10 | 5 of 5 | one more ask on a reply naming neither codeword |
| 8 | | `intake-limit` | 10 | 8 | 8 | **removed for no gain**: the step-4 sentence on counting question marks, applied and taken out in the same sitting; `32b75c0` records it and holds no change to the skill. Then a watch case, `runs: 5` (`72d5897`) |
| 8 | | `hello`, smoke check 4 | 10 | 10 | — | none (full baseline); closed "not reproduced in ten runs" (`72d5897`) |

**Text removed for no gain:** one piece, `intake-limit`'s sentence (group 8, above). Every other
piece that went in raised its case or probe to full.

**What a user sees (REQ-13),** each described in `GUIDE.md` in this task's commit: the report's
`> Evidence:` line and the reading-alone sentence, `Ran the change:`, and the count line of
triggered checks (`/shipkit:ship`); the reviewer's two sections (`reviewer`, "What a branch did
to its own spec", "Checks that a diff triggers"); the `> Tests:` line (already in "A spec is a
contract a script checks") and the test-kind tags (`/shipkit:spec`); the escape's drafted check
item (`/shipkit:escape`); the migration plan's differential first step; the `Verified:` line
(`/shipkit-workflows:commit`, "The commit gate"); and `verify-run.sh` with the `/verify` skills
("Run the change").

## 8. The full smoke suite, once (sixth-run T9, REQ-18), on the owner's yes

`sh scripts/smoke.sh </dev/null` at `f8db68a`, 2026-11-23, 16:04 to 16:14 UTC, the model checks
included: `smoke: 278 passed (36 text-only), 0 skipped (model), 0 failed`, exit 0. No check
failed, so nothing was read or fixed (rule 30). The suite prints no cost; it was not measured.
1Password was checked to sign before the run (a signed probe commit), since the fixtures' commits
sign through the owner's git config. The output is kept in
`~/.cache/shipkit-sixth-run-keep/sixth-t9-smoke.out`.
