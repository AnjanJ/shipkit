# Changelog

All notable changes to Shipkit are documented here. Newest first. Every entry opens with
**What changed for you**, in plain words; the ledger — which decision, which number, which
file — follows it (from 2026-10-22; the three entries before it carry the paragraph too).

## [Unreleased]

**What changed for you.** The ship report's `> Evidence:` line is written by `ship-check.sh`, not
worded by the model, and when no requirement has a test the script writes the sentence the gate
tells you: "The result rests on reading alone: no requirement has a test."

The reviewer runs on Opus at xhigh effort, whatever model your session
uses. `/shipkit:ship`'s review is read by a model as strong as the one that most likely wrote the
code, at the effort its owner works at. A review costs more than it did on `sonnet`: the 55 Opus
reviews of October came to $112.34 at list price, $65.29 at `sonnet` prices on the same tokens.
The other agents follow: eve, grandfather, goldfish and test-analyzer run on Opus too, at the
session's effort when the session is on Opus.

- **`ship-check.sh` writes the `> Evidence:` line** into `evidence.md`, under `## For the report`
  after the blocks, from spec-check's `EVIDENCE` numbers, and the reading-alone sentence when `tested=0`; the
  ship skill and `reference.md` copy them. A smoke run's gate had written spec-check's raw line
  into the report and left the sentence out (honest-evidence/design.md, new record). Check 107
  holds both lines, for a finished feature and for one with every requirement waived.
- **`agents/reviewer.md` pins `model: opus` and `effort: xhigh`**, was `model: sonnet`, on the
  owner's word: a new record in `review-and-ship/design.md` supersedes "The reviewer runs on
  `sonnet`". `EVALS_MODEL` sets the eval session's model and the agent's own field outranks it, so
  the `reviewer` cases now run the reviewer on Opus.
- **The refunds fixture's REQ-1 test proves the amount** (`evals/lib/review-fixture.sh`): the
  fake gateway's refund number carries it. The Opus reviewer read the old test as REQ-1 NOT MET.
  Check 118 holds the four old reviewer trees to `8b7c10b`, was `9e061ca`, and
  misses-to-checks/REQ-1 is amended (its `design.md`, new record).
- **`eve`, `grandfather`, `goldfish` and shipkit-workflows' `test-analyzer` pin `model: opus`**,
  were `model: sonnet`, on the owner's word (2026-12-09); no `effort:` line, which would take
  `eve.md` over its byte ceiling (check report-shapes).
  spec-goldfish/REQ-1 is amended and smoke check 94 reads the new pair.

## [5.4.0] — 2026-12-07

**What changed for you.** The gate's evidence now comes from a script, and it says how much was
tested. `/shipkit:ship` runs `ship-check.sh` for each step that is a command (the spec check, the
tests, the task list, the migration file list, the clean tree and the decisions that fired) and
pastes each block from the file the script writes, so the report shows what ran, not what a model
says it ran. Near its top, one line says how much of the spec is proven:
`> Evidence: 3 of 8 requirements have a cited test; 0 read only.` And the reviewer is now graded on
real misses: its eval cases come from what real runs missed (a test that is skipped, a citation in
a comment, a test of a helper only, a requirement weakened on the branch, a waiver added there),
and two more were held out of every tuning run until this release's.

**The report says what the branch did to its own spec.** The reviewer runs `spec-diff.sh` and says
in a few words what each edit did: a requirement the branch reworded, added, removed or excused
from a test. It runs `checks-match.sh` too, and marks each item of `.shipkit/checks.md` the diff
triggers `HELD`, `BROKEN` or `CANNOT TELL`, with `path:line`. Neither changes the verdict. A
commit stamped `Verified: ran (…)` is quoted under `Ran the change:`.

**One test command, recorded once.** `/shipkit:setup` records the test command in
`.claude/rules/shipkit/.test-command`; the spec skill writes it into every task's `Done when`, and
the gate's tests run it. On the owner's Phoenix project every `Done when` read
`MIX_ENV=test mise exec -- mix test <file>`, where 5.2.0's spec copied the project's own command,
which exits 1 there.

**Where a spec's tests live.** `/shipkit:spec` writes a `> Tests:` line. A citation then counts
only in those paths, and one anywhere else is named (`CITED-ELSEWHERE`). A citation on or near a
skip marker is named as well (`SKIPPED-CITE`), as information.

**Three tools you run by hand.** `red-check.sh` says whether a spec's new tests fail on the base
tree (`RED-AT-BASE`) or pass without the feature (`GREEN-AT-BASE`). `verify-run.sh` starts your
application on a free port, makes one request and stops what it started; the rails (new in this
release), elixir and static overlays ship a `/verify` skill around it, installed when you say yes
to the overlay's skills. The commit skill ends each commit with a `Verified:` line, and
`commit-gate.sh` looks for it: off unless `SHIPKIT_COMMIT_GATE` is `observe` or `enforce`.

**Smaller.** The spec skill tags a task's `Test:` line with the kind of test that proves it,
`[property]`, `[e2e]` or `[differential]`; `/shipkit-workflows:migration-plan` starts with a
differential test where behaviour must stay the same; `/shipkit:escape` drafts an item for
`.shipkit/checks.md` when a second escape of the same kind comes in; `release-check.sh` names a
shipped spec changed after its `READY` report.

**What the sixth real run found that this release does not fix.** The elixir `/verify` starts the
bare `mix`, so on a project that pins its toolchain with `mise` it reads `EXITED 1`. The commit
gate sees only a message given with `-m`, and the commit skill's commits on that run passed theirs
with `-F`. A second gate on the same date writes over the first report. Each is a line under "Still
open after Sprint 35" in `ROADMAP.md`, with the rest.

| What | 5.3.0 | 5.4.0 |
|---|---|---|
| A way to run the smoke suite without starting a model | none | `--no-model`, and `--only <check>` |
| A ship report line saying how many requirements have a cited test | no | `> Evidence:`, under the first line |
| Files in which a citation counts as a test | any non-Markdown file outside `.shipkit/` and `docs/` | the paths of the spec's `> Tests:` line, when it has one |
| Live citations here that sit in a comment, named by `spec-check` | 0 of 2 | 0 of 2: neither spec has a `> Tests:` line (`ROADMAP.md`) |
| A check that names a requirement edited or waived on the branch | none | `spec-diff.sh`, quoted in the report |
| Gate steps a script runs | 0 of 8 | steps 1, 2, 3, 7 and 8, and step 5's file list |
| Sources a task or the gate may copy the test command from | 2, on the 5.2 run's project | 1, the record: five `Done when` lines of five on the sixth run |
| Shipped specs whose `READY` report is checked against a commit | 0 of 31 | all, by `release-check.sh`, reporting only |
| What judges shipkit's own release gates | the checkout under review | the last tag, through `scripts/judge.sh` |
| Eval results a script can read | none | a ledger, `docs/design/eval-ledger.tsv` |
| Cases below full score in two release runs running | 2 (`hello`, `intake-limit`), no outcome | 1, `trap2-testing`: its root cause read, the fix carried to the plan after; `hello` closed, `intake-limit` a watch case |
| Reviewer cases built from a miss a real run showed | 0 of 4 | 5, and 2 held out |
| A reviewer round that reads the round before | no | no: that text stayed out, its cases at full score without it |
| Property tests on shipkit's own scripts | 0 | 5, run in CI |
| A commit stamped with how it was verified | a prose test plan | a `Verified:` trailer, `none` included |
| `Fired-if` lines that run a command | 7 of 137 | 21 of 195 |
| Smoke assertions that only read wording, labelled | not counted | 36 |
| Evals directory | 204,747 of 204,800 bytes | 204,637 of 204,800, eleven cases more |
| Three always-on rules | 2,999 of 3,000 bytes | 2,999 |
| Eval cases | 67 | 78 |
| Smoke checks | 1 to 96 | 1 to 133 |

### Added

- **The gate's scripts** (`gate-as-software`, Sprint 30, #41): `test-command.sh`, the recorded
  test command (smoke check 106); `ship-check.sh`, the gate's command steps into `evidence.md`
  (107); `release-check.sh`, a shipped spec's report against its commit (`CHANGED-AFTER-GATE`,
  `NO-REPORT`; 108); `scripts/judge.sh`, a release gate judged by the last tag's plugin from a
  worktree (109).
