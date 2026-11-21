# Design: Switch on, measure, release 5.4.0 (Sprint 35)

## Approach

The sprint runs in the plan's order, S35-T1 to S35-T-REL (`docs/plans/verifier-sprint-plan.md`,
Sprint 35), each paid task on its own yes. Three files hold what it measures:

- `docs/design/eval-results-5.4.md` (new): the free pass, the captured hook call, the baselines
  table, each group's before and after, the `verify` runs and the five commits.
- `docs/design/field-notes-5.4.md` (new): the two clones. DevConnect first (REQ-16, REQ-17), then
  office_bestie's nine steps (REQ-19 to REQ-26), in the six parts `field-notes-5.2.md` gives
  each step.
- `docs/design/eval-history.md` and `docs/design/eval-ledger.tsv`: what the six other specs'
  waiting tasks name, and the release run.

The six other specs keep their own waiting tasks (honest-evidence T10, T11; gate-as-software T7
to T10; numbers-as-data T9, T10; misses-to-checks T14, T15; tests-worth-having T10, T11). Each is
ticked in its own `tasks.md`, in the commit that does it. This spec's tasks name them where they
fall in the order. This spec owns only what no other spec has a task for: running-the-change's
waiting text (that spec put it out of scope, `running-the-change/spec.md:205-208`), the "Ran the
change" lines, the two clones, the prune pass, the full suite, the roadmap and the release.

Every headless session is `claude --plugin-dir <checkout>/plugins/shipkit --model sonnet
--output-format json -p`, standard input from `/dev/null`, as the 5.2 run used
(`fifth-run/tasks.md` T2). Nothing runs from `~/.claude/plugins/cache`.

## The eight groups

A group is one commit of waiting text, applied after the owner reads the baselines, followed by
only the cases that read it (S35-T3; `evals.sh --for-diff`). "Before" is a case's passes at the
baseline (S35-T2); "after" is its passes in the same number of runs once the text is in.

| # | Group | Text from | Its cases (after) |
|---|---|---|---|
| 1 | The reviewer, `agents/reviewer.md` | misses-to-checks W1 to W8 | the five tuning cases (`reviewer-skipped-test`, `-comment-cite`, `-helper-only`, `-weakened-req`, `-waiver-added`), `reviewer-second-round`, `reviewer-stale-met`, `reviewer-check-triggered`, five runs each; not the held-out pair |
| 2 | The ship skill and its report, `skills/ship/` | gate-as-software T7, honest-evidence T10, misses-to-checks W10, this design's "Ran the change" | three gates on the fixture; check 29 |
| 3 | The spec skill and its reference, `skills/spec/` | honest-evidence T11, gate-as-software T8, tests-worth-having W2 to W4 | the test-kind probes for any kind whose text went in |
| 4 | The escape skill | misses-to-checks W9 | `escape-second-of-a-kind`, `escape-missing-req`, three runs each |
| 5 | The migration plan (`shipkit-workflows`) | tests-worth-having W5 | the migration probe, three runs |
| 6 | The commit skill (`shipkit-workflows`) | running-the-change, "The commit skill's stamp" | five commits on a fixture (REQ-15) |
| 7 | Setup and the Rails `verify` skill | running-the-change, "Waiting text for Sprint 35"; gate-as-software T9 | the `verify` skill, nine runs (REQ-14; the elixir three in S35-T5) |
| 8 | The flake outcomes of S35-T2 | numbers-as-data T10 | each its own commit: a grader corrected, a sentence changed, or a case deleted |

Groups 6 and 7 add text no baseline measures (a new stamp, a new skill): their "after" is read
against what the requirement asks, not against a before number.

## Decision: "Ran the change" comes from the commits' `Verified: ran` stamps, printed by `ship-check.sh`   (→ REQ-12)

**Context.** The plan says the report "gains a block 'Ran the change' with the script's line, in
observe mode" (`verifier-sprint-plan.md:1064-1065`) but no file says where the gate finds that
line. `verify-run.sh` prints its outcome and keeps no log. The commit skill's waiting text
(REQ-11) stamps a commit `Verified: ran (<the verify-run.sh line>)` when the change was run, and
git reads that as a trailer (`running-the-change/design.md`, "The commit skill's stamp"). Gate
steps 1, 2, 3, 7 and 8 are printed by `ship-check.sh`, and the ship skill pastes its blocks
(gate-as-software T7).

**Alternatives.**
1. `ship-check.sh` prints, under step 2's result line, `Ran the change:` and one line per commit
   on `<base>..HEAD` whose `Verified` trailer starts with `ran (`: `<short sha> <trailer value>`;
   or `Ran the change: no commit on this branch is stamped "Verified: ran".`
2. `verify-run.sh` appends each outcome line to a log under `$SHIPKIT_HOME`, and the gate reads
   the log.
3. The ship skill starts the application itself with the `verify` skill at gate time.

**Case for 1.** It joins two pieces the plan already builds: the stamp is written by the commit
that ran the change, and travels with the branch. A script prints it, so the model only pastes
it (the plan's V7). Under step 2, as step 1 carries its `evidence:` lines, the block is inside
what check 29 already compares line for line, so no new comparison is needed. It needs no model
and is tested free by extending smoke check 107.

**Case against 1.** A stamp is the committer's claim, not a run the gate saw: a commit can say
`ran` with no run behind it. The block quotes; it proves nothing, which is why it never changes
a result. A branch whose commits were not made through the commit skill shows nothing.

**Decision.** We chose 1. The `ship-check.sh` change and check 107's extension land before the
baselines, as a free build commit: the script is not a file a model reads until group 2 makes
the ship skill paste its blocks (rule 34).
**Falsifiability.** We would reverse this if the office_bestie run (REQ-21) shows a commit
stamped `Verified: ran` whose `verify-run.sh` line is not in that step's kept output.
**Fired-if.** manual

## Decision: the four test-backed requirements extend existing smoke checks   (→ REQ-9, REQ-10, REQ-11, REQ-12)

**Context.** Each new smoke check needs a line in `registry()`, a row in
`docs/design/trim-audit-checks.md` (check 133), and costs suite time. Checks that already read
the same files exist: 130 (`verify-skills`) installs each overlay's `verify` skill with and
without `--with-skills`; 67 (`skills-flag`) and 69 (`skills-cut`) hold the Rails count at 4; 131
(`commit-gate`) reads the `Verified:` stamp; 107 (`ship-check`) runs `ship-check.sh` on a
fixture.

**Alternatives.**
1. Extend them: 130 gains `vk_one rails` with check 67's arguments; 67 and 69 assert 5 and
   `ships 5 skills`; 131 gains a text-only line that `commit/SKILL.md` names the five forms; 107
   gains a fixture commit stamped `Verified: ran (…)` and one with none.
2. Four new checks, 134 to 137.

**Case for 1.** Each requirement is read where its neighbours are, with the fixture already
built. No new row, no new registry line, no change to `MODEL_CHECKS` or check 97's counts. Each
extended check gains a `Cites: sixth-run/REQ-N` line.

**Case against 1.** A check that fails now names more than one requirement, so its failure
message must say which part failed (each `vk_fail`, `sc_fail` and `sk_fail` piece is labelled
already). The trim-audit rows for 67, 69, 107, 130 and 131 must name the added requirement.

**Decision.** We chose 1. The extension of 130, 67 and 69 lands in the commit that adds the Rails
skill and setup's count (group 7); 131's in the commit skill's commit (group 6); 107's in the
build commit of the first record. Each is shown failing before its text goes in.
**Falsifiability.** We would reverse this if any of checks 67, 69, 107, 130 or 131 passes 120
lines between its header and the next one.
**Fired-if.** manual <!-- the check's span is read by eye at the release prune -->

## Decision: the `verify` skill runs on the two clones and the static fixture, not on generated apps   (→ REQ-14, REQ-16, REQ-20)

**Context.** The plan asks for three runs per stack "on each of the three stacks' fixtures"
(S35-T3 group 7). The repository has a static fixture (check 128) and none for Phoenix or Rails.
On this Mac, read 2026-11-21: `mix archive` lists no archive, so `mix phx.new` cannot run without
installing `phx_new` into the Elixir install the other window shares; Ruby 4.0.6 has rails 8.1.4,
puma and sqlite3 installed.

**Alternatives.**
1. Static on check 128's fixture; Rails on the DevConnect clone; Elixir on the office_bestie
   clone, inside S35-T5.
2. Generate a Phoenix app and a Rails app in scratch folders, installing what is missing.
3. Run the elixir and rails skills on no app and record them "not shown".

**Case for 1.** Both clones are real applications, which is what the plan wanted the start lines
read on (V19). Nothing is installed into a shared toolchain (§5 line 7). The Rails runs answer
the intake's question 4 and REQ-16 in the same sessions.

**Case against 1.** The elixir runs wait until S35-T5, after the full suite (S35-T4), so a fault
in the elixir skill's text is found last. A real app can fail for its own reasons, and the
record must say which reason it was.

**Decision.** We chose 1. REQ-14 and REQ-16 were amended at this gate to say so.
**Falsifiability.** We would reverse this if the DevConnect clone fails to answer `RAN` in two of
its three runs for a reason outside the skill's text, read from the kept output.
**Fired-if.** manual

## Decision: DevConnect gets Ruby from the run's `PATH`, and its gems only from inside the clone   (→ REQ-16, REQ-17)

**Context.** DevConnect pins Ruby 4.0.6 (`.ruby-version`); mise's global Ruby is 4.0.10, and the
project selects 4.0.6 through its own `bin/with-ruby`, which puts
`~/.local/share/mise/installs/ruby/4.0.6/bin` first on `PATH`. A `bundle install` with no
`BUNDLE_PATH` writes into that Ruby's gem folder, which `~/code/test` also uses. The skill's start
line (`running-the-change/design.md:425`) is `bin/rails server -b 127.0.0.1 -p "$PORT"`.
`config/database.yml:21` puts the test database at `storage/test.sqlite3` unless
`TEST_DATABASE_PATH` is set, which is inside the clone.

**Alternatives.**
1. The runner sets `PATH` with 4.0.6's `bin` first on each command of the run, as
   `bin/with-ruby` does; no prompt names Ruby, mise or `bin/with-ruby`. Before any session,
   `bundle check` runs in the clone; if it fails, `BUNDLE_PATH=vendor/bundle` inside the clone is
   set for that clone, and the run stops for the owner's word before fetching.
2. The Rails skill's start line becomes `mise exec -- bin/rails server …`.
3. The prompt tells the model to use `bin/with-ruby`.

**Case for 1.** The skill's text stays what every Rails app needs. The shared Ruby's gem folder
is written only if `bundle check` says a gem is missing and the owner says go, and then into the
clone. The test database needs no setting.

**Case against 1.** A user whose Ruby is not on `PATH` sees the skill fail; this run cannot show
that, since its runner fixes `PATH`. The record says so.

**Decision.** We chose 1.
**Falsifiability.** We would reverse this if `bundle check` in the clone fails, since then the
run depends on a fetch the skill cannot make.
**Fired-if.** manual

## Decision: the prune pass comes first, before the baselines   (→ REQ-2)

**Context.** From 5.4.0 every release makes a prune pass "before its paid runs"
(`verifier-sprint-plan.md:168-172`). Sprint 35's first paid run is S35-T2.

**Alternatives.**
1. In S35-T1, before any paid run.
2. Just before the release run in S35-T-REL.

**Case for 1.** A case cut before T2 costs nothing in T2, T3, T4 or the release. It is what the
plan's words say.

**Case against 1.** The pass reads "the last release in which it failed on a real defect"
before this sprint's own runs, so a check that fails for the first time in T4 is not in its
reading. The release run still reads it.

**Decision.** We chose 1.
**Falsifiability.** We would reverse this if the release's prune list, read again at S35-T-REL,
holds a candidate the T1 pass did not.
**Fired-if.** manual

## Waiting text written here

**`ship-check.sh`, step 2** (REQ-12, first record), after the result line, in `evidence.md`:

```
Ran the change:
<short sha> ran (<the verify-run.sh line>)
```

one line per commit on `<base>..HEAD` whose `Verified` trailer starts with `ran (`, read with
`git log --format='%h %(trailers:key=Verified,valueonly)' <base>..HEAD`; with none:
`Ran the change: no commit on this branch is stamped "Verified: ran".` The script's header
comment, "Step 2", gains one sentence: "Then `Ran the change:` and each commit stamped
`Verified: ran`; it never changes the result."

**`skills/ship/reference.md`, group 2:** under `### 2. Tests` in the template, after the output
line: `Ran the change: <each line ship-check.sh printed, or its "no commit" line>`.

**The Rails `verify` skill, setup's count and table, smoke checks 67 and 69:** as
`running-the-change/design.md` "Waiting text for Sprint 35" gives them, unchanged.

**The commit skill's `Verified:` paragraph:** as `running-the-change/design.md` gives it,
unchanged.

## Data / interface changes

- `ship-check.sh`: step 2's block in `evidence.md` gains the `Ran the change:` lines (REQ-12).
  The one-line-per-step output on stdout does not change, so `briefing.sh` and check 107's
  existing assertions read it as before.
- Rails overlay: a fifth skill, `verify`, installed only with `--with-skills` (REQ-9).
- New records: `docs/design/eval-results-5.4.md`, `docs/design/field-notes-5.4.md`.