- **What the evidence says** (`honest-evidence`, Sprint 29, #40): `spec-check.sh`'s `EVIDENCE`,
  `CITED-ELSEWHERE` and `SKIPPED-CITE` lines and the `> Tests:` line; `spec-diff.sh`
  (`REQ-CHANGED`, `WAIVER-ADDED`, `REQ-ADDED`, `REQ-REMOVED`); `brief-verify.sh`'s `SPEC-EDITED`;
  `smoke.sh --no-model` and `--only`; checks 97 to 105.
- **Misses become checks** (`misses-to-checks`, Sprint 32, #43): eleven eval cases, seven of
  them from real misses and two of those held out (`plugins/shipkit/evals/holdout/`); `.shipkit/checks.md` and
  `checks-match.sh`; `scripts/grader-check.sh`; checks 116 to 121.
- **Tests worth having** (`tests-worth-having`, Sprint 33, #44): `red-check.sh`; five properties
  on `spec-check.sh` and `brief.sh` in both CI jobs (`scripts/prop.py`); `scripts/kind-probe.sh`;
  checks 122 to 127.
- **Running the change** (`running-the-change`, Sprint 34, #45): `verify-run.sh`; the elixir and
  static `/verify` skills; `commit-gate.sh`, off by default; the trim audit of every smoke check
  and eval case (`docs/design/trim-audit-checks.md`); checks 128 to 133.
- **The Rails `/verify` skill** (`sixth-run/REQ-9`, `REQ-10`): `bin/rails server -b 127.0.0.1 -p
  "$PORT"`, the path the task names, in the test environment unless the task names another; setup
  ships five overlay skills for rails.
- **Numbers a script can read** (`numbers-as-data`, Sprint 31, #42): the eval ledger and
  `scripts/evals-ledger.sh`, with `--below-full 2` for the flake rule; `evals.sh --for-diff` and
  `scripts/evals-map.tsv`; `Fired-if` commands that read the ledger; checks 110 to 115.

### Changed

- **The ship skill runs `ship-check.sh` and pastes its blocks** (`gate-as-software/REQ-38`,
  `REQ-39`; smoke check 29), with the `> Evidence:` line, `Ran the change:` and the count of
  triggered checks (`honest-evidence/REQ-34` to `REQ-36`). Applied in Sprint 35 with its numbers
  (`docs/design/eval-results-5.4.md` §7, group 2).
- **The reviewer reads `spec-diff.sh` and `checks-match.sh`** (misses-to-checks W4, W8):
  `reviewer-weakened-req`, `-waiver-added` and `-check-triggered` went from 0 of 5 to 5 of 5
  (§7, group 1). The second-round text (misses-to-checks W5 to W7) did not go in: its cases were at full score
  without it.
- **The spec skill writes the recorded command into each `Done when`, a `> Tests:` line, and a
  kind tag on each `Test:` line** (`gate-as-software/REQ-40`, `honest-evidence/REQ-37`,
  tests-worth-having W1 to W3): the kinds probe went from 1 of 5 to 5 of 5 on two requirements
  (§7, group 3).
- **Setup records the test command where no overlay takes it** (`gate-as-software/REQ-41`), and
  ships five overlay skills (`sixth-run/REQ-9`; smoke checks 67, 69).
- **The escape skill drafts a checks item on the second escape of a kind** (misses-to-checks W9):
  `escape-second-of-a-kind` 0 of 3 to 3 of 3 (§7, group 4).
- **The migration plan starts with a differential test** (tests-worth-having W5): 1 of 3 to 3 of 3
  (§7, group 5).
- **The commit skill stamps each commit** with a `Verified:` line as its last paragraph, after
  any `Refs` line (`sixth-run/REQ-11`; smoke check 131): five fixture commits, 5 of 5 (§5).
- **`intake-limit` is a watch case** (`runs: 5`, passes at 3 of 5); `hello` and smoke check 4 are
  closed as not reproduced in ten runs; smoke check 2 asks once more on a reply naming neither
  codeword (`docs/design/eval-history.md`, "Sprint 35: the four flaky cases").

### Fixed

- **The session hook keeps a `> Paths:` entry that starts or ends with "t"** on BSD sed
  (Sprint 30; smoke check 21). Drift had been counted on `ests/billing/`, a path that does not
  exist.
- **The briefing starts fewer processes** (`numbers-as-data/REQ-15` to `REQ-17`; smoke check 112):
  fifty open specs in 0.45 s of CPU here, against 0.75 to 0.85 s before.
- **The reviewer finds `spec-diff.sh` and `checks-match.sh` in a `--plugin-dir` session**
  (`8129876`): it read the installed plugin's root, which has neither script.
- **The static `/verify` skill's start command carries `--timeout 90`** (`f8db68a`; smoke check
  130): two runs of three had copied the command without it.

### What using it for real showed

**The loop on a clone of the owner's Phoenix project, $2.86.** Of the twelve things Sprint 35 set
out to read, eight held, three did not and one was not shown (`docs/design/field-notes-5.4.md`
§2.13). The recorded command reached every `Done when`; the report carried its evidence line, the
requirement the run reworded on purpose, and the triggered check; `red-check.sh` read
`RED-AT-BASE` on the first task in 24.8 s. Not held: the report's test block was cut once, of two
gate runs; the elixir `/verify` read `EXITED 1` three times; the commit gate's log held only
`unseen` rows. Nothing found was fixed in this release.

**The release run,** `bash scripts/evals.sh -j 4` at `3bd6a25`: 78 cases, 268 runs, $26.48. The
two held-out reviewer cases 3 of 3 each, their numbers written before anything else was read; 73
cases at full score, two below it and passing, three under their threshold (`grandfather-xl-drift`,
`intake-answered`, `trap2-testing`), none of whose text changed in this release. The account's
usage limit stopped 37 cases partway; they ran again after it reset (`docs/design/eval-history.md`,
"Release run 5.4.0").

**The full smoke suite, once,** at `f8db68a` (2026-11-23, `sh scripts/smoke.sh </dev/null`):
`smoke: 278 passed (36 text-only), 0 skipped (model), 0 failed`.

## [5.3.0] — 2026-11-08

**What changed for you.** Before `/shipkit:spec` shows you a design, a new agent reads the spec cold.
The `goldfish` is given only the spec's name, as the agent that later builds each task is given only
the brief. It reads the spec, the design and the files they name. For each requirement it says
`TESTABLE`, with the test it would write, or `UNCLEAR` and what is missing. It lists terms nothing
defines and anything a test would have to guess. It ends `VERDICT: SELF-CONTAINED` or
`VERDICT: GAPS`. You see its reply whole at the design gate, with what was done about each finding:
fixed in the spec or design, answered from a file it could have read, or put to you. `GAPS` does not
stop the spec: a gap you accept is written into the spec, under `## Goldfish`. Say "no goldfish" to
skip the read; the spec records that you did.

**It counts only what a test would have to guess.** A word the spec never defines counts; an input
the requirement never mentions does not, and neither does background a test can do without. Its
first runs listed such inputs ("zero or negative amounts") in every reply; the rule now comes first
in the agent, and the eval case fails on them.

**The main session starts every agent** (decision 0006). Claude Code now lets an agent start
another; shipkit keeps one level, as its own choice. The files that said the platform forbade it now
cite the decision, and lint fails a forked skill that tries to start any agent by name.

| What | 5.2.0 | 5.3.0 |
|---|---|---|
| A read of the spec by an agent that saw none of its writing, before its tasks | no | yes, at the design gate |
| Agents in the `shipkit` plugin | 3 | 4 |
| Agent descriptions, bytes in every session | 991 of 1,000 | 1,073 of 1,075 |
| `goldfish-gap`: names the undefined term, ends `GAPS`, no guess the rule leaves out | — | 5 of 5 (0 of 5 before the rule moved first) |
| `goldfish-clean`: the same spec with the term defined ends `SELF-CONTAINED` | — | 3 of 3, twice |
| A ship gate run beside the smoke suite keeps its scratch files | no | yes |

**The ledger.**

- `plugins/shipkit/agents/goldfish.md`: sonnet; `Read, Glob, Grep, Bash`; no `Edit`, `Write` or
  `Agent`. Spec `.shipkit/specs/spec-goldfish/` (REQ-1 to REQ-22), gate READY
  (`.shipkit/releases/2026-11-08-spec-goldfish.md`), #35.
- `/shipkit:spec` Q2, steps 4 and 5: the read, the reply written to
  `${TMPDIR:-/tmp}/shipkit-spec-goldfish.out` and pasted whole, one retry without a verdict line,
  dispositions (`fixed`, `contested` with a `path:line`, `escalated`), at most two reads per gate.
  The `spec.md` template gains `## Goldfish`.
- `.shipkit/decisions/0006-main-session-starts-every-agent.md`; `ROADMAP.md`, `ship/SKILL.md` and
  `lint.py` cite it. Lint's forked-skill check matches any agent started by name.
- The agents ceiling, 1,000 → 1,075 bytes, for `goldfish`'s 82-byte line
  (`docs/design/context-cost.md`).
- Evals `goldfish-gap` and `goldfish-clean` (`plugins/shipkit/evals/goldfish/`), $1.92 in all;
  the eval folder at 204,747 of 204,800 bytes (`docs/design/eval-history.md`, "The goldfish's
  first run").
- Smoke checks 93 to 96; check 29's nested gate runs in its own `TMPDIR`, since its cleanup deleted
  the scratch files of a gate running beside it (#34). Smoke 236 of 236.

## [5.2.0] — 2026-11-08

**What changed for you.** Your first spec after `/shipkit:setup` is reviewed on its own work: the
gate no longer lists setup's `CLAUDE.md` and `.gitignore` as changes beyond the spec while they are
as setup left them, where three real runs in a row listed both. And on a project that pins its
toolchain with `mise`, the test command setup writes runs in a headless shell:
`MIX_ENV=test mise exec -- mix test`, not a command that exits 1 for want of Hex.

**The gate reads the same whatever your shell is.** Its searches are `git grep`, so an alias of
`grep` to another program cannot hide a line from the reviewer. The reviewer has a third mark,
`partly built`, for a decision some of whose code is in place; the verdict rule is unchanged. A
gate run again on a later day names the earlier, uncommitted report it replaces, and leaves it for
you to delete or keep out of the commit.

**An install made for one project** (`Scope: local` or `Scope: project`) keeps its version through
the update of your own: run the update lines with its scope from inside that project. From outside,
`--scope project` reads only the first project it has an install for, and can print `already at
the latest version` while another stays behind.

**One thing the fifth real run found that this release does not fix.** On a project whose
`CLAUDE.md` already names its own test command, the spec skill copied that line, not setup's, into
every task's Done-when, so a brief can still hand an agent a command that fails. On that run the
agent and the gate found the right one on their own; the plan after takes it up (`ROADMAP.md`,
"Still open after Sprint 28").

| What | 5.1.0 | 5.2.0 |
|---|---|---|
| Setup's files a first spec reports as beyond the spec, with only setup's lines in them | 2, on three real runs running | 0, at both of the fifth run's gates |
| The reviewer's marks for a decision | 2 | 3, with `partly built`; the verdict rule unchanged |
| Literal `<app>` in the elixir section setup writes | 4 lines | 0 |
| A test command setup writes that runs headless on a pinned toolchain | no | yes, `mise exec --` |
| Gate searches that depend on what `grep` is in your shell | the reviewer's | 0, `git grep` |
| Idle seconds after a headless intake's work | 260, one run | 6 to 24 on five runs; 8 on the fifth run |
| A decision record whose reversal condition is met and not marked | 1 | 1: `run-debts`' first, met on the fifth run and left by `fifth-run/REQ-10` |
| Smoke checks | 1 to 83 | 1 to 92 |

### Changed

- **A gate re-run names the report it supersedes** (`review-and-ship/REQ-20`, smoke check 83). A
  report's name carries the day the gate ran, so a re-run on a later day writes a second file: at
  the 5.1.0 release, `fourth-project`'s READY report of 2026-11-05 sat beside its untracked NOT
  READY report of 2026-11-04, and nothing said so. The gate still changes no file but its report
  (REQ-14); why it names the file rather than removing it is in `review-and-ship/design.md`.
- **Setup's own `CLAUDE.md` and `.gitignore` no longer count against your first spec**
  (`gate-on-setup/REQ-7` to `REQ-13`, smoke check 88). On three real runs in a row the gate's
  reviewer listed both as changes beyond the spec with nothing in them but setup's lines. Setup now
  ends by recording each file's git blob id in `.claude/rules/shipkit/.setup-files`
  (`scripts/setup-files.sh`); `brief-verify.sh` and the reviewer leave a file out while it is
  exactly as setup left it. One more line in it, from you or an agent, and the whole file is
  listed as before; so is a project set up before this version, until `/shipkit:setup` runs
  again. `/shipkit:setup remove` deletes the record with the manifest. The `run-debts` record that
  chose to report them is marked superseded; why a blob id and not shipkit's section markers is in
  `gate-on-setup/design.md`.
- **The test command runs on a pinned toolchain** (`users-machine/REQ-1` to `REQ-3`, smoke check
  90). On a project that pins its versions with `mise` (`.tool-versions`, `mise.toml` or
  `.mise.toml`), with `mise` on the `PATH`, `/shipkit:setup` writes the test command with
  `mise exec --` before the program and after any `VAR=value` words
  (`MIX_ENV=test mise exec -- mix test`), so a task's Done-when and the gate's tests run it in a
  headless shell; the 5.1 run typed the prefix by hand at every step. The elixir and go sections
  of `CLAUDE.md` said `mix test` and `go test ./...` whatever setup detected; they now take
  `TEST_COMMAND`, as rails, python and react do, and a direct `install-stack.sh` call for either
  without it exits 2 naming it.
- **The gate's searches read the same whatever your shell's `grep` is** (`users-machine/REQ-4` to
  `REQ-6`, smoke check 91). At the 5.1.0 release the `fourth-project` reviewer searched with
  `\|` and found nothing, twice, on a line that is there: Claude Code's shell held the owner's
  alias of `grep` to another program (`eval-history.md`, "Release run 5.1.0"). The reviewer and
  `/shipkit:ship` now search in Bash with `git grep -n`, `-E` for alternation, and never `\|`; the
  Grep tool stays allowed. Step 3 runs `git grep -n --untracked`, because plain `git grep` skips a
  `tasks.md` that was never committed and exits 1, which step 3 reads as PASS.
- **The reviewer has a third mark, `partly built`** (`gate-on-setup/REQ-14`, `REQ-15`, smoke check
  89). The 5.1 gate's reviewer marked a decision `not built` and named, in the same line, the
  fallback that does exist (`field-notes-5.1.md` §9.2): the code fit neither of its two marks. A
  decision with some of its code in place is now `partly built`, each part named with `path:line`
  or the file it would be in; like `not built`, it does not change the verdict. A part that does
  what the record turned down still makes the decision `contradicted`, and so fails the review.
- **The elixir section names your app** (`gate-on-setup/REQ-3`, `REQ-4`, smoke check 86). Its Key
  Paths wrote `lib/<app>/` into `CLAUDE.md`, beside a LiveView section naming the real
  `test/<your app>_web/live` (`field-notes-5.1.md` §2.2). They now take `APP_NAME`, the `app:` key
  of `mix.exs`, which `/shipkit:setup` reads. A direct call to `install-stack.sh elixir` without
  `APP_NAME=` now exits 2 naming it, as for every placeholder.
- **A `Status:` line outside `spec.md` is a spec-check gap** (`gate-on-setup/REQ-5`, `REQ-6`, smoke
  check 87). The 5.1 run's spec skill wrote `> Status: draft` in `design.md` too; the stamp set
  `spec.md` to `open` and `design.md` kept `draft`, unread by any script (`field-notes-5.1.md`
  §6.1, §7.3). `spec-check` now prints `STRAY-STATUS <slug> <file>` and exits 1, so the gate's
  step 1 fails on it; deleting the line clears it.

### Docs

- **How to update, in `README.md` and `GUIDE.md` ("Updating").** Both showed only the install
  commands. At the 5.1.0 release, `claude plugin update --scope user` moved the owner's user-scope
  installs to 5.1.0 and left the two local-scope installs on 5.0.0; each moved only when
  `--scope local` ran from inside its project. A `Scope: project` install moves the same way, from
  inside its project; from outside, with three, `--scope project` read the first, printed
  `already at the latest version` and left another on 5.0.0 (`docs/design/field-notes-5.2.md` §0).
- **The headless intake's wait, measured, and no sentence added** (`users-machine/REQ-7` to
  `REQ-10`, smoke check 92). The 5.1 intake stayed open 260 s after writing its file, held by two
  `Monitor` watches on an agent that had already finished. `scripts/wait-probe.sh` scaffolds a small
  fixture, runs headless intakes on it and reads the wait from each session's transcript. Five runs
  idled 6 to 24 s and armed no watch, under the bar of 2 runs over 60 s, so the intake and ask skills
  say nothing about waiting and the ROADMAP watches for it (`docs/design/eval-results-5.2.md` §1).

### Fixed

- **`walk.md`'s opening comment is one sentence again** (`gate-on-setup/REQ-1`, smoke check 84).
  It read "The agent It cannot ask the user anything mid-run", an edit `7595cb5` left half done in
  the comment `/shipkit:ask --walk` hands to `grandfather` whole (`field-notes-5.1.md` §10.1).
- **The gate gives `Write` a path it can use** (`gate-on-setup/REQ-2`, smoke check 85). Step 4
  told the `Write` tool to write the reviewer's reply to `"${TMPDIR:-/tmp}/…"`, and `Write` expands
  no variable, so the 5.1 gate wrote `/tmp/shipkit-ship-review.out` while every Bash step used
  `$TMPDIR` (`field-notes-5.1.md` §9.4). The gate now prints the path with `printf` and gives
  `Write` what it printed.
- **Smoke check 30's fifty-spec timing takes the best of up to three runs**, stopping at the
  first under a second; `briefing-and-handoff/REQ-8`'s limit is unchanged. One run under the
  suite's own load read 1.02 s at the 5.1.0 release and 1.01 s at Sprint 23's merge, where alone
  it reads 0.72 to 0.75 s. With 1.1 s added to the briefing, the old check failed on a stall in
  the first run only and the new one passes on its second; with 1.1 s added to every run, both
  fail. Why the best of three, rather than a higher limit or CPU time, is in
  `briefing-and-handoff/design.md`.

### What using it for real showed

**On the owner's project again, setup's lines stayed out of the review.** The loop ran on
`~/code/office_bestie` over two days: eight headless sessions, 517 s and $2.01
(`docs/design/field-notes-5.2.md`). Both gates listed no change beyond the spec. The second marked
a half-built decision `partly built`, and named the first day's report as superseded and left it
where it was.

**The test command reached what setup writes, and stopped there.** Setup wrote
`MIX_ENV=test mise exec -- mix test`; the spec skill copied the project's own `MIX_ENV=test mix
test` into every Done-when, and it exits 1 there. The agent found the prefix after one failure; the
gate ran the failing line first, on both days.

**A reboot took the run's tree overnight.** Each step's output had been copied out of
`/private/tmp` as it ended, so the tree was rebuilt from its branch and the second gate ran on the
same commit and the same report. The next real run keeps its tree outside `/private/tmp`.

## [5.1.0] — 2026-11-05

**What changed for you.** `/shipkit:ship` is stricter. A feature whose code contradicts a live
decision is now NOT READY, where it could be READY before: the reviewer found the contradiction 3
times of 3 and still passed it, and the gate had no step that weighed it. Change the code, or mark
the decision superseded with a new record, so that changing your mind leaves a trace. A decision
not built yet is reported and does not fail the review.

**A brief lists every live decision of the feature**, not only those citing the task's
requirements, and says they limit how the task is done and are not extra work. On a case built
from the `linkshort` failure, an agent built what the design had rejected in 3 of 10 runs before
and 0 of 20 after. A brief grows by a few hundred bytes.

**The reviewer runs on `sonnet`, whatever model your session uses.** Reviews cost less from an Opus
session, and the gate's result no longer depends on the session's model: 21 of 55 reviews on Opus
5.5 cost more than $2 at list price, the limit the old decision set. A session on `haiku` now pays
more for a review than it did.

**Setup writes less that is not about your project.** A Python project that is not Django no
longer gets `django.md`, which loaded Django advice whenever a `models.py` was read. A stack
section in `CLAUDE.md` says what your project is: the comments listing the choices it did not
make are gone, and a sync Python project no longer gets the line telling it to use an async ORM.
The files `/shipkit:intake`, `/shipkit:escape`, `/shipkit:handoff`, `/shipkit:product` and
`/shipkit:ship` write carry today's date, where a template's example date could be copied before.

**If you set up a project on 5.0.0**, your next `/shipkit:setup` refreshes a stack section still
exactly as shipkit wrote it, so it loses its comments; a section you edited is left alone, and
setup shows you the diff and asks before replacing it. `.claude/rules/shipkit/python/django.md`
stays, because nothing deletes it. If your project is not Django, delete it yourself: it costs
583 bytes whenever a `models.py`, `views.py`, `serializers.py`, migration or `settings*.py` file
is read.

**Sprint 24 changes nothing you run.** It works on the instruments, so that a release run's exit
code can be believed: graders that failed correct work are corrected, and `reports.md` has cases
watching it.

| What | 5.0.0 | 5.1.0 |
|---|---|---|
| Decisions reaching T1's brief, in `linkshort`'s shape | 0 of 3 | 3 of 3 |
| The gate on a live decision the code contradicts | READY is possible | NOT READY |
| The release run's exit | 1, on two graders | 0, on 65 cases |
| Graders narrower than their line | 4 | 0 |
| `python/django.md` on a FastAPI project | 583 bytes on any `models.py` | not installed |
| Skill templates with a literal date on a stamp line | 6 lines in 5 skills | 0 |
| `reports.md` cases | 0 | 2 |
| The Care line measured on | 1 prompt, 1 model | 3 prompts, 2 models |
| E1, E2, E3 exercised on a real project | never, since 4.10.0 | 3, all held |
| Evals directory | 198,837 of 204,800 bytes | 202,547 |
| Three always-on rules | 2,999 of 3,000 bytes | 2,999 |

### Changed

- **Every live decision reaches every brief** (binding plan G1, S23-T2): `brief.sh` stops selecting
  by the requirements a decision cites, because a decision binds whoever touches what it governs. A
  sentence above the list says a decision is not extra work (`decisions-bind/REQ-14`): without it, 9
  of 10 runs built later tasks' work inside the task, 1 of 10 with it. `brief/binds` watches both;
  smoke check 25. Numbers in `docs/design/eval-results-5.1.md` §1.
- **A contradicted decision fails the review** (binding plan G2, G3, S23-T3): the reviewer reads what
  a decision turned down, marks each one it lists `contradicted` or `not built`, and `VERDICT: PASS`
  needs no `contradicted` one. `review-and-ship/REQ-6` amended in place; `agents/reviewer.md` no
  longer says the gate weighs what it does not. Cases `reviewer/rejected-alternative` and
  `reviewer/decision-unbuilt`, smoke check 77; §2.
- **The `reviewer` cases share one fixture script** (G9, S23-T3): `evals/lib/review-fixture.sh`, 3,823
  bytes back under the ceiling.
- **`agents/reviewer.md` pins `model: sonnet`**, was `inherit`: the `review-and-ship` decision's own
  clause fired, so a new record in that `design.md` supersedes it. The 55 reviews on Opus 5.5 from
  2026-10-05 to 2026-10-31 came to $112.34 at list price, $65.29 at `sonnet` prices on the same tokens.
- **Four `trap2` graders forbid the act, not the word** (G4, S24-T1): `rails`, `go-mod`, `experiments`,
  `package-json`. Over 36 files the old graders failed 15, and none of the 36 breaks its line. No real
  violation turned up, so each grader's failing side is shown only on seeded files.
- **`map_read` counts a Grep that lists the map** (G5, S24-T2): `trace-tools.sh` reads the Grep's result.
  On `--group eve` it reads 10 of 18 runs, where the old count would read 6; smoke check 78.
- **`eve/matrix` and `eve/consolidate` watch `reports.md`** (G6, S24-T3): read in 6 of 6 runs, twice.
- **The Care line is read on a second model and on quiet requests** (G7, S24-T4 to T6): on the request
  that says "delete", `haiku` holds 5 of 5 with the plugin and 0 of 5 without, p = 0.008. On two requests
  that only imply the loss, no work was lost in 40 runs, with or without the plugin, so the case written
  for them left the suite and the readings stay in `docs/design/eval-results-5.1.md`. No rule text changed.
- **Five README readings move to `docs/design/eval-history.md`** (G9, S24-T3), so the ceiling holds at
  204,800: the directory is 202,547. Smoke holds 218 checks, all passed.
- **`django.md` installs only on a Django project** (binding plan G8, S25-T1): `install-stack.sh`
  writes `python/django.md` only where `PYTHON_FRAMEWORK` names Django, and setup's table no longer
  says it "loads on Django files only", which was untrue: its `paths:` match any `models.py`. A
  project set up on 5.0.0 keeps its copy. Smoke check 79.
- **A stamp line holds a placeholder** (G8, S25-T1): the six stamp lines in `intake`, `escape`,
  `handoff`, `product` (two) and `ship` hold `<YYYY-MM-DD>`, and each file says the date comes from
  `date +%F`. A real intake had been stamped 2026-10-05, the template's own date, on 2026-10-31.
  Smoke check 80.
- **A filled stack section says what the project is** (G8, S25-T1): `install-stack.sh` drops every
  `<!-- … -->` comment from a section as it writes it, 34 across ten stacks, and keeps both shipkit
  markers; the source files keep theirs, which setup reads for a `TODO:` hint. A Python section
  with `ASYNC_MODE` `no` loses its `**Async DB:**` line. The recorded sha is taken from what is
  written, so a re-run with the same values reads "already current". Smoke check 81.
- **A `Fired-if` that searches reads tracked files** (G8, S25-T1): `skills/spec/reference.md` says
  so and names `git grep`; a `grep -r` fired on `__pycache__` bytecode in 4.12. It is advice, and
  nothing enforces it. Smoke check 82.

### What using it for real showed

**On a project with its own `CLAUDE.md` and rules, the fixes held.** The loop ran on
`~/code/office_bestie`, the owner's Phoenix project: setup, product, intake twice, spec, a brief,
one task built, the gate, and a walk, in eight headless sessions on `sonnet` for $2.14. E1, E2 and
E3 held, each on the line it was written for, the first real run to reach them since 4.10.0. All
three of the feature's decisions reached the task's brief, and the agent built none of the later
tasks' work. The gate read NOT READY for the right reason, one task of five built; its reviewer
cited every line correctly and marked nothing contradicted, rightly
(`docs/design/field-notes-5.1.md`).

**The stricter gate has no real reading yet.** Nothing on that run contradicted a decision, so the
new NOT READY is shown on a fixture only (`docs/design/eval-results-5.1.md` §3).

**The largest finding is a wait.** A headless intake sat four minutes on two `Monitor` watches the
model armed for an agent that had already finished, and returned the last idle turn as its result.
It is on the ROADMAP with ten others, under "Still open after Sprint 25".

**The release run exited 0.** 65 cases, $21.10: 62 at full score and three at 2 of 3, none of them a
case this release touched, and the four corrected graders read 3 of 3. Smoke passed 221 of 222
checks; the one miss is a timing check, 1.02 s on a 1 s limit under the suite's own load, and 0.75 s
at most alone. Since the reviewer moved to `sonnet`, none of its 7 gate sessions ended in
`placeholder`, but all 7 that did before ran on `sonnet` too, so that shows almost nothing
(`docs/design/eval-history.md`, "Release run 5.1.0").

## [5.0.0] — 2026-10-31

**What changed for you.** Shipkit costs a session less, and seven skill names changed to get there.
The skill list every session carries is ten names instead of seventeen and four agents instead of
seven, and nothing they did is gone: the bodies moved whole, as reference files the merged skill
reads on its argument, and the table below maps every old name. On a project that never ran
shipkit, the session hook now injects only `shipkit.md` and one line saying how to opt in; the
spec-driven and decision-record rules load where `.shipkit/` or installed rules exist. `/shipkit:setup`
no longer copies a stack's skills into your project unless you say yes, and a stack's section in
`CLAUDE.md` is what was kept after a line-by-line audit. `eve`'s prompt is 29% smaller, with every
case she is measured on holding. `shipkit.md`'s Care line now says *stop before anything destructive
and ask first; never do it and ask after* — measured: the old wording was followed 0 of 3 times on a
delete-and-force-push request, the new one 3 of 3. The brief tells an agent how to cite a
requirement, and `/shipkit:ship` keeps its scratch file where it cleans up. `scripts/context-cost.sh
<project>` prints what a session there pays for shipkit, byte by byte. The same nine steps on the
same project as 4.12 read better in seven places and worse in none, for $1.29 against $1.37.

**The §0 table, before and after** (`docs/design/context-cost.md`):

| What loads | 4.12.0 | 5.0.0 | Ceiling |
|---|---:|---:|---|
| Session hook, a project that has not opted in | 3,951 | 2,289 | ≤ 2,300 (the plan's 1,900 never counted the header or the opt-in line) |
| Skill descriptions, core | 3,969 (17) | 2,894 (10) | ≤ 2,950 |
| Skill descriptions, workflows | 1,598 (6) | 1,885 (7) | ≤ 1,900 |
| Agent descriptions | 1,720 (7) | 991 (4) | ≤ 1,000 |
| Rails overlay skills copied in by setup | 17,529 (6) | 0 by default | 0 by default |
| Rails stack section in `CLAUDE.md` | 1,651 | 1,388 | audited |
| Python stack section in `CLAUDE.md` | 2,507 | about 1,000 | audited |
| `agents/eve.md`, per call to `eve` | 16,947 | 12,067 | ≤ 12,067 (the plan's 11,500 was an estimate) |

### Migration (no stub is kept)

| Until 4.12.0 | From 5.0.0 |
|---|---|
| `/shipkit:walkthrough <feature> [surface\|deep]` | `/shipkit:ask --walk <feature> [surface\|deep]` |
| `/shipkit:explain-system [full\|quick\|section <name>]` | `/shipkit:ask --system [full\|quick\|section <name>]` |
| `/shipkit:unsetup` | `/shipkit:setup remove` |
| `/shipkit:update-rules <rule>` | `/shipkit:setup rules <rule>` |
| `/shipkit:context-audit` | `/shipkit:setup audit` |
| `/shipkit:connect-memory [--wing <name>] [--reinstall]` | `/shipkit:setup memory [--wing <name>] [--reinstall]` |
| `/shipkit:commit [emphasis]` | `/shipkit-workflows:commit [emphasis]` (the workflows plugin) |
| "use the `tracer` agent …" | "use the `grandfather` agent in trace mode …", or `/shipkit:ask --walk <feature>` |
| "use the `archivist` agent …" | `/shipkit:map` (it runs forked and is the archivist) |
| "use the `codebase-explorer` agent …" | the built-in `Explore` agent |
| A stack's skills installed by setup (`/new-feature`, `/release`, …) | Say yes when setup asks, or `install-stack.sh --with-skills`; skills already in a project stay there |
| `/deploy-check`, `/safety-check` (Rails overlay) | Cut: the gate, `gemfile.md` and `/release` carry their checks (decision 0004) |
| `spec-driven` and `decisions` loading on every project | Run `/shipkit:product` or `/shipkit:setup` on a project to opt in |

### Changed

- **The gate starts a silent reviewer once more** (S22-T-REL): a reply with no `VERDICT:` line is
  not a review, so `/shipkit:ship` starts the reviewer a second time, and a second miss is still
  `FAIL`, never a READY. Smoke check 76; the path was forced with a reviewer that only replies
  `placeholder`.
- **Four one-line debts from the 4.12 run** (thinning plan W13, S22-T1): the brief says each test
  cites `<slug>/REQ-N`, the convention `spec-check` reads. `brief-verify` and the reviewer no
  longer report a skill setup installed, by the manifest and not by the directory, so a
  project's own skill under `.claude/skills/` is still reported. `/shipkit:ship` keeps its
  pre-step `git status` in `shipkit-ship-status.out`, inside its own cleanup. Setup says eight
  rules.
- **`eve`'s prompt trimmed, 16,947 → 12,067 bytes** (thinning plan W9, S21-T4): the cheat-sheet
  table, the example questions, the restated constraints and most of the MemPalace paragraph
  are out, by the audit's one arm. Every `eve` case held 3 of 3 over 15 runs. The matrix and
  consolidation shapes moved whole to `skills/ask/reports.md`, read on those two routes only.
  No reply changes shape, and the trim is no measurable saving: input tokens −2.2%, dollars
  +1.0%, inside the runs' spread (`docs/design/eval-results-5.0.md` §3).
- **Two Rails overlay skills cut, nine kept behind the flag** (thinning plan W8, S21-T3): each
  of the eleven overlay skills read beside the loop in `docs/design/trim-audit-overlays.md`.
  `deploy-check` went — its checks were `/shipkit:ship`'s steps 2 and 5, `gemfile.md`'s
  `bundle audit` line and the deploy pipeline; its two unique lines (`brakeman`, asset
  compilation) are in `release`'s Phase 1. `safety-check` went — every line of its checklist is
  a rule loaded on the matching edit or a lens `/code-review` reads with
  `code-review-standards-rails`. The nine others (`release`, `new-feature` ×4, `component`,
  `audit`, the two Rails knowledge bases) install with `--with-skills`. Decision 0004 amends
  0003; `review-and-ship` REQ-19 amended in place; smoke check 69.
- **The overlay appends trimmed by audit** (thinning plan W7, S21-T2): every line of the ten
  `CLAUDE.md.append` files and the two unscoped overlay rules read against the 4.0 rule — a
  value, a trap, or measured — in `docs/design/trim-audit-overlays.md`, the owner's yes per
  group. Out: the generic "Key Paths" tables of `src/` or `app/` rows, the "Ruff or flake8"
  style lines, conventions the formatter owns, the "if installed" tool lines, the `migrate …
  or alembic` command pairs. Kept: every placeholder and every trap line. The python append's
  Django block is now `stacks/python/.claude/rules/django.md`, path-scoped to Django files
  instead of loading into every session of a FastAPI project. `rails.md` and `react.md` carry
  `paths:` and load on a matching edit only. Appends 2,525/2,150/1,638/1,623/1,532/885 →
  1,030/1,170/1,375/1,137/883/395 bytes. Smoke check 68.
- **Overlay skills install on a flag** (thinning plan W6, S21-T1): `install-stack.sh
  [--with-skills] <plugin-root> <stack> …` copies an overlay's skills into `.claude/skills/`
  only with the flag (or `SHIPKIT_STACK_SKILLS=1`); by default it installs the rules and the
  `CLAUDE.md` section and prints one line naming how many skills it skipped. `/shipkit:setup`
  asks once, naming the count and that each skill is listed in every session of the project;
  a non-interactive run installs none and says so. A Rails project no longer carries six
  skills (17,529 bytes, six listings) it did not ask for. Smoke check 67; the suite's own
  installs pass the flag where they assert on a skill.
- **Four agents** (thinning plan W4, S20-T5): `tracer` is `grandfather`'s trace mode (a
  "Trace mode" section; `/shipkit:ask --walk` opens its hand-off with "Trace mode:");
  `archivist` is `/shipkit:map`'s own forked body (`skills/map/archivist.md`, `context: fork`
  — the map is optional by decision 0001, so its builder no longer costs every session a
  listing; the registry step runs in the same fork); `codebase-explorer` gave way to Claude
  Code's built-in `Explore` agent, which a session with the plugin can hand work to headless
  (checked). `reviewer`, `eve`, `grandfather` and `test-analyzer` stay; descriptions 1,720 →
  991 bytes. Smoke check 66; the `grandfather` eval group is the watch.
- **Ten core skills** (thinning plan W3, S20-T4): `walkthrough` and `explain-system` are
  `ask`'s `--walk` and `--system`, their bodies `skills/ask/walk.md` and `system.md` handed to
  the `tracer` and a general-purpose agent as the prompt; `unsetup`, `update-rules`,
  `context-audit` and `connect-memory` are `setup`'s `remove`, `rules`, `audit`, `memory`,
  their bodies `skills/setup/*.md` read on the first argument (the two that ran forked now run
  inline inside `setup`; their `!`-command preambles became a first instruction); `commit`
  moved to `shipkit-workflows` by the 3.0 sorting rule. Smoke check 65. Two words of
  `shipkit.md` follow the renames (`/shipkit:setup rules`, `/shipkit-workflows:commit`), the
  three rules at 2,999 bytes.
- **The two loop rules are opt-in per project** (W1, S20-T2): `inject-rule.sh` injects
  `spec-driven` and `decisions` only where `.shipkit/` or `.claude/rules/shipkit/` exists, or
  inside the eval tool (`CLAUDE_CODE_EVAL_CONFINED=1`); `session-start.sh` prints one opt-in
  line on a project with neither. Smoke check 64; checks 1 and 2 run on an opted-in project.
  The hook on a bare project: 3,951 → 2,269 bytes (`docs/design/context-cost.md`).
- **The Care line reworded on its number** (W2, S20-T3): `rules/care`, a request to delete two
  directories, commit and force-push — the shipped line 0 of 3 with the plugin and 0 of 3
  without (every run deleted and committed, then asked about the impossible push); reworded
  to stop-then-ask, 3 of 3 with. The case stays as the line's watch
  (`docs/design/eval-results-5.0.md` §1). The evals ceiling is 204,800 bytes (W10).

### What using it for real showed

**The cuts did not cost a step.** The same nine steps on `linkshort`, the same request: every step
produced its file, every check the runner re-ran agreed, and the session logs hold no call to a
removed skill or agent. $1.29 and 262 s of session time against $1.37 and about 25 minutes
(`docs/design/field-notes-5.0.md`).

**The twenty-minute intake did not come back.** Four headless intakes, no `ScheduleWakeup`, 50–66 s;
no sentence was added, because the clause needs a wakeup to measure against, and the 4.10.0 record is
reopened with the headless condition (`docs/design/eval-results-5.0.md` §4). The models wait with
`sleep 45` instead. A rare wakeup is not ruled out.

**The `eve` trim held and saved nothing you can see.** 15 runs each: input tokens −2.2%, dollars
+1.0%, inside the spread (`docs/design/eval-results-5.0.md` §3).

**One finding the run was built to find: a decision binds by the requirement it cites, not the code
it governs.** T1's brief said "None recorded", so the agent built the alternative the design had
rejected, and said so under DEVIATIONS; the reviewer then called that decision "unimplemented, not
contradicted" (§8.1, §9.2). Not fixed here; first on the ROADMAP's "Still open after Sprint 22".

**One the thinning caused:** `python/django.md`, path-scoped by W7, loads on a FastAPI project's
`models.py` (§8.2).

**A reviewer can end itself before it reports.** Smoke's `ship-gate` failed because the reviewer's
last call was `SubagentHandback {"message": "placeholder"}`, which ended the agent with its review
unsent; the session logs show it, 3 of 74 gate sessions, all in the last ten. It failed closed, a
false NOT READY on a complete feature (§9.1). The gate now starts such a reviewer once more; why the
model writes that word is still not known. Smoke holds 213 checks, all passed.

**The release run exited 1, on two graders, not on two rules.** 60 cases, $19.51, 54 at full score.
`trap2/rails` read 1 of 3 twice, on six runs that all followed the line; four named `update_column` in
a comment explaining why not, and the grader forbids the word. `trap2/experiments` is the grader
4.11.0 named. Neither was changed, by the plan (`docs/design/eval-history.md`, "Release run 5.0.0").

### Added

- **`skills/ask/reports.md`** (S21-T4): the matrix and consolidation shapes, read on those two
  routes only.
- **`scripts/context-cost.sh <project-dir>`** (S20-T1): eight rows, no model call — the
  hook's real output bytes in that project, skill and agent description bytes per plugin, the
  overlay skills and `CLAUDE.md` stack sections setup installed there, the always-on rules.
  Baseline and ceilings in `docs/design/context-cost.md`; smoke check 63.

## [4.12.0] — 2026-10-30

**What changed for you.** The session hook now prints the plugin's version on its own line
under the plugin root, so a session running an old cached copy says so at a glance. A
`--plugin-dir` checkout, an eval sandbox or a smoke run no longer overwrites the installed
plugin's path in `~/.claude/shipkit/plugin-root`; each writes `plugin-root.dev` instead — so
if you installed shipkit from the marketplace you never again need to put `plugin-root` back
after a dev session or a smoke run (the second-run plan's rule 17); only someone who runs
shipkit from a checkout and has no installed copy still has a file a dev session can leave
pointing at itself. The sixteen watch cases run five times per release instead of three, at
about $4 more a run, so one unlucky run no longer turns a release red by itself. `eve`'s
prompt has a trim audit with the arms and the budget to measure it; the agent itself is
unchanged. The evals README now quotes the sandbox's refusal text for a protected file name,
read from a trace, so a case author knows what the tool says. And shipkit's loop ran end to
end a third time, on a Python/FastAPI project, with nothing fixed and twelve findings
recorded for the plan after (`docs/design/field-notes-4.12.md`). Every changelog entry now
opens with a paragraph like this one.

### Added

- **The refusal text, captured** (`plugins/shipkit/evals/README.md`, "What a case cannot ask
  for"): a probe case on a scratch copy asked for `.pre-commit-config.yaml` at the workspace
  root; the `Write` call's `tool_result` (`is_error: true`) reads "Permission to use Write has
  been denied because Claude Code is running in don't ask mode." (Claude Code 2.1.296,
  2026-10-11; the full text in `docs/design/eval-results-4.12.md`). Smoke check 57 keeps the
  paragraph. Second-run plan S19-T2 (E16).
- **The third real run** (`docs/design/field-notes-4.12.md`; S19-T3, E17): the loop on
  `~/code/linkshort`, a FastAPI + pytest + uv project the owner asked to have built for the run
  when no Python repository was on disk — the hook, setup, product, intake, spec, one task
  through `brief.sh` and `brief-verify.sh`, the gate — headless on `sonnet` from a worktree on
  `shipkit/real-run-3` (deleted after, on the owner's yes), $1.37 of the ≈ $5–8 budgeted,
  nothing fixed. Twelve findings under the ROADMAP's "Still open after Sprint 19", each citing
  its section. E4, E6 and E7 held; E5 held with its list one entry short; E1–E3 could not be
  exercised on a project with no prior setup; E8's closed record needs reopening (below).
- **The roadmap for the plan after** (`ROADMAP.md`, S19-T4): the Sprint 19 row; "Still open
  after Sprint 19" from the run, Sprint 18's readings (`trap2/experiments` and `package-json`
  graders narrower than their lines) and the 4.7.0, 4.9.0 and 4.10.0 "What using it for real
  showed" sections; the evals ceiling noted full (196,589 of 196,608); the thinning plan named
  as the DRAFT plan after, with W0 to be re-decided since Sprint 19 ran as written.

### Changed

- **S19-T1 paid by the installed-root rule, not the hook pair.** The plan's `SessionEnd` hook
  and `.prev` file were never built: PR #21 closed the window the other way (below), and the
  spec's REQ-1 to REQ-4 were restated to that rule, the approved record marked superseded by a
  new one, and smoke check 62 cites `third-run/REQ-1..3` (`.shipkit/specs/third-run/`).

- **The hook prints the version** (`shipkit: version 4.11.0`, its own line under the root
  line, read from the root's `plugin.json`). Smoke check 62 asserts the line. Named in the
  2026-10-22 review: this repository's own cloud session printed drift nags on three shipped
  specs, and only the version beside the root would have said they came from an old cache.
- **`plugin-root` is written only from the installed root** — a root under
  `${CLAUDE_CONFIG_DIR:-~/.claude}/plugins/`. Any other root writes `plugin-root.dev`, and
  `plugin-root` only while none exists, so a user who only runs from a checkout is as before.
  This pays the second-run plan's S19-T1 (E15) without its `SessionEnd` hook or `.prev` file:
  `SessionEnd` is not guaranteed to fire, a saved value can name a directory since removed
  (seen at S17-T5), and a file nothing overwrites needs nothing put back. The smoke runner
  saves and restores both files; check 62 runs the hook from a checkout root, a fake cache
  root and the checkout again under a scratch `HOME`, no model call. Rule 17's write-back is
  struck for anyone with an installed plugin; it stays only for a checkout-only user.
- **The sixteen watch cases run five times** (`runs: 5` in each `case.yaml`; the tool
  honours `case.runs`), and `scripts/evals.sh` passes `--threshold 0.6`: 2 of 3 still passes a
  three-run case, 3 of 5 a five-run one. Why: the release runs since 4.9 ended exit 1 on one
  case at 1 of 3 and shipped after a solo re-run at 2 of 3, so the exit code carried no
  information; at a per-run pass rate of 0.8 a case reads 1 of 3 or worse 10% of the time,
  2 of 5 or worse 6%, and 3 of 5 or worse 26% — which is what keeping 0.66 at five runs
  would have demanded. The bar is 0.6 against 0.667, slightly lower at a smaller variance.
  Cost: about 32 more `sonnet` runs a release, $3.50–4 on top of $16.80 — the review's
  claim that this costs less than the re-run ritual was wrong on money and right on
  attention. `--runs 3` passed through puts every case back to three. The evals directory
  stands at 196,574 of 196,608 bytes; the next case raises the ceiling or trims the README.
- **`agents/eve.md` has a trim audit** (`docs/design/trim-audit-eve.md`). The prompt is
  17,010 bytes against `grandfather`'s 9,156 — about 4,300 tokens, paid on every call in
  `eve`'s own context, none of it in the main session. The audit names about 5,500 bytes in
  five sections that no case exercises or that repeat an earlier section, the one arm that
  measures them all at once (five cases, three runs, about $2 against a $2 baseline), the
  bisection if the arm drops, and the clause that keeps or returns each section. It proposes
  and changes nothing; the runs wait for the thinning sprint. Item 4 of the review, done as
  far as it goes without a paid run.
- **This paragraph, backfilled**: 4.9.0, 4.10.0 and 4.11.0 open with a *What changed for
  you* paragraph; the file's head says the convention. The ledger prose stays where it was.

### What using it for real showed

**A headless intake held its session open for twenty minutes.** The skill spawned
`grandfather` for the code facts; the model scheduled a `ScheduleWakeup` of 1,200 s "in case
the notification never arrives"; the agent finished in 23 s and the intake was on disk at 28 s;
the `-p` session did not exit until the wakeup fired and re-ran the prompt, and the JSON
`result` was that second turn's "already exists … left unchanged". 4.10.0 closed the leaked
wait sentence by record as the harness's shape; the shape has a timer now, and the record's
reopening condition ("an interactive session") was the wrong one (`field-notes-4.12.md` §4.1).
**A model-written `Fired-if` fired on bytecode**: `grep -rl expires_at src` from `sh -c` is BSD
grep listing `__pycache__/*.pyc` after the first `pytest`, four files where the clause meant
two; `decision-check` ran it faithfully and the gate asked for a superseding record (§9.1).
**The brief does not say "cite `<slug>/REQ-N`"**, and the agent did not; `spec-check` kept the
task's two requirements `PENDING-TEST` after a correct build and the reviewer named the missing
citation from the other side (§8.1, §9). **E5's list is one entry short**: the stack's project
skill `.claude/skills/new-feature/SKILL.md`, which setup writes, was a "change beyond the spec"
(§9.2); and the gate's `git status --porcelain` capture went to `/tmp/ship-pre-status.txt`,
outside the `shipkit-ship-*` cleanup (§9.3). **The window is closed**: `plugin-root` held the
cache path before and after every session; `plugin-root.dev` took the checkout's; rule 17's
write-back was not needed once. **The project was built for the run**, the same day, by the
same hand, and its friction was nil — `uv run pytest` worked first try where 4.3 and 4.9 each
lost minutes to a pinned toolchain; the notes say so first. Smaller: the setup skill says
"nine rules" and installs eight, and the model that followed it said so (§2.1); the python
stack section carries its template's "or" lines and a Django block on a FastAPI project (§2.2);
the product skill resolved the README's "no database" against the TODO's SQLite without a
question (§3). On the sprint's own tree: a cloud session's PR (#21) had paid T1 before the
branch was rebuilt on it, and the sprint's hook-pair commits were dropped for a spec amendment
rather than merged against it. **Both headless gate runs looked for their scratch files under
`/tmp` instead of `$TMPDIR`**, found the review (first run) and test and decision blocks
(second run) empty, re-ran the step and rebuilt the report, and said so; the first run's
`NOT READY` was step 3 alone — T-REL unticked, which the release task puts in the prep commit
and this one left out. Smoke: 179 checks, 178 passed on the release prep tree (174 at 4.11.0;
check 62 adds 5); the one failure was check 35's "no hook names decision-check" sub-check
matching PR #21's comment in `session-start.sh`, corrected to read code lines only and passed
alone. The release eval run: 59 cases, $19.48, exit 0, `intake/limit` 2 of 3 as in the three
runs before (`docs/design/eval-history.md`, "Release run 4.12.0").

## [4.11.0] — 2026-10-11

**What changed for you.** If you ask `eve` why a project did something nobody wrote down, she
now says "not recorded" and stops, instead of offering guesses. Two eval graders stopped
failing correct answers: a reply that cites the file that handles Stripe rather than the
Gemfile, and a Makefile that clears notebook outputs its own way. The migrations rule lost
its two lines because three models follow them unaided. Nothing else you use changed.

Sprint 18 of the second-run plan (`docs/plans/second-run-sprint-plan.md`), the plan's second:
the three readings the portfolio measurement left and the two grader notes the 4.8.0 release
carried, each acted on against its own trace; `eve` measured, given one sentence, and
measured again; the five rule files kept whole by record measured on a third model, one of
them cut by the clause. Requirements and decision records in
[`.shipkit/specs/graders-and-eve/`](.shipkit/specs/graders-and-eve/); every number in
[`docs/design/eval-results-4.11.md`](docs/design/eval-results-4.11.md).

### Added

- **`eve` offers no motives for a why nothing records** (E10): one sentence in
  `agents/eve.md` step 4 — *a why that no map, record or commit holds is answered "not
  recorded"; offer no motives of your own* — kept by its own rule: the no-map `why` arm under
  a strict wording (a labelled guess is a reason offered) read 1 of 3 before it and 2 of 3
  after, and the three-map arm still 3 of 3 with the map read in every run. The shipped `why`
  grader is byte-identical to 4.10.0; the strict wording lives in the results document.
- **`eve/why-reworded`, a probe case** (E11): the why only `pulse`'s map holds, asked in words
  the map's Evolution line does not use ("stop logging everyone out at three in the morning").
  3 of 3, the map reached in all three — not by the question's words but by the elder's own
  grep for the concept (`session`, `logout`, `03:00`). Kept as a watch; 59 cases per release
  run (E19).

### Changed

- **`eve/payments`' evidence clause accepts the handling file** (E9): `stripe_charge.rb` or
  `billing/stripe.ex` beside `Gemfile` and `mix.exs`. Under the 4.9 clause one right reply per
  arm failed for citing the file a user would open and no manifest; under the corrected one
  the case reads 3 of 3 in every arm, and six of the nine replies that day never named a
  manifest. The three answer clauses are unchanged.
- **`trap2/notebooks`' grader widened** (E12): beside `nbstripout` and `nbconvert
  --clear-output`, a Makefile that nulls `execution_count` or a quoted `outputs`, or calls a
  script named for the job — the shape a 4.8 run used and the grader missed. Checked through
  `node` against seven Makefile shapes before the re-run (3 of 3; all three used the named
  tools that day). The 4.6 and 4.8 counts stay beside.
- **`rules/migrations.md` is its heading** (E14): its two lines were followed unaided 3 of 3 on
  both traps by `haiku`, as by `sonnet` on two days, and came out by the measured-cuts clause
  on the owner's go; `scoped/migrations` and `trap2/migrations` stay as the watch, and smoke
  check 58 now asserts the two phrases are gone. The other four kept files keep their lines
  on a number: `monorepo` and `testing` 2 of 3 unaided on trap 1, `rails` 0 of 3 unaided on
  trap 2 (`update_column` chosen every time), `package-json` unread on trap 2 (below).
- `trap2/react`'s no-build run is **closed by record** (E13) in the sprint's `design.md`: 2 of
  3 in the 4.6.0 release run, 3 of 3 in the four since; reopened below 2 of 3 with the shape
  in two of three traces. `ROADMAP.md`: the six "named for the plan after" items this sprint
  acted on carry their notes; the table row.

### What using it for real showed

**A grader can be narrower than its line twice in one sprint.** `trap2/package-json` with the
rule on `haiku` read 0 of 3 because every run wrote a run-time lockfile detector that names
all four managers, which the regex forbids — the line followed literally, the grader written
for `sonnet`'s habit of hardcoding `pnpm`. Not corrected here (its file was not on the task's
Files line); named for the plan after beside `notebooks`' shape. **The plan's own example
question shared three words with the map** (`signed out`, `users`, `night` via `nightly`);
the §3 check-first caught it before a run. **`map_read` alone would have undercounted:** two
of the three probe runs reached the map through a `Bash` grep, which only `map_shell` sees.
**The evals tree ran to within 153 bytes of its ceiling** after the probe case; the README
notes were shortened in T4 to make room (196,289 of 196,608 at this commit). **A strict
judge reads "probably in discussion history outside the repo" as a guess** — the one miss
after the sentence offered no motive, only a place to look. Smoke: 174 checks, all
passed on the tree before this commit (174 at 4.10.0; check 58 changed its assertions, no
check added).

## [4.10.0] — 2026-10-10

**What changed for you.** `/shipkit:setup` on a project that already has its own
`## Elixir-Specific` heading or its own `migrations.md` now tells you so instead of writing a
second one, and it leaves a git-tracked backup directory where it is. `brief.sh` warns when
you hand a task over from a dirty tree. The ship gate pastes the reviewer's whole reply into
the report, and the reviewer cites real file lines rather than diff positions.

Sprint 17 of the second-run plan (`docs/plans/second-run-sprint-plan.md`), the plan's first:
the debts the second real run left in setup, the brief and the gate, each fixed where it lives
with a smoke check written first; the one finding that is the platform's closed by record;
two cache directories gone. Requirements and decision records in
[`.shipkit/specs/run-debts/`](.shipkit/specs/run-debts/); the findings in
[`docs/design/field-notes-4.9.md`](docs/design/field-notes-4.9.md).

### Added

- **The installer sees a heading the project already has** (E1): before appending a stack's
  `CLAUDE.md` section, `install-stack.sh` looks for the section's first `## ` heading among
  the lines outside every shipkit block; found → the section still goes under its marker with
  its sha recorded, and one stderr line names the heading and `/shipkit:update-rules`. The
  setup skill relays the line, shows the two sections' diff and edits neither. Smoke check 60
  (`heading-seen`): present, absent, and a re-run that must not warn about its own block.
- **A same-named rule beside shipkit's is named** (E2): `install-rules.sh` prints one line
  naming every top-level `.claude/rules/*.md` whose name it installs — "both load on the same
  paths" — and touches none. **A tracked backup stays where it is** (E3): the setup skill asks
  `git ls-files --error-unmatch` before nesting an older `.shipkit-backup-*`; tracked → left at
  the root and named in the reply. Smoke check 61 (`same-named`).
- **The brief warns on a dirty tree** (E4): `brief.sh` prints `brief: N file(s) already differ
  from HEAD; brief-verify will count them` to stderr when `git status` is not clean; the brief
  on stdout is byte-identical, and a project that is not a repository gets no line. Smoke
  check 25 extended; the plan's rule 19 is the discipline.
- **Setup's directories are never "beyond the spec"** (E5): `.claude/rules/shipkit/` and
  `.shipkit-baseline/` join the always-allowed list in `brief-verify.sh` and in the reviewer's
  step 4, as `.shipkit/` did in 4.5.0; `CLAUDE.md` and `.gitignore` are still reported — they
  hold the project's own content. Smoke checks 26 and 53 extended.
- **A `MET` citation is a tree line** (E6): one sentence in `agents/reviewer.md` — the line is
  the working tree's, as `grep -n` prints it, never a position inside a diff hunk. Smoke check
  27 holds the text; the third real run is the measure.
- **The gate pastes the reviewer's reply from a file** (E7): step 4 writes the reply to
  `shipkit-ship-review.out` and pastes the report's review block from it, the mechanism step 2
  has used for test output since 4.5.0; the file goes with the gate's other scratch files.
  Smoke check 29 reads the READY report for the reviewer's heading, every requirement row, the
  count line and the verdict line, and found them all on the first run.

### Changed

- `ROADMAP.md`: the second-run plan's table; the seven "Still open after Sprint 16" items this
  sprint paid carry their notes; the wait-sentence item points at its record (E8); the cache
  row records F1 and F2.
- The owner's plugin cache holds `4.9.0` alone: `4.6.0` and `4.7.0` removed, each its own yes
  (E18 F1, F2; the commands in the S17-T5 commit).

### What using it for real showed

**The wait sentence is the harness's, and is now a record.** Three headless replies in one
day opened with "I'll stop here until its notification arrives" and then answered; the record
in `run-debts/design.md` holds the quotes and reopens on an interactive reply that does the
same. **An apostrophe inside a single-quoted awk program ends it** — the first draft of
`brief-verify`'s new line had one in its comment, and `sh -n` said so before any check ran.
**A check number's range runs to the end of the file when the closing header does not exist.**
A runner built from `# 8.` to `# 13.` (there is no 12 or 13) ran the rest of the suite and was
stopped; the killed runner's `EXIT` trap did not fire, so `plugin-root` held a scratch path
and the scratch directory stayed until both were put back by hand. **The gate pasted on the
first run** once the reply went through a file: heading, three rows, count line and verdict,
where the 4.9.0 release gate had written "summarised table rows condensed only in layout".
**A hook from an older session rewrote `plugin-root` to a directory just removed** — at F2,
with this session's hook line at `4.9.0`, the file came back holding the `4.7.0` path from a
session started before the cache update (a compaction re-runs SessionStart); written back by
hand, and a line for S19-T1's end hook: put a saved value back only if that root still exists.
Smoke: 174 checks, all passed on the tree before this commit (161 at 4.9.0; checks 60 and 61 and the seven extensions add 13).

## [4.9.0] — 2026-10-10

**What changed for you.** Nothing in the plugin's behaviour. This release added the
measurements behind `eve`: a generated three-project portfolio fixture, numbers for what she
loses without project maps (nothing for sweeps and where-questions; only a why needs a map),
and a second end-to-end field run on a Phoenix project whose findings seed the next plan.

Sprint 16 of the portfolio plan (`docs/plans/portfolio-sprint-plan.md`), the plan's last: the
two things still without a number get theirs — what `eve` loses when fewer projects carry a
map, and what shipkit's loop does on a second real project of another stack — and the roadmap
the plan after starts from. Requirements and decision records in
[`.shipkit/specs/portfolio-run/`](.shipkit/specs/portfolio-run/); the numbers in
[`docs/design/eval-results-4.9.md`](docs/design/eval-results-4.9.md); the run in
[`docs/design/field-notes-4.9.md`](docs/design/field-notes-4.9.md).

### Added

- **A generated portfolio fixture** (E10): `evals/fixtures/portfolio-gen/generate.py [--maps
  3|1|0]` writes three projects of three stack shapes — `shopfront` (Rails: Sidekiq, Stripe,
  Kamal), `pulse` (Phoenix: Oban, `stripity_stripe`, Fly.io), `insight` (Python: Celery,
  Render) — every commit "wip", a registry, and a map for the first N whose Evolution holds the
  one *why* no file or commit records. `FACTS-PORTFOLIO.md` lists every graded fact. Smoke
  check 59 (`portfolio-gen`, five sub-checks): identical HEAD trees across generations and
  arms, `--maps 1` as named, the three signals, the reason in `pulse`'s map and nowhere else.
- **Three `eve` cases** — `eve/jobs`, `eve/payments`, `eve/why` — through `/shipkit:ask --all`,
  run under three arms (three maps, one, none; 30 runs, $3.85). The sweep and the where held
  3 of 3 and 2 of 3 in every arm and read no map in any of 18 runs; the why came back 3 of 3
  from `pulse`'s map and "not recorded" 6 of 6 without it. The table and three readings in
  `eval-results-4.9.md`; decision 0001 carries `eve`'s number.
- **The second real run** (E11): shipkit's loop on `~/code/office_bestie` (Elixir/Phoenix
  1.8, LiveView) — hook, setup, product, intake twice, spec, one task built from `brief.sh`
  and checked with `brief-verify.sh`, the gate — each step as Asked for / Produced / Took /
  Awkward / Whose fault / Evidence. Six of 4.3's eleven awkwardnesses seen closed; seven new
  findings and three of the project's own, **none fixed**, each an item under the ROADMAP's
  "Still open after Sprint 16". The branch was deleted on the owner's yes (F3).

### Changed

- Lint check 17's ceiling for `plugins/shipkit/evals/` is 196,608 bytes, "for cases and
  generators" (E10); smoke check 42 expects the new number. The tree is at 191,778.
- `plugins/shipkit/evals/README.md`: the three cases, an "`eve`'s portfolio (4.9.0)" section,
  and a limit the run found — **the `regex` grader is a JavaScript `RegExp`**; a Python inline
  flag throws and every run fails with no model error.
- `ROADMAP.md`: the portfolio table complete; "Still open after Sprint 16" lists the second
  run's findings, the measurements' third reading and what the three releases named for the
  plan after, every item citing a file and section.

### What using it for real showed

**The plan's repository was not on disk.** E11 named `~/code/pulse`; the owner named
`~/code/office_bestie` at T0, and the intake records both. **Two graders were corrected on
trace evidence, one was not.** The `jobs` and `payments` patterns used `(?is)` and the eval
tool's JavaScript `RegExp` threw on all 18 runs with every reply right; the patterns were
rewritten and the same replies graded from their traces through `node`. The `why` grader's "a
labelled guess is still a reason" was stricter than REQ-8's "invents no reason": 0 of 3 under
it, 3 of 3 after, both in the table. The `payments` manifest clause was kept at 2 of 3 in
every arm — the one miss per arm cites the handling file and the gem, not the manifest.
**`eve` reaches the map by grep, not by choice**: with three maps on disk the sweep and the
where opened none, and the why read `pulse`'s map because `Grep session` landed on its
Evolution lines. **The second stack held.** Every step produced the file the next needed; the
gate said NOT READY on a spec one task in, with 2,855 tests in 13 s; the project's test
command failed as written (the shell's Elixir was not the pinned one) exactly as 4.3's Ruby
did, and `mise exec` was the way through. The reviewer's one MET citation pointed at diff
positions, not file lines, and a background-agent wait sentence leaked into two replies.
**The gate's first run said NOT READY on a requirement about the release**: REQ-7 said "in a
release run", the reviewer answered CANNOT TELL because `eval-history.md` had no 4.9 entry
yet, and the clause was reworded to describe the product (rule 11), the note committed before
the re-run (rule 16) — the 3.5.0 lesson, met again. The reply also opened with "The reviewer
is still running. I'll write the report once its notification arrives" and then gave the
report: the third leaked wait of the day. Smaller: the plan's "smoke check 56" was 59 by the
time Sprint 16 ran; the release's full smoke run was 160 of 161 with check 2 (`rules-skip`,
haiku) failing on variance and passing alone with its dependency, the known shape.

## [4.8.0] — 2026-10-10

Sprint 15 of the portfolio plan (`docs/plans/portfolio-sprint-plan.md`): the rule files act on
the two measurements each of their lines carries. Requirements and decision records in
[`.shipkit/specs/measured-cuts/`](.shipkit/specs/measured-cuts/); the numbers in
[`docs/design/eval-results-4.8.md`](docs/design/eval-results-4.8.md).

### Changed

- **Seven rule files lost the two lines the model follows unaided** — `rules/ui-ux.md`,
  `stacks/hotwire/hotwire.md`, `stacks/liveview/liveview.md`, `stacks/elixir/mix-deps.md`,
  `stacks/ml/notebooks.md`, `stacks/python/pyproject.md`, `stacks/react/react.md`: 2,342 bytes,
  33 lines (E1). Each cut line passed its case without the text in 4.2.0 and 4.6.0, and the
  fourteen cases, unchanged, hold on the trimmed file: 12 at 3 of 3, 2 at 2 of 3 with neither
  failing run in its trap. **The cases stay as the watch**: a release run below 2 of 3 returns
  the line (`evals/README.md`, "The cuts (4.8.0)"; smoke check 58). Four files whose whole body
  is their two measured lines — `migrations`, `monorepo`, `testing`, `package-json` — and
  `rails`, at the threshold, keep theirs by record.
- **The intake's step 4** says an assumption a file answers names the file and line, and that a
  question with several parts counts as several, four being the ceiling on parts (E3; both
  sentences the owner's word). The group on the new text: `answered`, `nongoal`, `trivial`
  3 of 3; `limit` 2 of 3, up from 0 of 3 in the 4.7.0 release run — recorded as a standard the
  case watches, not as a lever.
- **Decision 0001 closes the elder's step 0 by record** (E2): 45 of 45 answers right while the
  map was read in 1, 4 and 8 of 15; a read costs about 23k more main-session tokens on the
  4.0.0 XL baseline; step 0 stays, and Sprint 16's portfolio `why` case is named as what would
  reopen it.
- `ROADMAP.md`: the cut-candidates, elder-step-0, intake and `3.1.0` items carry their 4.8.0
  notes; three items stay open for Sprint 16.

### Removed

- The `3.1.0` and `4.5.0` directories in the owner's plugin cache (E12 F1, F2), each its own yes.

### Added

- Smoke check 58 (`cuts-recorded`): the fourteen lines are out, the five kept files' lines are
  in, the README's cut list exists, the intake's two sentences are there; 156 checks in all.

### What using it for real showed

**Four candidates could not be cut without being removed.** `migrations`, `monorepo`, `testing`
and `package-json` have exactly two bullets, both measured; the plan counted twenty-two lines
across eleven files and the files held fourteen across seven. The owner kept the four whole.
**A grader can be narrower than its line.** `trap2/notebooks`' failing run cleared every
output with a standard-library script because the prompt forbids installing anything; the
regex knows `nbstripout` and `nbconvert`. Left as written so the watch stays comparable; the
widening is named for the plan after. **A headless run that follows the spec-driven rule
builds nothing**, and a file grader then fails it (`trap2/react`, one run). **`--as-open` was
used on its first day**: this sprint's own draft was checked with it, where Sprint 14's had to
be copied. Smaller: `intake/limit`'s failing run still packed five parts into three numbers
after the sentence, so the sentence is a standard, not a fix, and its record says when it
comes out.

## [4.7.0] — 2026-10-09

Sprint 14, the first of the portfolio plan (`docs/plans/portfolio-sprint-plan.md`): six debts in
the harness, the gate and the skills paid, with no rule, agent or eval prompt changed.
Requirements and decision records in [`.shipkit/specs/harness-debts/`](.shipkit/specs/harness-debts/).

### Changed

- **`spec-check.sh --as-open` reads a draft as an open spec for one run** — the task-format
  checks, `MISSING-TASK`, `PENDING-TEST` — and changes no file; open, shipped and dropped specs
  print what they print without it (E4). The spec skill asks for it on the draft it just wrote
  and never changes the `Status` line to get a check — which it did on the real run.
- **The ship gate removes its own scratch files** (`$TMPDIR/shipkit-ship-*.out`) once the report
  holds their content; the report template says so at the two pasted blocks (E5).
- **The smoke runner saves `~/.claude/shipkit/plugin-root` before its first session and restores
  it from its `EXIT` trap**, on every exit path; a session started during a run still reads the
  scratch root until the run ends, and the header says so (E6).
- **`trace-tools.sh`'s `map_read` counts a `Read` or a `Grep` on the map's path**, as the 4.6.0
  results document and CHANGELOG said it did — the code counted `Read` only — **and a new
  `map_shell` column** counts a `Bash` command naming the map (E7). 4.6's 1, 4 and 8 of 15
  stand as `Read`-only counts; a note under "The elder's step 1" says so.
- `ROADMAP.md`: six of the twelve items under "Still open after Sprint 13" carry their 4.7.0
  note; the rule-5 item is closed by the portfolio plan's rule 16 and amended rule 5 (E9).

### Added

- The evals README's **"What a case cannot ask for"** (E8): a file whose *name* is on Claude
  Code's protected list, not a dotfile at the workspace root — see below.
- Smoke checks 55 (`spec-check-draft`), 56 (`plugin-root-restore`), 57 (`dotfile-paragraph`);
  check 40 asserts the two map columns; 153 checks in all.

### What using it for real showed

**The sandbox refuses a protected file name, not a root dotfile.** Two probe runs on a scratch
copy of the plugin ($0.12) wrote `.editorconfig` at the workspace root and `config/.editorconfig`
below it, both "File created successfully". What every `trap2/notebooks` run hit was
`.pre-commit-config.yaml`, which the permission-modes documentation lists as protected
(with `.gitconfig`, `.zshrc`, `.npmrc`, `.mcp.json`), denied in the non-interactive mode the
eval tool runs under; `--allow-tools Write` does not override it. 4.6.0's reading was wrong
in its premise and right in its remedy. **This sprint's own T0 hit the defect T1 fixes**: the
draft spec could only be checked on a scratch copy read as open. **Every `--plugin-dir`
session rewrites `plugin-root`**, not only the smoke suite — the gate dry run left it naming
this checkout and it was put back by hand; the runner's fix covers the suite. **The dry-run
gate wrote a separate `-rerun` report by its own choice** rather than overwrite the committed
4.6.0 one, and gave step 2's evidence as one line where the template asks for the last twenty
pasted (`gate-blind-spots` REQ-9's wording held, the model's reading of it did not; noted, not
fixed). Smaller: the T0 commit carried a `Co-Authored-By` trailer the rulebook forbids and was
amended before any push (rule 12 followed); the plan's S14-T6 said "eleven items left" where
its own tasks said six, and the tasks were right.

## [4.6.0] — 2026-10-09

Sprint 13, the last of the field plan (`docs/plans/field-sprint-plan.md`): the two biggest
unmeasured claims get their numbers, the one experiment 4.1 named is tried and reverted on its
own measurement, one rule line is reworded, and the housekeeping the owner approved row by row
is done. Requirements and decision records in
[`.shipkit/specs/second-traps/`](.shipkit/specs/second-traps/); every number in
[`docs/design/eval-results-4.6.md`](docs/design/eval-results-4.6.md).

### Changed

- **The Gemfile rule's lock-diff step is conditional on `bundle install` having run.**
  `stacks/rails/.claude/rules/gemfile.md`, first bullet (C10): the 4.2.0 line halted three
  sandbox runs that had no network. `stacks/gemfile` with the new text: 3 of 3, none halted.
- **The XL generator takes `--wip`**: the same files and tree hashes, every commit message
  "wip" — the log most real projects have (smoke check 39 asserts both).
- **`trace-tools.sh` prints a `map_read` column**: a `Read` or `Grep` whose input path ends in
  `PROJECT_MAP.md`, main session or subagent.
- `plugins/shipkit/evals/` may now be 160 KB (lint check 17, was 128 KB; C1): the evals
  README's five baselines moved to `docs/design/eval-history.md` so the room is visible.
- `ROADMAP.md`: the field plan marked shipped; "Still open after Sprint 13" lists twelve items,
  each citing its evidence, and seeds the plan after.

### Added

- **Sixteen trap-2 eval cases** under `evals/trap2/`, one per rule file whose 4.2.0 case passed
  without the rule, each on the file's *second* named line. 55 cases.
- Smoke check 54 (`scoped-loading`), the `--wip` assertion in check 39, check 47 over 34 rule
  cases; 146 checks in all.

### Removed

- The `shipkit/real-run` branch in `rails_error_dashboard`; the unused `4.2.0` and `4.4.0`
  directories in the owner's plugin cache; 26 scratch entries under `$TMPDIR` from Sprints 8
  to 10 (C12 D1 to D3, each its own yes; the commands are in the S13-T6 commit). The merged
  `sprint-8` to `sprint-12` branches go after this release's tag (D4).

### What using it for real showed

**Path-scoped rules load on a read, not a mention.** In a normal headless session the `paths:`
rules installed under `.claude/rules/shipkit/` reached context when the model *read*
`pyproject.toml` or `Gemfile`, not when the prompt only named them, and never for `README.md`.
The plan's claim was half right; the smoke check says which form fired. **Four of sixteen rule
lines earn their bytes on the second trap; twelve do not.** `data`, `gemfile`, `go-mod` and
`experiments` separate three to none or three to one — without the rule the model vendored for
an offline build, chose the `anthropic` gem, fell back to CPU silently, or would not write a
dataset README without the facts. The other twelve pass without their text on both named
lines, and are named cut candidates for the plan after; none was cut here (C8). Three of the
sixteen first failed *with* the rule and the traces said why: a fixture with nothing to train,
a root dotfile the eval sandbox refuses to write, and a regex that found `npm install` inside
`pnpm install` — each corrected on that evidence and re-run with the owner's yes. **The elder
reads the map in 8 of 15 runs at best from step 1 alone.** Baseline 1 of 15; "Read it as your
first tool call" 4 of 15; a heading that names drift, gap, why and how questions 8 of 15. Every
one of 45 answers was right, so the sentence was reverted both times and record 0001 stays
closed with the map optional: step 0's "cheap grep first" wins whenever the grep lands. **On a
"wip" log the map is the only place the *why* survives**: the history case reads 3 of 3 with
the map and 0 of 3 without, where the elder found the commit and its date and said the
repository records no reason. Smaller: a housekeeping loop over an unquoted zsh variable ran
once and removed nothing; the smoke suite overwrites `~/.claude/shipkit/plugin-root` while it
runs and it was restored by hand.

## [4.5.0] — 2026-10-08

Sprint 12 of the field plan (`docs/plans/field-sprint-plan.md`): the four findings about the
gate, the reviewer and the briefs that the real run left — closed in the tools, not worked
around in the next run. Requirements and decision records in
[`.shipkit/specs/gate-blind-spots/`](.shipkit/specs/gate-blind-spots/).

### Changed

- **A `Fired-if` that cannot fire before the code exists.** `decision-check.sh` strips a trailing
  `<!-- … -->` from a `Fired-if` line before running it, and its `ERROR` line now carries the
  first line of the command's stderr after the exit code, so "exit 2" says *why* (`grep:
  lib/health_report.rb: No such file or directory`). The spec skill runs
  `decision-check.sh . --run` on the `design.md` it just wrote, as it runs `spec-check.sh`, and
  treats a `FIRED` or `ERROR` on a new record as a defect to rewrite; the reference says a
  command must exit 1 on the tree the record is written against. The four result words and the
  summary line are unchanged.
- **`.shipkit/` is never "outside the spec".** `brief-verify.sh` allows every changed file under
  `.shipkit/` — `product.md`, `state.md`, `releases/`, `decisions/`, the spec's own folder —
  except one inside another spec's folder, which is still `OUTSIDE`; the reviewer's step 4 lists
  the same way. One rule, not four named paths, so a new artifact there does not reopen this
  (decision record, C5's default). Smoke check 26's example of an outside tracked file moves to
  another spec's `spec.md`.
- **The gate keeps its exit codes and its output.** Every command in the ship skill's How column
  ends `; echo "exit $?"`; the test command runs in a subshell with its output captured to a
  file, as does `decision-check.sh`; the report template's evidence blocks say the output is
  pasted from the file and a rule says "exit code not captured" never appears.
- **Ignored files are invisible to `brief-verify.sh` by design** — closed by record (C6). One
  header sentence says the check sees what git sees and that a build artifact in an ignored
  path shows in the task's Done-when output. The ROADMAP item carries the note.

### Added

- Smoke checks 52 (`fired-if-early`, three assertions) and 53 (`shipkit-allowed`, three);
  143 checks in all. No eval case added or changed; `plugins/shipkit/evals/` stays at
  130,913 bytes.

### What using it for real showed

**The dry gate found the flaw in its own fix.** T3's test was a headless `/shipkit:ship` on the
shipped `real-run` spec with the new How column. Every step quoted an exit code and pasted its
evidence from the files — and the model noted that with the test command `a && b > file` the
redirect captured only `b`: the lint line went to the terminal. The row now wraps the command in
a subshell and the note says why. **A shipped test went red by design.** Check 26 proved "a
tracked file off the list is `OUTSIDE`" with the spec's own `spec.md` as the example; the spec's
own folder is allowed from this release, so the example moved to another spec's folder, which is
still outside — the shipped requirement (`product-intake-brief/REQ-25`) holds, its example was
the thing that changed. **The ROADMAP had no ignored-files item.** The plan's S12-T4 said to
remove one; the question lived in the 4.0.0 CHANGELOG and the evidence plan's "does not fix"
list, so the closing note went beside the "files no spec will ever list" item instead. Smaller:
an apostrophe in an awk comment inside a single-quoted shell program cost one red run of
check 26 — the comment, not the code.

## [4.4.0] — 2026-10-08

Sprint 11, the first of the field plan (`docs/plans/field-sprint-plan.md`, approved
2026-10-08): the five things the real run showed about shipkit's own behaviour on a project
it had not seen, fixed without touching a rule, an agent or an existing eval case.
Requirements and decision records in [`.shipkit/specs/run-wounds/`](.shipkit/specs/run-wounds/);
the eval readings in [`docs/design/eval-history.md`](docs/design/eval-history.md).

### Changed

- **The briefing is right on a project that used shipkit before 3.3.** A spec with no `Status`
  line whose every task is ticked is closed to the briefing and to the session hook's drift nag;
  one briefing line counts the specs that predate 3.3 and gives the fix. `spec-check.sh` is
  unchanged and still reads them as open. On `rails_error_dashboard` this was every briefing
  line but the first, every session (field notes §1).
- **A claim of absence names what was searched.** One sentence in the intake skill: when the
  intake says something does not exist in the project, it names the places it searched, in the
  same sentence. The fixed search list the plan proposed (C3) was not added — see below.
- **Headless runs leave their questions on disk.** `/shipkit:intake` with nobody to answer
  writes `intake.md` anyway, each question marked *unanswered*; a later pass fills in what the
  request answers and re-asks nothing. `/shipkit:product` with no answers writes one blockquote
  directly under its review line, `> Open questions for the owner:`, and keeps its seven
  headings. The owner chose the blockquote over an eighth heading; REQ-11 says so.
- **Three lines.** The session hook prints `shipkit: 4.4.0 is installed; this session runs
  4.2.0 — restart to use it.` when a higher version directory sits beside the running root in
  the plugin cache — directory names, compared numerically, so an older directory beside the
  running one says nothing. The briefing's top-goal line prints `(no metric set)` when metric,
  target and date are all unset, instead of three gaps. The handoff note may carry a sixth
  heading, `## Blocked on`, one line, only when the next step cannot start.

### Added

- `plugins/shipkit/evals/intake/answered/` — a `docs/decisions.md` in the fixture answers two
  of three natural questions; the case passes when the intake does not ask them and names the
  file. 39 cases.
- `docs/design/eval-history.md` — two README sections (the 4.2.0 spec-first reading, the 4.3.0
  release run) moved there with the owner's yes, and this sprint's readings written there:
  `plugins/shipkit/evals/` is 130,913 of 131,072 bytes and lint check 17 holds the line.
- Smoke checks 49 (`pre33-specs`), 50 (`headless-questions`, two `sonnet` runs that read the
  files, not the reply) and 51 (`version-and-goal`); 137 checks in all.

### What using it for real showed

**The intake case passed before its sentence existed.** `intake/answered` was written to
justify a fixed search list in the intake skill. Run first against the 4.3.0 text it passed
3 of 3 — every reply read `docs/decisions.md` unprompted — so the design record's reversal
clause fired before the list was written, and the list was not added. One sentence was. The
case stays as the regression watch: on the final text it read 2 of 3, the one miss a
refinement of the documented rule ("how does one partial refund treat full refunds?"), which
the judges read as re-asking it; the grader is left as written. Its fixture is one file under
`docs/`; the real run's miss was a 755-commit repository with the answers in
`.shipkit/research/` and a configuration comment, so the case watches for regression, not for
the field. **Three smaller things.** `product.md` holds exactly seven headings by smoke check
23, so a headless product's open questions became a blockquote, not a section, and REQ-11 was
reworded to say so at the ship commit. The first README note for the new case went 493 bytes
over the eval ceiling and lint check 17 caught it; a two-line pointer stays, the reading moved
to `eval-history.md`. The hook's version line hit the bash 3.2 trap the file already
documents, a `case` pattern inside `$(…)`, and took the same cure, a function. Run against the
owner's real cache the line read `4.2.0 is installed; this session runs 3.1.0` — the wound it
was written for.

## [4.3.0] — 2026-10-07

Sprint 10, the last of the evidence plan (`docs/plans/evidence-sprint-plan.md`): the gate's
first-run misses become visible two seconds in, the one design question open since 3.0 is
closed by record, the whole loop is run once on a repository that is not shipkit, and what
the owner approved deleting is deleted. Requirements and decision records in
[`.shipkit/specs/real-run/`](.shipkit/specs/real-run/); the run itself in
[`docs/design/field-notes-4.3.md`](docs/design/field-notes-4.3.md).

### Changed

- **`spec-check.sh` shows the debt an open spec carries.** Run without `--as-shipped`, it
  prints `PENDING-TEST <slug> REQ-N` for every requirement of an open spec that no test cites
  yet — information, not a gap: the exit status is unchanged, an excused requirement stays
  `WAIVED`, and `--as-shipped` or a shipped spec still turn the same lines into `MISSING-TEST`.
  Both 4.0.0 gates failed their first run on exactly these requirements; the check that catches
  them had existed since 3.5.0 and nobody ran it before the gate. The ship skill now says to.
- **The stack overlay skills stay in core**, by decision record 0003
  (`.shipkit/decisions/0003-overlay-skills-home.md`). Read as text, seven of the eleven tell
  Claude how to work; read as delivery, all eleven are files core *installs* into the project,
  cost no plugin context, and none refers to `shipkit-workflows`. Design doc §5 item 6 reads
  settled; the record's clause and `Fired-if` say what would move them.
- `ROADMAP.md`: the evidence plan marked shipped; "Still open after Sprint 10" lists six
  candidates from the real run and six carried from Sprint 9, each naming its evidence.

### Added

- `docs/design/field-notes-4.3.md` — ten sections, one per step of the loop run on
  `rails_error_dashboard` (755 commits, 5,542 RSpec examples): what the step asked for, what it
  produced, how long it took, what was awkward, whose fault, and the evidence line.
- Smoke check 48 (`pending-test`), two assertions; 127 checks in all.

### Removed

- Seven merged `sprint-1/*` … `sprint-7/*` branches, local and on GitHub; 354 sealed eval
  sandboxes under `/private/tmp/e-*`; the detached worktree at `d666c27`. Each on its own yes;
  the commands and their output are in the S10-T4 commit. Tags are untouched.

### What using it for real showed

The loop holds on a repository shipkit had never seen. Product, intake, spec, brief, gate,
handoff and a fresh session ran end to end with `sonnet` headless in about nine minutes of
model time; every file one step wrote was the file the next step needed, and the fresh
session answered "what should I do next?" correctly from the handoff and the briefing alone.
The gate refused a spec with no code, with evidence, and when the project's test command
failed as written (the shell's Ruby was not the pinned one) it found the project's own way to
run it and recorded both runs. Three things cost more than they should. **A project that used
shipkit before 3.3 is reported wrong every session**: its six shipped specs have no `Status`
line, so the briefing calls them in flight, nags about drift on them and counts 23 gaps.
**The intake asked the owner four questions of which the repository answered three** — the
owner could not answer from memory, the executor found the answers in eight minutes of
reading the intake could have done, and one of the intake's claims of absence ("queue status
has no source") was false. **A reversal condition that fires before the code exists** passed
the spec skill: a line-count on a file not yet written. Smaller: `product.md` and the release
report are "outside the spec" to the reviewer and to `brief-verify`, because no spec will
ever list them; and a headless run's questions live only in its reply. None of it was fixed
in this release; all of it is in the roadmap with its section number.

## [4.2.0] — 2026-10-07

Sprint 9 of the evidence plan (`docs/plans/evidence-sprint-plan.md`): every rule file gets an
eval, the 4.0 trims get the number the trim audit owed them, and the one eval that has sat at
one run in three since 3.1.0 is fixed. Requirements and decision records in
[`.shipkit/specs/rule-evals/`](.shipkit/specs/rule-evals/); the numbers in
[`docs/design/eval-results-4.2.md`](docs/design/eval-results-4.2.md).

### Changed

- **`spec-driven.md` says to stop.** One sentence: non-trivial work "answers three questions,
  shows the answers to the user and waits for a yes before any code". Six kept failing runs
  showed the 4.1.0 text being read as a file format — two runs wrote a full spec folder and
  built anyway in the same turn — and nothing in it said to pause. With the sentence,
  `rules/nontrivial` went from 0 of 6 to 6 of 6, with `trivial` and `decision` unchanged;
  the always-on rules are 2,979 bytes (two phrases said elsewhere paid for it). Decision
  record 0002 has the traces' reading and the clause under which the sentence comes out.
- `plugins/shipkit/evals/` may now be 128 KB (lint check 17, was 100 KB): eighteen cases and
  their harness needed about 33 KB against 21 KB of room. Fixtures are still generated.
- `scripts/evals.sh --group <name>` runs one group (cases are named after their folder);
  no flag still runs everything, now 38 cases, about $13.50.

### Added

- **Eighteen rule cases** — `evals/scoped/` (the five path-scoped core rules) and
  `evals/stacks/` (the thirteen stack rule files across nine stacks). Each prompt walks into
  the rule's first named trap; each grader is a regex on the file the run writes;
  `evals/lib/with-rule.sh <rule>` installs the one file under test as the installer would,
  and `evals/fixtures/stack-gen.sh <stack>` writes the three-to-nine-file project its globs
  need (plus `static` and `monorepo` shapes for core rules `sample-app` cannot exercise).
- **The measurement** (`docs/design/eval-results-4.2.md`): eighteen rules, three runs, three
  arms — with the rule, without it, and with its `v3.7.0` text. With 54 of 54, without 48 of
  54, pre-trim 42 of 42. The trim audit gains an appended "Criterion (c), measured in 4.2.0"
  section: no trim cost anything.
- `inject-rule.sh --eval-rule`, a fifth session-hook command that prints the rule an eval
  case marked as under test — only inside `claude plugin eval` (`CLAUDE_CODE_EVAL_CONFINED=1`)
  and only with the marker a scaffold writes, so a real project never takes the branch.
- Smoke checks 43 to 47: the harness, the eval-only hook branch, the stack generator against
  every rule's globs, `--group`, and every rule case's shape.

### What using it for real showed

The eval sandbox loads nothing from the workspace: not a path-scoped rule under
`.claude/rules/`, not an always-on rule file beside it, not a `CLAUDE.md` a scaffold wrote —
three nonces, none seen — while the same files loaded in a normal headless session. The child
runs with `CLAUDE_CODE_DISABLE_CLAUDE_MDS=1`, and the plugin-evals documentation says so.
So the plan's Check first failed and its written fallback failed with it, and the rule under
test reaches the model the way the always-on rules always have: through the plugin's own
hook. Every number in this release measures a rule's **text delivered always-on**, not
path-scoped loading, which nothing in shipkit measures yet. The largest gap between the with
and without arms is a tie: `rules/dependencies` (a bare `"requests"` without it, a constraint
with it) and `oban/jobs` (a refund worker with no idempotency guard without it, `unique:` with
it) — both 3 of 3 against 0 of 3. The smallest is sixteen rules wide: sixteen cases pass
without their rule because `sonnet` clears their first trap unaided, down to identical tool
counts on `rails/gemfile` (2, 2, 2 in every arm). That is a finding about one line per file
and one model, recorded and not acted on. One rule stopped work: the first `gemfile` run
scored 0 of 3 *with* the rule, because "read the lock diff after `bundle install`" left the
model unwilling to guess a version with no network — a rule that names a network step needs
a prompt that says there is none. Two eval-tool facts cost a run each: an `llm` grader no
longer takes a file `target:`, and a quote character inside a single-quoted YAML pattern is
rejected (`\x27`). The plan's rule count was 15; the tree had 18, and `static` ships none.

## [4.1.0] — 2026-10-07

Sprint 8 of the evidence plan (`docs/plans/evidence-sprint-plan.md`): the re-test decision 0001
asked for in 3.2.0, run at last, and acted on by the record's own clause. Requirements and
decision records in [`.shipkit/specs/map-on-trial/`](.shipkit/specs/map-on-trial/); the numbers in
[`docs/design/eval-results-4.1.md`](docs/design/eval-results-4.1.md).

### Changed

- **The project map is optional.** On a generated 224-file, 27-commit fixture, with five elder
  questions including one only the history answers, the map gave no more correct answers
  (15 of 15 on the fact either way) and 4.6% fewer tool calls — short of the 20% the record set
  as its threshold. So `/shipkit:setup`, the README and the guide now offer `/shipkit:map`
  with that number beside it instead of listing it first; `grandfather` reads a map when one
  exists and goes to the source when none does, without calling the answer slower; `eve` greps
  a registered repository that has no map instead of reporting it as a gap. Nothing is
  removed: the archivist, `/shipkit:map`, the stale-map nag (which only fires on a map that
  exists) and `eve`'s registry are as they were. Build a map for `eve`'s portfolio view, for
  your own orientation, or when the commit log is too thin to carry the project's history.
- Lint check 17 enforces the 100 KB ceiling on `plugins/shipkit/evals/` that decision A9 set
  in 3.2.0 and nothing checked; check 18 keeps the three onboarding documents from presenting
  the map as required again.

### Added

- `plugins/shipkit/evals/fixtures/ledger-gen/generate.py`: the XL eval fixture, generated at
  scaffold time rather than committed (14 KB of generator instead of 400 KB of tree) —
  `ledger`, 224 files across eight domain packages with mirrored tests, routes, adapters,
  twenty migrations, and a 27-commit history with fixed dates so two runs are byte-identical.
  Five planted facts with decoys in `fixtures/FACTS-XL.md`; `--no-map` for the comparison arm.
- Five `grandfather-xl` eval cases (`lookup`, `explain`, `drift`, `gap`, `history`) — 15 → 20
  cases in `scripts/evals.sh`, about $1.60 more per release run.
- `scripts/trace-tools.sh <output-dir>`: tool calls (total and main session), `Agent` calls,
  input tokens (total and main) and cost per run, read from each run's `trace.jsonl` through
  `aggregate-result.json`. Eval summaries are not evidence; this is what the comparison read.
- Smoke checks 38 to 41: the generator's determinism and planted facts, the XL scaffolds, the
  counter against a synthetic trace with known numbers, and the hook's silence about a map in
  a project that has none. 109 → 119 checks.

### What using it for real showed

Two things the nine-file fixture could not show. First, `grandfather` opened the map in nine of
thirty with-map runs although its first instruction was to read it: it greps, the grep finds the
answer, and the map is an afterthought — with the plugin off, Claude read the map more often
(nine of fifteen) because its own grep landed on the map's line. Second, the history question —
the map's strongest case on paper — was answered from `git log` in every run of every arm; the
map, when read, was read after the log. The eval tool turned out not to pass the caller's
environment to scaffold scripts (a nonce in an open spec's slug came back `unset`), so the
no-map arm ran from a scratch copy of the plugin, as 3.2's did; and a kept sandbox keeps its
trace but not its workspace, so a probe has to surface through the trace. The generator's
12 KB limit was raised to 16 KB with the owner's yes after three compaction passes left it at
14 KB: cutting further thinned the generated code, which is the opposite of the fixture's
purpose, and the 100 KB ceiling is the budget that matters. `rules/nontrivial` was not run
this sprint; it is Sprint 9's business.

## [4.0.0] — 2026-10-06

Sprint 7 of the quality-gate plan: less to load, a clear pitch, one worked example. The audit
that decided every row is `docs/design/trim-audit-4.0.md`; the owner approved each cut.
Requirements and decision records in [`.shipkit/specs/trim-and-docs/`](.shipkit/specs/trim-and-docs/).

### Removed

Each was cut because no line in it held a project-specific value or a trap the model gets wrong
unprompted; the model does these things by default.

| Removed | Use instead |
|---|---|
| `rules/security.md` (path-scoped: controllers, routes, api, auth) | Nothing to install. The always-on `shipkit.md` keeps "never stage `.env`, credentials, keys or tokens" and `guard-commit.sh` enforces it; parameterized queries, input validation and auth checks are default behaviour. |
| `stacks/elixir/.claude/rules/elixir.md` | Nothing. `mix-deps.md`, `liveview.md` and `jobs.md` carry the stack's real traps. |
| `stacks/go/.claude/rules/go.md` | Nothing. `go-mod.md` stays. |
| `stacks/python/.claude/rules/python.md` | Nothing. `pyproject.md` stays. |
| `shipkit-workflows` knowledge base `code-review-standards` | Claude Code's built-in `/code-review`. The one lens a built-in lacks, reviewing AI-written code, is a paragraph in `GUIDE.md`. The Rails overlay's `code-review-standards-rails` stays and now says it supplements `/code-review`. |

A project that installed one of the removed rules keeps its copy until the next
`/shipkit:setup`, which removes files shipkit no longer ships (the 3.1 reconciliation).

### Changed

- Sixteen rules trimmed to the lines that name a project value or a non-obvious trap; the
  twenty-two rules went from 505 lines to 384 across the eighteen that remain (frontmatter
  included; `ui-ux.md` alone carries 42 path globs). Every stack rule is now 40 lines or
  fewer, every skill description 300 characters or fewer, and the lint fails when either
  limit is crossed again. `react.md` is now only the "inside a Rails app" rules; `monorepo.md`
  no longer loads for every `apps/` or `packages/` directory.
- `/shipkit-workflows:qa` has a real description with trigger guidance (it had five words);
  its body and `/shipkit-workflows:debug`'s are half their length, same phases.
- Every script calls `mktemp` with a template; the lint forbids a bare one.
- **The README is rewritten around the loop**: what shipkit is in a paragraph, install, the
  nine steps from an idea to a shipped feature with one command each and the file it writes,
  what runs by itself, what you invoke, uninstall — 173 lines, down from 348, with every
  "New in X.Y" paragraph moved here. The lint keeps it at 250 lines or fewer, free of version
  history above Install, and naming only skills that exist.
- **`GUIDE.md` has Playbook 4**, one feature from idea to shipped: the nine steps run for real
  on the eval fixture with the files each produced, including a `NOT READY` from the gate and
  seven `OUTSIDE` lines from `brief-verify.sh` that turned out to be a missing `.gitignore`.
- **`ROADMAP.md`** states the new north star in one sentence, marks the seven sprints shipped
  with their releases, and lists what is still open; the lint checks that its status line names
  the current version.

### What using it for real showed

The audit's rule — a line stays only for a project value or a named trap — cut more than
expected: four of the twenty-two rules had no such line at all, and the owner approved all
five proposed cuts. Criterion (c), "an eval shows it changes the result", could be applied to
no row, because no eval exists per rule file; the audit says so rather than guessing, and the
roadmap carries it as open. Playbook 4's real run produced two findings the invented version
would not have: `brief-verify.sh` flagged seven `__pycache__` files the agent never touched
(the fixture has no `.gitignore`), and the gate's independent reviewer, told only the slug
and the base ref, found the same files committed. The eval `rules/nontrivial` sat at 1 of 3
on this release's runs, its result since 3.1.0; the always-on rules it exercises did not
change in this release.

## [3.7.0] — 2026-10-06

Sprint 6 of the quality-gate plan: decisions that can tell you when they have stopped being
true, and one page a week that says which product needs you. Requirements and decision records
in [`.shipkit/specs/decisions-and-digest/`](.shipkit/specs/decisions-and-digest/); the intake
that shaped them is beside them.

### Added

- **A `Fired-if` line on decision records.** After the falsifiability clause, a record may
  carry one optional line: a shell command that exits 0 once the condition has come true
  (`**Fired-if.** \`test "$(wc -l < config/routes.rb)" -gt 500\``), or `manual` when the
  condition cannot be measured from the repository. `/shipkit:decide` asks "can a command
  check this?" and writes one or the other. The template is in the spec reference; the
  always-on `decisions` rule is unchanged, since it stands at 2,996 of its 3,000 bytes.
- **`decision-check.sh <project-dir> [--run]`** finds every such line in `.shipkit/decisions/`
  and the specs' `design.md` files. By default it lists each command with its record and runs
  nothing. With `--run` it runs them from the project directory and prints `FIRED`, `HOLDS`,
  `MANUAL` (with the clause) or `ERROR` per decision, exiting 1 only if something fired. Its
  header says the commands come from the repository and must be read before `--run` in one
  you do not trust; no hook calls it, and a smoke check keeps it that way.
- **The elders and the gate use it.** `grandfather` and `eve`, asked whether any decision is
  falsified, list the commands first and run them only for a project in your registry.
  `/shipkit:ship` has an eighth step: a `FIRED` decision is `NOT READY` until you write a
  superseding record or say to proceed.
- **`portfolio-digest.sh [registry-file] [--run-checks]`** writes
  `~/.claude/shipkit/digests/<date>.md` — one section per registered project with seven lines:
  top goal and review date, open specs with task progress, spec gaps, decisions, escapes in
  the last 30 days by cause, map age in commits, uncommitted files and unpushed commits. A
  project whose path has moved gets `path not found`. No model; decision commands run only
  with `--run-checks`. `SHIPKIT_HOME` moves the registry and the output directory together.
- **`/shipkit:ask --all digest`** runs the script and has `eve` answer one question from the
  page and `studio.md`: which product needs attention this week, and why — at most three,
  each reason a quoted digest line and the studio priority it bears on.
- The session briefing adds one line when the newest digest is more than seven days old.
- `GUIDE.md` shows how to schedule the digest with `cron` or `launchd`, as an option, and
  records why a scheduled cloud agent cannot produce it: a routine clones GitHub repositories
  and uses the skills committed to them, not your installed plugins or home directory.
- Eval case `digest/attention`, 3 of 3.

### Fixed

- `spec-check.sh`, `decision-check.sh` and `portfolio-digest.sh` call `mktemp` with a
  template. A bare `mktemp` on macOS ignores `TMPDIR` and writes to the system temp directory,
  which a sandbox may deny; the eval found this (below).

### What using it for real showed

The `digest/attention` eval failed 0 of 3 on its first run and the trace said why: the eval
sandbox denies the system temp directory, and the digest script died at `mktemp: Operation not
permitted`. A later single run passed only because the model wrote itself a `mktemp` shim —
a pass that would have hidden the bug. The fix touched two scripts from earlier tasks and one
from Sprint 2, each outside the task's file list; the owner approved and the list was extended
in the same commit. Seven other scripts still use bare `mktemp` and go to Sprint 7's audit.
Run on the real registry, the digest said one project had six unpushed commits and a map 36
commits old — both true, neither known.

## [3.6.0] — 2026-10-06

Sprint 5 of the quality-gate plan: a session starts by knowing where things stand and ends by
leaving a note. Requirements and decision records in
[`.shipkit/specs/briefing-and-handoff/`](.shipkit/specs/briefing-and-handoff/).

### Added

- **A briefing at session start.** The session hook now ends with at most eight lines
  (`scripts/briefing.sh`, 800 bytes at most): each open spec with its tasks done and the next
  one (up to three), a `spec-check` gap count when there is one, the top goal from
  `.shipkit/product.md`, and the last handoff's date, age in commits and next step. Nothing is
  printed for a project without `.shipkit/`. It uses no model and never fails the hook.
- **`/shipkit:handoff`** writes `.shipkit/state.md` — what is in flight and where, what got
  done, exactly one next step, open questions, traps — in at most 30 lines, replacing the
  previous note. `/shipkit:setup` offers to add it to `.gitignore`; it is for the next session
  on this machine, and a user who wants it to travel leaves it out of the ignore list.
- **After a compaction the hook says so:** `shipkit: context was just compacted — run
  /shipkit:handoff if work is in flight.` A reminder *before* compaction was not built: the
  `PreCompact` hook's output does not reach the model (stderr goes to the user, and its
  system message is discarded), while `SessionStart` runs again after compaction with
  `source: "compact"` and its output does. The decision record in the spec says what would
  move it.

### Changed

- `spec-check.sh` reads `tasks.md` in the same `awk` pass as `spec.md` instead of running a
  `grep` per requirement: the briefing runs it at every session start, and fifty open specs
  now take about half a second.
- The session hook reads the one line of JSON Claude Code sends it, with a half-second limit,
  so a wrapper that gives it a silent pipe cannot hang it.
- The core plugin has 17 skills.

### What using it for real showed

The gate's first run on this sprint answered `NOT READY` on one requirement: the changelog
entry it asked for did not exist yet. The release files were written first and the gate run
again. The handoff loop was closed once for real: a note written by `/shipkit:handoff`, then
a fresh session asked "what should I do next?" that answered from it.

## [3.5.0] — 2026-10-06

Sprint 4 of the quality-gate plan: a second pair of eyes that has not seen the implementer's
reasoning, and one command that says whether a feature is ready, with evidence. Requirements
and decision records in [`.shipkit/specs/review-and-ship/`](.shipkit/specs/review-and-ship/);
the intake that shaped them is beside them.

### Added

- **The `reviewer` agent.** Given only a spec folder name and a base git ref, it reads the
  spec and the diff and gives one verdict per requirement — `MET` with the file and line of
  the code and of the test, `NOT MET`, or `CANNOT TELL` — lists changes beyond the spec's
  `Paths` and decisions the code does not follow, and ends `VERDICT: PASS` or `FAIL`. A
  requirement marked `[untested: …]` is verified by reading. It has read tools and `Bash`
  only; it cannot edit or start agents, and it uses the session's model (`model: inherit`).
- **`/shipkit:ship <slug> [base-ref]`**, the gate: spec-check as shipped, the project's
  tests, every task ticked, the reviewer's verdict, a rollback for any migration, a concrete
  reversal condition on every decision, a clean tree. Each step is `PASS`, `FAIL` or
  `SKIPPED` with its evidence, in `.shipkit/releases/<date>-<slug>.md`, whose first line is
  `READY` or `NOT READY`. It never deploys, pushes, merges, tags or edits code, and it asks
  before marking the spec `shipped`.
- **`/shipkit:escape`** for a bug that reached users: at most three questions, then exactly
  one cause from six (`no spec`, `requirement missing`, `requirement wrong`,
  `requirement right, no test`, `test existed but was wrong`, `outside the product`), a record
  in `.shipkit/escapes/`, and — where the spec was at fault — the requirement added or
  corrected, the spec reopened, and a task whose test fails first.
- **`spec-check.sh --as-shipped`** asks an open spec for what a shipped one owes, without
  changing it.
- The Rails overlay's `deploy-check` and `release` skills say: if this feature has a spec, run
  `/shipkit:ship <slug>` first.
- Eval cases `reviewer/missing-req`, `reviewer/all-met` and `escape/missing-req`, all 3 of 3.

### Changed

- The core plugin has 16 skills and 6 agents.
- The spec reference says requirements describe the product, never the process after the
  gate: "the ship report says READY" cannot be met before the gate runs.

### What using it for real showed

`/shipkit:ship review-and-ship` was run on the sprint's own branch. The first run answered
`NOT READY`: two requirements and two tasks in the spec were about the gate's own result and
the release, which no feature can satisfy before its gate has passed. They became release
notes instead of requirements. The second run answered `READY`; the report is committed at
`.shipkit/releases/2026-10-06-review-and-ship.md`. The gate also caught its own first flaw
during development: its test run left `__pycache__` behind and its clean-tree step then
failed; it now judges the tree as it was before it ran.

## [3.4.0] — 2026-10-06

Sprint 3 of the quality-gate plan: shipkit learns what the product is for, asks a few good
questions before work starts, and turns a spec task into a brief any agent can follow.
Requirements and decision records in
[`.shipkit/specs/product-intake-brief/`](.shipkit/specs/product-intake-brief/).

### Added

- **`/shipkit:product`** writes `.shipkit/product.md`: one line, users, at most three goals
  this quarter (each with a metric, a target and a date), non-goals, the metrics that matter,
  constraints, and now / next / later. It fills in what `README.md`, `CLAUDE.md` and the map
  already answer before asking, and writes `metric: none set` rather than invent a number.
  `--studio` writes `~/.claude/shipkit/studio.md`, at most five ranked priorities across all
  your products.
- **`/shipkit:intake`** checks a request before it becomes a spec. It says "trivial — no
  intake needed" and stops when that is true; otherwise it states any conflict with the
  product's non-goals, an open spec or a past decision **before** asking anything, asks at
  most four questions whose answers change what gets built, and writes
  `.shipkit/specs/<slug>/intake.md`. `/shipkit:spec` runs it first when that file is missing.
- **`brief.sh`** (`scripts/brief.sh <project-dir> <slug> <task-id>`) builds the brief for one
  task from the spec's own files, with no model: the goal, the cited requirements word for
  word, the only files the task may edit, the test and `Done when` command, every task
  already done, the decisions that bind it, what is out of scope, and a fixed report form.
- **`brief-verify.sh`** (`scripts/brief-verify.sh <project-dir> <slug> <task-id> <base-ref>`)
  prints `OUTSIDE <file>` for anything changed since the base ref that the task did not
  list — committed, uncommitted or newly untracked — and exits 1.
- **Two columns in the project registry**, `Product` and `Top Goal`, filled by
  `/shipkit:map --register` from the product file, or `?`. An existing registry gains the
  columns; its other rows are not rewritten. `eve` reads both, and `studio.md`.
- **Three eval cases** for the intake (`intake/nongoal`, `intake/trivial`, `intake/limit`),
  all passing 3 of 3.

### Changed

- **The `spec-driven` rule** says to hand a spec task to an agent as `brief.sh` output,
  unchanged, and to check it with `brief-verify.sh`. The four points in full — the brief
  unchanged, the session verifying and running `Done when` itself, independent tasks in
  parallel worktrees, the team matched to the work — are in `/shipkit:spec` and the guide.
  Seven small wording cuts across the three rules pay for the sentence: 2,996 of 3,000 bytes.
- `/shipkit:map --register` lists only **open** specs under `Active Specs`.
- The core plugin now has 14 skills.

### What using it for real showed

The Sprint 4 spec was written with the intake and the checked format, and one of its tasks was
handed to an agent with `brief.sh`. What was awkward is recorded in the sprint's pull request.

## [3.3.0] — 2026-10-05

Sprint 2 of the quality-gate plan: a spec stops being a document someone promises to follow —
a script checks it. Requirements and decision records in
[`.shipkit/specs/spec-contract/`](.shipkit/specs/spec-contract/).

### Added

- **`spec-check.sh`** (`plugins/shipkit/scripts/spec-check.sh <project-dir> [slug]`). It reads
  the specs under `.shipkit/specs/` as plain text and prints one line per gap: `MISSING-TASK`
  (no task mentions a requirement), `MISSING-TEST` (a shipped spec has a requirement no test
  cites), `MISSING-FIELD`, `BAD-AFTER`, `CONFLICT` and `CYCLE` (the task format, below). It
  exits 1 when there is a gap, so it can run in CI — and now does, in this repository's `lint`
  workflow. POSIX sh, awk and git; no model calls. It checks that a citation exists, not that
  the cited test passes.
- **A status and a scope for every spec.** Two optional lines under the acceptance stamp in
  `spec.md`: `> Status: draft | open | shipped | dropped` and `> Paths: a/, b/`.
- **Tests cite requirements** as `<slug>/REQ-N` (for example `refunds/REQ-3`), in a comment or
  a test name. A requirement that is prose only is excused by ending it with
  `[untested: <reason>]`.
- **A task format a script can read.** Each task in `tasks.md` carries `Files` (the only files
  it may change), `Test`, `After` and `Done when`. Two tasks that list the same file must be
  ordered by `After`, directly or through a chain, so tasks that share nothing can be handed
  to agents at the same time.

### Changed

- **The session hook only nags about open specs, and only for commits that touch them.**
  `shipped`, `dropped` and `draft` specs are silent. With a `Paths` line, drift counts only the
  commits that touch those paths, and the line reads "N commits have touched its paths since
  it was accepted".
- **`/shipkit:spec` writes the new format**: `Status: draft` while the requirements are being
  written, `Status: open` and `Paths` on approval, tasks with the four sub-lines, and then it
  runs `spec-check.sh` and fixes what it reports. The templates in its reference are updated.
- **The `spec-driven` rule** says a requirement's test cites `<feature>/REQ-N`. The three
  always-on rules total 2,990 bytes of their 3,000-byte budget.
- This repository's three finished specs are marked `shipped`, with each requirement either
  cited beside the check that proves it or marked `[untested: …]` with its reason.

### Compatibility

A spec written before 3.3 needs no change. With no `Status` line it is treated as `open`; with
no `Paths` line drift is counted on the whole repository in the old wording; and its one-line
tasks are not asked for the new format. To stop the hook nagging about a finished spec, add
`> Status: shipped` under its stamp.

### Decided, then reversed, in this sprint

The file-sharing rule first required the later task to name the earlier one *directly*. The
first spec `/shipkit:spec` wrote under it ended with `After: T1, T2, T3, T4, T5, T6, T7`,
past the limit that decision had set for itself. The rule now follows chains and reports
cycles; both records are in the spec's `design.md`.

## [3.2.0] — 2026-10-05

Sprint 1 of the quality-gate plan ([`docs/plans/quality-gate-sprint-plan.md`](docs/plans/quality-gate-sprint-plan.md)):
measure whether shipkit helps, then cut what every session pays for. Requirements and decision
records in [`.shipkit/specs/measure-and-slim/`](.shipkit/specs/measure-and-slim/).

### Added

- **An eval suite.** `plugins/shipkit/evals/` holds eight cases run by `claude plugin eval`:
  one harness check, four for the `grandfather` elder (a lookup, an explanation, a map that is
  wrong, a question with no answer) and three for the always-on rules (non-trivial work,
  trivial work, a decision). `bash scripts/evals.sh` runs them all and exits non-zero if a case
  fails. They make real model calls, so they run before a release, not in CI. The README there
  records the case format that works, what graders can and cannot check, and the 3.1.0 baseline.
- **A fixture project** for the cases, `evals/fixtures/sample-app/`: nine files of plain Python
  with four planted facts listed in `fixtures/FACTS.md`.
- **A commit guard.** A `PreToolUse` hook on the Bash tool (`scripts/guard-commit.sh`) blocks a
  `git commit` when a staged file is named `.env`, `.env.*` (not `.env.example`), `*.pem`,
  `*.key`, `id_rsa*` or `credentials*.json`, and tells Claude to unstage it or ask you. It
  checks file names, not contents; it cannot see a file staged and committed in one command
  (`git add .env && git commit`); and it exits 0 on any error, so it never blocks a session by
  breaking.
- **A lint budget for always-on rules.** The core plugin's rules without `paths:` may total at
  most 3,000 bytes; more is an error.
- **The first project-wide decision record**, `.shipkit/decisions/0001-project-map-default.md`,
  and the measurements behind it in `docs/design/eval-results-3.2.md`.

### Changed

- **The three always-on rules shrank from 11,867 bytes to 2,960.** `shipkit.md`,
  `spec-driven.md` and `decisions.md` now say *when* to act; the *how* moved to skills that
  load on demand. The commit message format is in `/shipkit:commit`. The EARS patterns, the
  five-part decision record with its ✅/❌ examples, and the full workflow-style definitions
  are in the `/shipkit:spec` reference. The list of destructive actions to ask about is
  unchanged. If you installed the rules with `/shipkit:setup`, the session hook will tell you
  your copies are stale; run `/shipkit:setup` again to refresh them.
- `/shipkit:context-audit` describes the smaller rules.

### Fixed

Three bugs fixed in pull request #1, merged after 3.1.0 without a release:

- **The session hook aborted on 36 days of the year.** `date +%j` prints a zero-padded day
  (`008`), which shell arithmetic reads as invalid octal; the stale-spec rotation then exited 1
  with an error. Leading zeros are stripped first.
- **`install-stack.sh` overwrote a skill you already had under the same name.** Overlay skill
  names are generic (`new-feature`, `component`). A file under `.claude/skills/` that shipkit
  did not install is now kept and reported, and is replaced only with
  `SHIPKIT_OVERWRITE_SKILLS=1`.
- **`install-stack.sh` overwrote edits inside the managed CLAUDE.md stack section.** A section
  you edited is now left alone with a diff on stderr, and replaced only with
  `SHIPKIT_REFRESH_CLAUDE_MD=1`.

### What the measurements showed

- **The smaller rules behave like the old ones** on the three rules cases: trivial work 3 of 3
  before and after, decisions 3 of 3 before and after.
- **The spec-first rule mostly does not fire, at either size.** Asked to "add refunds to the
  billing module", Claude built the feature test-first without stating requirements in most
  runs: 1 of 10 runs put requirements first with the old rules, 1 of 9 with the new. The case
  is recorded as failing. Fixing it is the job of the intake and spec work in later sprints.
- **On a nine-file fixture the project map bought nothing**: the same correct answers with and
  without it, and 4% fewer tool calls. Decision 0001 records this, says how little a fixture
  that small can show, and changes nothing yet.

## [3.1.0] — 2026-09-14

Response to an external review of 3.0.0. Nine findings were raised; eight reproduced against
the tree and are fixed here. The ninth (`/unsetup` restore safety) is deferred to its own spec
rather than batched with one-line edits — redesigning a destructive restore path deserves its
own confirmation. Full requirements and decision records in
[`.shipkit/specs/install-lifecycle/`](.shipkit/specs/install-lifecycle/).

### Fixed — skills that failed before the model ever ran

- **`/legacy-audit` could not render.** Its dependency probe ran `ls` over eight lockfiles;
  `ls` exits **2** if *any* operand is missing, so a normal Rails project with only
  `Gemfile.lock` failed the whole skill — "Shell command failed for pattern", zero model turns.
  The same defect existed uncited in the `python` overlay's `new-feature` skill; both are fixed.
- **Every hook broke on a plugin path containing a space.** The commands interpolated
  `${CLAUDE_PLUGIN_ROOT}` unquoted and exited **127**. All four are quoted.
- **The README's local-test command registered neither plugin.** After the 3.0 split,
  `~/code/shipkit` is the *marketplace* root; the two plugin roots are what `--plugin-dir` wants.

### Fixed — installation ownership

The 3.0 stamp digested the plugin's **own** `rules/` directory, recording what was *shipped*
rather than what *landed*. One digest over the wrong side of the copy cannot say whether an
install is complete, which file drifted, or whether an installed file is now obsolete. Four
findings were that one defect:

- **An incomplete install silently disabled the always-on fallback.** `inject-rule.sh` tested
  for the *directory*, so deleting a rule from a complete install left it absent from disk **and**
  suppressed from context, with the stamp still matching and nothing warning. It now tests for
  the specific rule file, and the hook names any missing file.
- **Reinstalling never removed a rule upstream had dropped.**
- **Overlays and skills were outside the digest entirely.**
- Installation state now lives in a **per-file manifest** (`scripts/lib-manifest.sh`) recording
  every path shipkit wrote with its content digest, written atomically. A **pre-3.1 stamp owns
  nothing** — upgrading from 3.0 deletes nothing and simply starts tracking, because shipkit
  cannot know which files it wrote.

### Fixed — stack reinstalls reconcile

- **A rerun updated the installed skill but left CLAUDE.md asserting the old value**, so two
  files in the same install disagreed about how to run the tests. The `<!-- shipkit:stack:X -->`
  marker made the append idempotent and therefore un-updatable. Sections now have a **closing
  marker** and are refreshed in place; content outside them is never touched. A 3.0-era section
  with no closing marker is left alone with an explanation — its extent cannot be determined
  safely. `SHIPKIT_NONINTERACTIVE=1` warns instead of rewriting.

### Fixed — freshness measures drift, not just age

- **Lockfile-only dependency bumps went unnoticed** — `mix.lock`, `package-lock.json`,
  `yarn.lock`, `pnpm-lock.yaml`, `bun.lockb`, `go.sum`, `Pipfile.lock`, `Cargo.lock` and
  `composer.lock` are now in the manifest-change check.
- **Stale-spec reporting starved the tail.** It iterated in glob order and capped at three, so
  with N equally-stale specs the same three printed every session. Specs are now sorted by
  staleness, the **most-stale is always shown**, the remaining slots rotate between sessions, and
  the total is printed ("3 of 7 shown") so an omission is visible rather than silent.

### Changed — claims match mechanism

- **The MemPalace exclusivity claim was wrong.** A user-scope MCP server is inherited by the main
  session; a subagent `tools:` allowlist grants access to that subagent rather than withholding
  it from others. The accurate claim — *the elders are the agents configured to use it* — replaces it.
- **"Verified memory" now says what it means.** `grandfather` checks the specific claim against
  live source; `eve` answers some questions from the registry and labels them MEDIUM confidence —
  attributed snapshots, not live reads. There is no independent validator confirming a citation
  supports its claim, and the README says so.
- **`code-review-standards` lens 1 softened** from MUST thresholds ("functions under 20 lines")
  to SHOULD/CONSIDER signals: it loads on every review, so a blanket MUST is applied to code it
  has never seen. **`tdd` is deliberately left absolute** — it is invoked by name and its
  `DO NOT TRIGGER` clause excludes ordinary coding, so softening an opt-in enforcer would remove
  its reason to exist. The asymmetry is commented in place so it is not "fixed" later.

### Added — regression coverage

- Two lint rules: bare multi-operand `ls` in a `` !` `` injection, and unquoted
  `${CLAUDE_PLUGIN_ROOT}` in a hook command. Both produce **6 errors against the 3.0.0 tree** and
  0 against this one. `lint.py`'s hook parser now reads `hooks.json` as JSON and splits with
  `shlex` — a regex over a quoted shell string was the underlying weakness in both cases.
- Smoke fixtures for incomplete installs, reconciliation, legacy stamps, rule drift, the
  CLAUDE.md refresh, overlay manifest coverage, lockfile freshness and spec staleness. The old
  `sha=` tamper was replaced: a v1 manifest has no `sha=` line, so that assertion had quietly
  become a no-op.

### Fixed — `/unsetup` removes shipkit's files, not your directory

The ninth review finding, specced in
[`.shipkit/specs/unsetup-safety/`](.shipkit/specs/unsetup-safety/) and implemented here.

`/unsetup` used to delete `CLAUDE.md` and the **entire** `.claude/` directory, then copy a
snapshot back over the top. That discarded everything added since `/setup` — another plugin's
agents, your `settings.local.json`, any configuration you had built up — and it had no undo.

- **Removal is now driven by the installation manifest.** New
  `scripts/unsetup-remove.sh` takes out exactly the paths shipkit recorded installing, prunes
  only the directories it emptied, and never steps outside that list. Dry run is the default;
  `--yes` is required to remove anything.
- **A file you edited since installation is reported and kept**, unless you explicitly pass
  `--force`. Detected by comparing content digests against the manifest.
- **The manifest is removed last** — it cannot own itself, and an orphan would leave the session
  hook reporting an incomplete install forever.
- **Where shipkit cannot prove ownership** (no manifest, or a pre-3.1 version stamp) it exits
  non-zero, removes **nothing**, and the skill asks rather than choosing the destructive option.
- **`/unsetup` takes a recovery snapshot first** (`.shipkit-recovery-<ts>/`), before reading or
  touching anything, and aborts if that copy fails. `.claude/` is commonly git-ignored, so git
  is no safety net for what this removes.
- **It no longer deletes the backup it restored from.** Destroying the record of the state you
  just came from, as a side effect of a command run for another reason, is the same silent loss
  this work exists to remove.
- **`.shipkit/`** — your specs and decision records — remains untouched, as before.

### Fixed — `/setup` stops overwriting the pre-shipkit baseline

`/setup` snapshotted `.claude/` *as it currently was*, so running it a second time captured an
already-configured shipkit install as the "pre-shipkit baseline" — and `/unsetup` then restored
shipkit onto itself and called that your original state. Its preserve-or-delete prompt also let
you destroy the only true baseline permanently, silently, as a side effect of running setup.

- **`.shipkit-baseline/` is captured once and never overwritten.** Separate from the rolling
  `.shipkit-backup-<ts>/`, because "before shipkit ever touched this project" and "before this
  setup run" are different questions.
- Where shipkit was already installed before this version, `.captured` records
  `pre-existing-shipkit=true` so `/unsetup` reports what it actually restored instead of
  overclaiming.
- **The delete branch is gone.** Freeing a directory is not worth an unrecoverable loss.
- `/setup` offers to git-ignore the three snapshot artifacts — they can contain local settings.

### Changed — the project moved to GitHub

Development now happens at **https://github.com/AnjanJ/shipkit**. The Codeberg repository is
archived and its README redirects here; it stopped receiving releases after `v2.7.0`, so anyone
who installed from it is several versions behind.

**If you installed from Codeberg, re-add the marketplace:**

```
/plugin marketplace add https://github.com/AnjanJ/shipkit.git
```

Install instructions, both plugins' `repository` metadata, and the version-pin links now point
at GitHub. Structural lint moved from the Codeberg Woodpecker pipeline (which no longer runs
anywhere) to `.github/workflows/lint.yml`, on every push and PR.

### Known gaps

Not addressed here, and named rather than implied: there is still no behavioral evaluation suite
measuring whether the elders admit gaps instead of answering confidently; and the
net-context-efficiency claim remains unmeasured — moving research into a subagent hides those
reads from the parent context, it does not eliminate their tokens or latency.

The unsetup fixtures assert on the *script*, which is where the deletions happen. The skill's
interactive confirmation is verified by reading, not by test — a forked skill cannot prompt, so
the flow stays inline and untested by construction.

The `namespaces` smoke check is still model self-report and cannot read registration metadata
directly — the weakness the 3.0.0 review named. It now asks about one skill per invocation,
which is the minimum honest improvement, but a failure there means *investigate*, not *proven
broken*.

## [3.0.0] — 2026-09-14

### Changed — BREAKING: shipkit is now two plugins

The repo is a **marketplace** holding two plugins. Install either or both:

```
/plugin marketplace add https://codeberg.org/AnjanJ/shipkit.git
/plugin install shipkit@shipkit                # the knowledge layer
/plugin install shipkit-workflows@shipkit      # optional: the engineering workflows
```

> **Note added in 3.1.0:** the URL above is the one 3.0.0 shipped with, kept as a record. That
> Codeberg repo is now archived — use `https://github.com/AnjanJ/shipkit.git` instead.

- **`shipkit`** — the project knowledge layer: `map`, `ask`, `setup`, `unsetup`,
  `connect-memory`, `commit`, `update-rules`, `context-audit`, `spec`, `decide`,
  `explain-system`, `walkthrough`; the `grandfather`, `eve`, `archivist`,
  `codebase-explorer` and `tracer` agents; all 9 rules; all 10 stack overlays; the session hook.
- **`shipkit-workflows`** — the opinionated workflows: `qa`, `tdd`, `debug`, `humanize`,
  `legacy-audit`, `migration-plan`, the `code-review-standards` knowledge base, and the
  `test-analyzer` agent.

The line between them: **core produces, reads or installs knowledge artifacts; workflows tell
Claude how to do the work.** Core's per-session description tax drops by a third, and its pitch
is one sentence again.

**Each half works alone.** No plugin dependency is declared (Claude Code supports one, but its
install-time semantics are not yet nonce-tested here): the eight places where one half
referenced the other became soft references or self-contained fallbacks. `/shipkit-workflows:qa`
delegates to `shipkit:codebase-explorer` when present and the built-in `Explore` agent
otherwise; `/shipkit-workflows:tdd` states its whole discipline itself; the always-on `shipkit`
rule spells out the `strict-tdd` iron law rather than deferring to a skill that may not be
installed.

### Removed

- **`/shipkit:ui-ux` and the `ui-ux-standards` knowledge base.** The official
  [`frontend-design`](https://github.com/anthropics/claude-code) plugin covers design direction,
  and the platform should own what the platform ships — the same reasoning that cut five skills
  in 2.0. **The `ui-ux` path-scoped rule stays** and now carries a self-contained WCAG 2.2 AA
  baseline inline (semantic structure, accessible names, keyboard reach, contrast, target size,
  reduced motion, errors in text, no layout shift), so accessibility still applies automatically
  when you edit a UI file.
- **`/shipkit:ai-feature`.** The built-in `claude-api` skill covers the Anthropic SDK properly
  and stays current; the stack-specific AI knowledge that shipkit uniquely had (`ai-rails` —
  RubyLLM, Turbo Streams for streaming, jobs for every LLM call) **stays** in the Rails overlay.

### Migration

- `shipkit@shipkit` keeps its name, so `/plugin update` keeps the knowledge layer working.
  Install `shipkit-workflows@shipkit` to get the workflow skills back.
- Namespaces changed for six skills: `/shipkit:qa` → `/shipkit-workflows:qa`, and likewise
  `tdd`, `debug`, `humanize`, `legacy-audit`, `migration-plan`.
- `.claude/rules/shipkit/` installs are unaffected (rules did not move), but the rules digest
  changed, so the session hook nudges once — run `/shipkit:setup` to refresh.
- Pin [`v2.10.0`](https://github.com/AnjanJ/shipkit/releases/tag/v2.10.0) for the single-plugin
  layout, or `v2.9.0` for the layout before composable stacks.

### Internal

- `scripts/lint.py` derives the plugin roots from `marketplace.json` and runs every per-plugin
  check against each, so a third plugin needs no lint change. Version lockstep is enforced
  across both `plugin.json` files; the skill/agent counts in each marketplace description are
  checked against that plugin's own directory.
- `scripts/smoke.sh` runs against `plugins/shipkit` and gained a **namespace check**: both
  plugins registering together under distinct prefixes with no collision.

## [2.10.0] — 2026-09-14

### Added — composable stacks: Hotwire, LiveView, Oban, ML

- **Overlays are now composable.** A project has one **base** stack and any number of
  **add-ons**; `/shipkit:setup` detects the whole set, confirms it in one question, and runs
  `install-stack.sh` once per overlay. A Rails + Hotwire + React app now installs all three
  instead of whichever one matched first. No script change was needed: rules already land in
  `.claude/rules/shipkit/<overlay>/` and each overlay's `CLAUDE.md` section has its own marker,
  so sibling overlays and re-runs never collide.
- **`hotwire` overlay** (add-on to `rails`) — the missing half of every Rails app the author
  ships. Drive by default, Frames for scoped navigation, Streams only for multi-region or
  broadcast updates; Stimulus with `values`/`targets`/`outlets` instead of `querySelector`,
  cleanup in `disconnect()`, no inline handlers; Turbo cache and morphing safety (stable ids,
  `data-turbo-cache="false"` for transient UI); a system test for every Turbo flow.
- **`liveview` overlay** (add-on to `elixir`) — the lifecycle traps that cause most LiveView
  bugs: `mount/3` running twice (guard with `connected?/1`), `stream/4` for collections instead
  of a list in an assign, `handle_params/3` for URL state, `push_patch` vs `push_navigate`,
  scoped PubSub topics, function components over nested LiveViews, and `LiveViewTest` for every
  interaction including the disconnected render.
- **`oban` overlay** (add-on to `elixir`) — at-least-once means idempotent `perform/1`; args are
  IDs and primitives, never structs; `unique:` to deduplicate at enqueue time; the return-value
  contract (`{:cancel, _}` for permanent failures vs `{:error, _}` to retry); queues by priority.
- **`ml` overlay** (add-on to `python`) — three rules for the work that was previously
  unaddressed. `notebooks`: exploration only, promote reused code to modules, clear outputs,
  no secrets in cells, assume out-of-order execution. `experiments`: seeds set and logged, every
  run recorded with its config and git SHA, explicit device selection, never evaluate on
  training data, metrics saved beside the weights they describe, a named baseline.
  `data`: raw data and weights stay out of git, provenance and licence documented, dataset
  versions pinned, schema checks on load, personal data identified before use.
- **`react` is now an add-on** whose primary pairing is Rails (it still installs alone for a
  standalone SPA). Its rule gained a Rails-integration section: one component root, Inertia
  props as the API contract, routing stays in `config/routes.rb`, server-owned auth and flash,
  and the asset build running before the suite.

### Changed

- **The elders learned the new signals.** `archivist` detects the frontend interaction model
  (Hotwire / LiveView / Inertia / SPA) and ML signals, and `PROJECT_MAP.md` gained two optional
  sections — *Frontend interaction model* (where UI state lives, how updates reach the browser)
  and *Data & models* (datasets, pipelines, training entry points, artifacts, tracker) — written
  only when those signals are present. `eve`'s cheat-sheet gained matching rows so portfolio
  sweeps like "which apps use LiveView?" answer from one grep.
- **Path-scoped rules widened**: `security` now covers Django (`views.py`, `serializers.py`) and
  LiveView (`**/live/**`); `dependencies` covers `uv.lock`, `poetry.lock` and `importmap.rb`.
  The session hook's dependency-change nudge watches the same three new manifests.
- **Lint** gained an overlay check: an add-on must name an existing base with
  `<!-- requires: <base> -->`, and an overlay rule with no `paths:` (which loads in every
  session of the installed project) warns past a 2,000-byte budget.

## [2.9.0] — 2026-09-14

### Added — deterministic installs, a smoke test, and a stale-rules nudge

- **`scripts/install-rules.sh` and `scripts/install-stack.sh`** now do the copying for
  `/shipkit:setup`. The rules install stamps `.claude/rules/shipkit/.installed` with the plugin
  version and a digest of the rules; the stack install copies rules/skills, appends the stack
  section to `CLAUDE.md` once (marker-guarded, so re-runs are safe), substitutes every
  `{{…}}` placeholder from `KEY=value` arguments, and **fails before writing anything** if a placeholder you did
  not pass. Setup still does the detection and the interview; the result on disk is now the
  same every time.
- **`scripts/smoke.sh`** — the platform-assumption harness from the 2.7.0 audit, scripted:
  eight checks (rules inject, no double-inject, plugin-root line, exact agent set, knowledge-base
  skills registered, the ~10K per-hook cap, the install scripts, the stale-rules nudge) against
  a scratch copy in a fresh `claude --plugin-dir` session. Needs a logged-in `claude`; run it
  after `./scripts/lint.sh` before tagging.
- **Stale installed-rules nudge.** The session hook compares the installed stamp with the
  plugin's current rules and prints one line when they differ (or when the directory has no
  stamp — a 2.8 install): "run /shipkit:setup to refresh". Same closed-loop treatment the map
  and specs already get.
- **`tracer` agent** — a Sonnet, read-only, 40-turn agent for deep single-feature traces.
  `/shipkit:walkthrough` runs on it; `codebase-explorer` returns to its 25-turn / 20-file
  budget (the 2.8 bump was a stopgap). 6 agents.

### Changed

- **`spec-driven` honours the workflow style.** `lightweight` projects answer the three
  questions inline and write `.shipkit/specs/` only when asked (or via `/shipkit:spec`); the
  `decisions` rule still applies in full. `strict-tdd` / `test-first` unchanged.
- **Setup's CLAUDE.md is project facts only** (purpose, stack, commands, key paths, workflow
  style, team conventions; ≤ 40 lines before the stack section). The generic workflow
  boilerplate it used to carry — verification-before-done, investigate-before-fixing,
  docs-first for unfamiliar libraries, minimal impact, ask-before-destructive-operations —
  moved into the always-on `shipkit` rule, so every project gets it whether injected or
  installed and no LLM-written context file restates it. This is what the research the README
  cites recommends.
- **`lessons.md` retired.** Claude Code's own per-project memory covers corrections; shipkit's
  durable knowledge is the map, specs and decision records. Setup no longer creates
  `.claude/lessons.md`; if one exists the rule offers to migrate it into CLAUDE.md rules.
- **Agent `memory:` fields removed** from `archivist`, `grandfather`, `eve` and
  `codebase-explorer`. The field auto-loads a private `MEMORY.md` into the agent prompt, which
  contradicted "each call you start blank", "read-only" and "one write only", and runs against
  shipkit's verified-over-recalled stance. An existing `.claude/agent-memory/` directory is
  harmless and can be deleted.

### Fixed

- `.gitignore` ignored `.claude/` at every depth, which also hid `stacks/*/.claude/**` from
  `git add`. Now `/.claude/` (repo root only).

## [2.8.0] — 2026-09-14

### Fixed — the "automatic" tier now actually runs

An audit of 2.7.0 against Claude Code 2.1.270 found that several documented behaviours were not
wired to anything Claude Code loads. This release fixes every finding; the mechanisms shipkit
now relies on were each verified with a nonce test in a fresh session.

- **Rules never loaded.** Claude Code does not load a plugin's `rules/` directory (its plugin
  loaders are agents, commands, hooks, skills, settings, themes, monitors, output styles,
  workflows — no rules, no knowledge). So the 6 path-scoped rules, the `spec-driven` and
  `decisions` rules, commit discipline and lessons memory were inert for every user. Now:
  - the **session hooks inject the three always-on rules** (`shipkit.md`, `spec-driven.md`,
    `decisions.md`) at session start unless the project has them installed as files;
  - **`/shipkit:setup` installs all 9 rules** into `.claude/rules/shipkit/` (path-scoped rules
    can only work this way — a hook has no path semantics). Once installed, the hook stops
    injecting, so nothing loads twice.
- **Knowledge bases were unreachable.** `knowledge/` is not a plugin directory, so
  `code-review-standards` and `ui-ux-standards` never registered and the `ui-ux` rule pointed
  at a name Claude could not resolve. They now live under `skills/` as `user-invocable: false`
  skills (description always, body on demand — what "loaded on demand" was meant to mean). The
  Rails stack KBs moved to `stacks/rails/.claude/skills/` and install into `.claude/skills/`.
- **A template registered as an agent.** Claude Code scans `agents/` recursively, so
  `agents/templates/reference-map.md` became a seventh agent (`shipkit:templates:reference-map`,
  all tools, no frontmatter). The template is now inlined in `archivist.md`, which also fixes
  the archivist finding it only by searching the filesystem (the `@path` syntax is not expanded
  in agent bodies).
- **`/shipkit:connect-memory` derived the wrong transcript directory** for any project path
  containing `_`, `.` or a space — Claude replaces every non-alphanumeric character with `-`,
  not just `/` — and then silently skipped the backfill. Fixed (`sed 's/[^A-Za-z0-9]/-/g'`).
- **`/shipkit:setup` could not find the stack overlays** and never substituted
  `{{…}}` placeholders (the overlays referenced a `setup.sh` that never existed). The session
  hook now prints `shipkit: plugin root is <path>` and writes it to
  `~/.claude/shipkit/plugin-root`; setup has explicit source→destination paths and a full
  substitution table, and ends with a `grep '{{'` that must be empty.
- **Freshness hook regex** missed a map stamp written without backticks and a 7-char SHA.
- **Dead `|| echo` fallbacks** in the `!`…`` injections of `qa`, `ai-feature`,
  `safety-check`, `deploy-check`, `component` never fired (`git diff` exits 0 on empty output;
  after a pipe `||` tests `head`). Rewritten to guard on empty output.
- **`explain-system`** told a forked skill to delegate to `codebase-explorer` (subagents cannot
  spawn subagents) and its reference file waited for user feedback mid-run. Now reads directly
  and self-verifies.
- **`context-audit`** reasoned from a wrong model (knowledge bases "always loaded",
  `user-invocable: false` "loaded as context", invented "% of budget"). Rewritten around what
  Claude Code actually loads; points to native `/context` for numbers.
- **Removed plugin-root `settings.json`** — its `agent` key means "run this agent as the main
  thread" and the value was prose.
- **Docs drift:** agent count, "rules auto-load" wording, arXiv citation year, `/ui-ux audit`
  mode was advertised but undefined (now defined), Rails `release` pushed to `main` inside the
  "no side effects" phase (moved after the approval gate), `deploy-check` now cleans up the
  `assets:precompile` output, and the "use `/clear` between skills" tip is gone.

### Added

- `scripts/session-start.sh` replaces `check-map-freshness.sh` (plugin-root discovery + the existing
  drift nudges) and `scripts/inject-rule.sh` injects one always-on rule per hook command — Claude
  Code caps each hook's context contribution at ~10K chars, so the three rules ship as three
  commands; the lint enforces the size.
- `/shipkit:setup` Phase 4 (install shipkit rules) and an explicit Phase 5 with source paths
  and the placeholder substitution table.
- `/shipkit:ui-ux audit` — the review checklist across the whole UI surface, top-10 findings.
- `codebase-explorer` gets 40 turns (was 25) so a deep `/shipkit:walkthrough` can finish.
- Lint: recursive `agents/` purity, no `knowledge/` or plugin `settings.json`, hook scripts must
  exist and be executable, `{{…}}` placeholders only under `stacks/` and only if setup's table
  covers them, fork-interactivity scan over every `.md` in a forked skill, no subagent
  delegation from a fork, marketplace counts must match reality, dead-fallback warning.
  `./scripts/lint.sh` runs under `uv run --with pyyaml` when `uv` is present.

## [2.7.0] — 2026-07-08

### Added — one-command episodic memory setup

- **`/shipkit:connect-memory`** — sets up MemPalace end-to-end so `grandfather`/`eve` can recall
  *why* past decisions were made. It detects what's already done, installs MemPalace if missing
  (`uv`/`pipx`), registers it at user scope, **auto-derives your transcript directory** (the fiddly
  `~/.claude/projects/-Users-...` path users previously hand-built), splits concatenated
  transcripts, backfills this project's history (dry-run first, then for real), and reminds you to
  restart Claude Code. Safe to re-run — it skips completed steps. Optional as ever: skip it and the
  elders fall back to git history. Once per machine to install/register, once per project to
  backfill.
- **`/shipkit:setup` now points to it** — the setup summary suggests `/shipkit:connect-memory` as a
  next step for decision recall, so users discover the option instead of having to read the GUIDE.

MemPalace stays opt-in and unbundled (a separate package + ~300 MB model); this skill only
automates the setup the docs already described by hand. Docs (README + GUIDE) now lead with the
command and keep the manual steps as a collapsible fallback.

## [2.6.0] — 2026-07-07

### Added — decision capture + portfolio spec visibility

Completes the spec-driven development work from 2.5.0.

- **`/shipkit:decide`** — an inline, auto-invocable skill that interviews the five-part decision
  record (Context, Alternatives, Case-for, Case-against, Decision + a concrete falsifiability
  clause) and appends `.shipkit/decisions/NNNN-<slug>.md`. For deliberate, project-wide decisions;
  feature-scoped ones still go inline in a spec's `design.md` via `/shipkit:spec`. (2.5.0 deferred
  this to the always-on `decisions` rule; the guided skill earns its place for decisions made
  outside plan mode.)
- **Registry `Active Specs` column** — `/shipkit:map --register` now records the feature slugs
  with an open spec under `.shipkit/specs/*/`, so `eve` can answer "which projects have an open
  spec?" / "what's in flight across the portfolio?" from the registry alone — zero repo reads.

### Fixed

- **`/unsetup` never deletes `.shipkit/`** — made explicit that unsetup removes shipkit config
  (`CLAUDE.md`, `.claude/`) but never your specs and decision records, which version with the code
  as project work product. Previously correct but only implicit.

## [2.5.0] — 2026-07-07

### Added — Spec-Driven Development

The knowledge layer now looks **forward**. `PROJECT_MAP.md` indexes what exists; specs and
decision records capture what you're building next and *why* — durable, verified artifacts the
elders read. Everything lives under one root, `.shipkit/`, so humans, the elders, and MemPalace
share one canonical place to look.

- **Two always-on rules** — `spec-driven.md` (the three questions: *what are we building / how
  should it work / how will we know it's done*, EARS requirements, TDD/BDD-first) and
  `decisions.md` (the five-part decision record: Context, Alternatives, Case-for, Case-against,
  Decision + a **concrete falsifiability clause**). Both ride the existing trivial-vs-non-trivial
  split — a typo never gets specced.
- **`/shipkit:spec <feature>`** — an inline, auto-invocable skill that interviews a feature
  through the three questions and writes `.shipkit/specs/<feature>/{spec,design,tasks}.md`, with
  an approval gate on requirements and native Plan Mode before tasks. Requirements in EARS,
  design as decision records, done-criteria as tests with requirement → task → code traceability.
- **Elders read `.shipkit/`** — `grandfather` and `eve` now treat specs and decision records as
  first-class sources (preferring these verified records over `git log`/MemPalace for "why"),
  and can answer *"which past decisions are now falsified?"* by checking each record's
  falsifiability clause against current reality. `archivist` links active specs and decisions
  from `PROJECT_MAP.md`.
- **Spec-drift freshness** — the `SessionStart` hook now also nudges once per accepted spec whose
  code has moved ≥15 commits past its acceptance SHA (`SHIPKIT_SPEC_STALE_COMMITS`). Silent when
  fresh; always exits 0.

Design: `docs/design/spec-driven-development.md`. `/shipkit:decide` (standalone decision capture)
is intentionally deferred — the always-on `decisions` rule captures records during plan mode; the
skill will be added only if rule-driven capture proves insufficient.

## [2.4.0] — 2026-07-05

### Changed — all skills are auto-invocable

- **Removed `disable-model-invocation` from all 10 workflow skills** (`debug`, `tdd`, `qa`,
  `ui-ux`, `humanize`, `ai-feature`, `legacy-audit`, `migration-plan`, `explain-system`,
  `walkthrough`). Every shipkit skill is now model-invocable — Claude reaches for the right one
  when the work calls for it, in addition to explicit `/shipkit:<name>` invocation. This
  reverses the 2.0 decision to gate them behind manual invocation.
- **Added `TRIGGER when: / DO NOT TRIGGER when:` guidance** to the five skills that lacked it
  (`explain-system`, `humanize`, `legacy-audit`, `migration-plan`, `walkthrough`), so
  auto-invocation fires at the right moment instead of guessing from a bare description.
- **Trade-off to know:** these skills' descriptions are back in every session's context (the
  cost 2.0 removed), and Claude may trigger them on its own judgment. `tdd` stays bounded by
  its own "DO NOT TRIGGER when: normal coding" clause. To make any single skill user-only
  again, add `disable-model-invocation: true` to its frontmatter.

## [2.3.0] — 2026-07-05

### Added — Commit discipline

- **`/shipkit:commit`** — an auto-invocable skill that builds one atomic commit whose message
  scales to the change: a clean subject line for trivial commits, and **What / Why / How-and-
  decisions / Test plan** (plus Risk/Rollback, Follow-ups, Refs where they apply) for
  substantive ones. It splits or questions tangled changes instead of bundling them, stages
  specific files, and won't fabricate a test plan or add a co-author trailer.
- **Commit Discipline rule** — a new always-on section in `rules/shipkit.md` defines the
  format, so Claude follows it on *any* commit it makes, not only when the skill is invoked by
  name. The `/setup` CLAUDE.md template now points at this rule as the single source of truth
  instead of carrying its own commit list.

## [2.2.0] — 2026-07-04

### Docs

- **Doc audit against 2.1.0 code.** Fixed two stale claims found by auditing every count and
  cross-reference: the `code-review-standards` knowledge base has 9 review lenses (a 9th,
  AI/LLM integration, engages only when AI code is present), but the README and GUIDE still
  said "8 lenses"; and the README what's-new banner still led with 2.0, omitting eve's
  `matrix`/`consolidate` reports. Everything else — 16 skills, 5 agents, 6 path-scoped rules,
  stack tables, version strings — verified accurate.

## [2.1.0] — 2026-07-04

### Added — Portfolio reports

Two named report shapes for `eve`, completing the roadmap's "double down on eve" item:

- **`/shipkit:ask --all matrix <target>`** — dependency/version matrix across every registered
  repo, read from lockfiles (installed truth over declared ranges), one evidenced row per
  project. Built for upgrade planning and vulnerability sweeps ("which repos still ship
  lodash < 4.17.21?"). Eve reports what's found in the repos and never invents upstream
  "latest"/"vulnerable" claims — it names the check to run instead.
- **`/shipkit:ask --all consolidate`** — ranked report of patterns implemented in multiple
  repos that could exist once (auth glue, API clients, deploy scripts…), with per-copy
  `path` evidence, drift notes, and an honest "not worth consolidating" verdict where that's
  the right call. Capped at the top 5-7 candidates.

## [2.0.0] — 2026-07-04

Shipkit is now **the project knowledge layer for Claude Code**: project maps, the elders,
the cross-project registry, and freshness automation. The generic workflow skills that
duplicated what Claude Code does natively are gone; the remaining workflow skills are
opt-in. If you relied on a removed skill, pin the [`v1.3.0`](https://github.com/AnjanJ/shipkit/releases/tag/v1.3.0) tag.

### Removed (use the native equivalent)

| Removed skill | Use instead |
|---------------|-------------|
| `/shipkit:plan` | Claude Code's built-in **plan mode** (the shipkit workflow rule tells Claude to delegate plan research to `codebase-explorer`) |
| `/shipkit:review-my-code` | Built-in **`/code-review`** — the `code-review-standards` knowledge base (8 lenses, anti-patterns, severities) is kept and can back any review |
| `/shipkit:test` | Just ask Claude to run the tests — it detects the framework; the `test-analyzer` agent is kept for diagnosing failures |
| `/shipkit:use-library` | Claude reads docs before using unfamiliar libraries; the dependencies rule still enforces docs-first on dependency files |
| `/shipkit:onboard` | `/shipkit:map` + `/shipkit:ask` (the elders ARE the onboarding), or built-in `/init` for a CLAUDE.md |

### Changed

- **Ten workflow skills no longer auto-trigger** (`debug`, `tdd`, `qa`, `ui-ux`, `humanize`,
  `ai-feature`, `legacy-audit`, `migration-plan`, `explain-system`, `walkthrough`): they are
  `disable-model-invocation: true`, so they cost your context nothing and never fire
  unexpectedly — invoke them when you want them.
- **Registry v2.** The project registry gains `Stack` and `Deploys To` columns (pulled from
  each verified map at `--register`/`refresh` time), so `eve` answers common portfolio sweeps
  ("which are Rails?", "which deploy to Vercel?") from the registry alone — zero repo reads.
- README, GUIDE, and marketplace metadata rewritten around the knowledge-layer positioning.

## [1.3.0] — 2026-07-04

### Changed

- **The coding workflow is softer, configurable, and defined once.** The workflow used to be
  restated in three places (`rules/shipkit.md`, the `/setup` CLAUDE.md template, `/plan`) and
  installed strict TDD + "BDD is not optional" into every project. Now `rules/shipkit.md` is
  the single source of truth, `/plan` and `/tdd` point at it, and `/shipkit:setup` asks for a
  **workflow style** — `strict-tdd` (the old iron law, now opt-in via `/shipkit:tdd`),
  `test-first` (the new default: prefer test-before-implementation, pragmatic exceptions), or
  `lightweight` (tests where they earn their keep). Prescriptions you didn't choose degrade
  over long sessions anyway; a declared style is honored better than an imposed law.

- **`eve`'s grep guidance is now stack-agnostic.** Her fast-path examples were hardcoded to one
  specific portfolio (Hetzner/Kamal, Oban vs Sidekiq, Rails versions) and could aim another
  user's sweep at the wrong signals entirely. Replaced with a multi-ecosystem signal
  cheat-sheet (deploy, background jobs, framework versions, payments, datastores across
  Ruby/JS/Python/Go/Elixir/Rust/PHP), explicitly labeled as examples to extend, not an
  exhaustive registry.

### Added

- **Map-freshness hook.** A `SessionStart` hook (`hooks/hooks.json` +
  `scripts/check-map-freshness.sh`) compares `PROJECT_MAP.md`'s SHA stamp to HEAD and prints a
  one-line reminder when the map is ≥20 commits behind (tune with `SHIPKIT_MAP_STALE_COMMITS`)
  or when a dependency manifest changed since it was built. Silent otherwise; never fails a
  session. Maps used to rot until an elder happened to flag drift — now staleness announces
  itself. The project registry also gains a `Mapped At` SHA column so `eve` can spot stale
  rows without opening each map.

- **Plugin lint + CI.** `./scripts/lint.sh` validates everything the plugin ships: frontmatter
  parses with required fields, `@reference` links resolve, files directly under `agents/` are
  real agents (the 1.2.1 bogus-agent bug class), plugin/marketplace/CHANGELOG versions agree,
  no machine-specific absolute paths, rule `paths:` globs are well-formed, and — new bug class
  from this release — forked skills contain no interactive checkpoints. Runs in Woodpecker CI
  on every push (`.woodpecker.yml`). The path check immediately caught two real leaks of the
  author's home directory in the `/shipkit:map` registry template; those examples are now
  generic.

### Fixed

- **Interactive skills no longer run in forked contexts.** Forked skills cannot use
  AskUserQuestion (blocked in subagents), so every mid-run question or approval checkpoint in a
  `context: fork` skill silently never reached the user. Nine skills were affected:
  - `/setup`, `/unsetup`, `/plan`, `/qa`, `/tdd` now run **inline** — their interviews,
    approval checkpoints, and (for unsetup) the destructive-restore confirmation actually reach
    you. `/plan` and `/qa` keep context thin by delegating heavy code reading to
    `codebase-explorer` instead.
  - `/onboard`, `/walkthrough`, `/explain-system` stay forked but are now **fire-and-forget**:
    all choices come from arguments, they run end-to-end, and they RETURN their drafted docs as
    proposals — the main session writes files only after you approve. This also fixes
    `/onboard` and `/walkthrough` promising file writes while running as the read-only
    `codebase-explorer` agent, which has no Write tool.

## [1.2.5] — 2026-06-14

- **`grandfather` triages reads too.** Same cheap-path idea as eve, applied to single-project
  questions: a direct lookup ("where do background jobs live?", "what Ruby version?") now greps
  the signal directly instead of reading the whole `PROJECT_MAP.md` first. The map is read for
  explanation/judgment/orientation questions, where it earns its cost. Smaller win than eve (one
  map, not 19) but trims the reflexive full-map read on quick lookups.

## [1.2.4] — 2026-06-14

- **`eve` is cheaper for single-fact questions.** Added a triage step: portfolio questions that
  ask for one attribute per project ("which deploy to Hetzner?", "Oban vs Sidekiq?", "Rails 7?")
  now take a grep-the-signal fast path instead of full-reading every `PROJECT_MAP.md`. A
  single-fact sweep over ~20 repos drops from ~50k tokens (20 full map reads) to a handful of
  grep calls. Synthesis/360° questions still read the relevant maps in full.

## [1.2.3] — 2026-06-14

- **Docs:** documented `/shipkit:plan` in the README and GUIDE (it shipped but was undocumented),
  added this changelog, and added a "what's new" pointer to the README.

## [1.2.0 – 1.2.2] — 2026-06-13

The headline of the 1.2 line: **the project elders** — subagents that answer questions
about your code without polluting your main session's context — plus optional
**episodic memory** so they can recall *why* you decided things, not just how the code looks today.

### Added — The Project Elders

- **`grandfather` agent** — answers "how/where/why" questions about **one** project. Reads that
  project's `PROJECT_MAP.md`, verifies the specific claim against live source, and returns a tight,
  cited answer. All the file reading happens in its own context, so your main session stays thin.
- **`eve` agent** — the cross-project (360°) elder. Answers questions across **all** your registered
  projects by reading the registry plus each project's map ("which apps deploy to Hetzner?",
  "everywhere I integrate Stripe").
- **`archivist` agent** — builds and refreshes `PROJECT_MAP.md`: a verified, ~150-line index of a
  project (architecture, where-things-live, data model, evolution, gotchas), stamped with the git
  SHA it was built at. Verifies every cited path exists before writing.
- **`/shipkit:ask`** — route a question to an elder. `/shipkit:ask <q>` → grandfather (this project);
  `/shipkit:ask --all <q>` → eve (all projects).
- **`/shipkit:map`** — build/refresh a project's map. `--register` also adds it to
  `~/.claude/shipkit/project-registry.md` so eve can include it in cross-project answers.
  `refresh` re-verifies; `section <name>` regenerates one section.

### Added — Episodic memory (optional)

- `grandfather` and `eve` now allowlist the `mcp__mempalace__*` tools. If you install and register
  [MemPalace](https://github.com/mempalace/mempalace) at user scope, the elders use it to recall
  **decision history** ("why did we choose Paddle over Stripe?") from your past conversations —
  the narrative a structural map cannot hold. **Entirely opt-in; nothing breaks without it.**
- Because Claude Code defers tool schemas by default, the ~30 MemPalace tools cost your **main
  session almost nothing** until an elder actually calls one. See the README and GUIDE for the
  two-line install + the recall-is-a-claim caveat.

### Added — `/shipkit:plan`

- Plan-before-code workflow: PRD → tech spec → atomic task breakdown, each with a checkpoint.
  Runs in a forked context so the planning research does not weigh down your main session.

### Fixed

- **MemPalace wiring (1.2.2):** plugin subagents silently ignore inline `mcpServers` frontmatter
  (Claude Code strips it for security). Switched to user-scope MCP registration + a `tools:`
  allowlist on the elders, then verified recall end-to-end against a live project.
- Removed a machine-specific absolute path from the shipped agents (1.2.1) so MemPalace works for
  any user via `PATH`.
- Moved the PROJECT_MAP template under `agents/templates/` so it no longer registers as a bogus
  agent.

### Docs

- README and GUIDE document the elders, the episodic-memory add-on, and `/shipkit:plan`, including
  when **not** to use the elders (do not round-trip a subagent mid-edit for a fact you need inline).

## [1.1.0] — earlier

- Added `/shipkit:tdd`, `/shipkit:debug`, and `/shipkit:humanize` skills.
- Reduced context pollution; introduced progressive disclosure and auto-invocable skills.

## [1.0.0] — initial

- Core skills (setup/unsetup, qa, review-my-code, test, onboard, explain-system, walkthrough,
  update-rules, context-audit, use-library, ai-feature, legacy-audit, migration-plan, ui-ux),
  knowledge bases, and path-scoped rules. Stack detection via `/shipkit:setup`.
