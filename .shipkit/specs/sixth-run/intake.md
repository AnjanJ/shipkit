# Intake: sixth-run (Sprint 35: switch on, measure, release 5.4.0)

> Intake taken on 2026-11-21.

## Request
Sprint 35 of `docs/plans/verifier-sprint-plan.md` (lines 1133-1264), the plan's only paid sprint:
put the waiting text in group by group with a before and after number beside each, run the full
smoke suite once, run the loop on a clone of the owner's project without disturbing it, and ship
one release, 5.4.0. In the owner's words (2026-11-21): "go, agree with your suggestions for 1 to
3 - for rails app we have a test app somewhere we built it last time which was a blogger app for
devs".

## Serves goal
None. `.shipkit/product.md` does not exist (looked for at that path); the goal comes from the
plan's own goal line, `docs/plans/verifier-sprint-plan.md:1135`.

## Conflicts found
None. Searched:
- Non-goals: there is no `.shipkit/product.md`. The plan's §6 ("What this plan does not do",
  line 1265) is consistent with this sprint; its first line (no paid run before Sprint 35) is the
  reason this sprint holds every paid step.
- Open specs: six are open (`gate-as-software`, `honest-evidence`, `misses-to-checks`,
  `numbers-as-data`, `running-the-change`, `tests-worth-having`). Each has tasks left that were
  waiting for this sprint. This sprint finishes them; it does not overlap them.
- Decisions: `.shipkit/decisions/0001` to `0008` and the 51 `## Decision:` blocks in the six open
  specs' `design.md`. `0007` (a change does not judge itself) is followed by the plan: the release
  gates are judged by `v5.3.0` through `scripts/judge.sh` (S35-T-REL subtask 2). `0004` (overlay
  skills install on a flag) is followed: setup runs `--with-skills` so the `verify` skill installs.

## Answers
1. **Budget and stop points?** As the plan says: about $56 to $78 (an estimate), each paid task
   on its own yes, and a hard stop after S35-T2's baselines table for the owner to read before
   any text goes in (`verifier-sprint-plan.md:1164-1167`).
2. **Order of the paid runs?** As the plan says: T1, T2, T3, T4, T5, then the release, so that a
   bad early result stops the spending after it (`verifier-sprint-plan.md:1138-1139`).
3. **When does the office_bestie clone start?** At a time the owner picks, on their word, when
   S35-T5 is reached (§5 line 9, `verifier-sprint-plan.md:341`).
4. **Is there a real Rails app?** Yes: "DevConnect" at `~/code/test` (found by its Gemfile; the
   owner's "blogger app for devs"). Read without writing (`GIT_OPTIONAL_LOCKS=0`): Rails 8.1.4,
   Ruby 4.0.6 (installed under mise), SQLite, RSpec plus Minitest, no git remote, clean tree,
   last commit `f179870` on 2026-11-04. `config/puma.rb:32` reads `PORT`; `config/database.yml:21`
   lets `TEST_DATABASE_PATH` move the test database.

## Assumptions made
- The Rails app gets the same protections as office_bestie under §5, adapted: a
  `git clone --no-hardlinks` into `~/.cache/shipkit-rails-run-7`, never `~/code/test` itself;
  nothing written in the live checkout; `bundle` installs into the clone; the test environment
  with `TEST_DATABASE_PATH` inside the clone; a free port from `verify-run.sh`; Ruby 4.0.6 as
  installed, nothing installed if missing; the clone removed on the owner's yes.
- Its use is small: the Rails `verify` skill's start line (`running-the-change/design.md:423-426`,
  `bin/rails server -b 127.0.0.1 -p "$PORT"`, `RAILS_ENV=test`) is read once on the clone, beside
  the three fixture runs per stack in S35-T3 group 7. It is not a second nine-step run like T5's.
  Cost: one `verify` run on `sonnet`, inside the plan's budget.
- The spec's slug is `sixth-run`, as S35-T0 names it (`verifier-sprint-plan.md:1142`).
- Before either clone, the owner's standing check for phased-out repositories is made (global
  instruction; §5 line 1). Both sources are local paths with no remote to Codeberg.
- By rule 27 no requirement names its own gate's `READY` or anything after it.

## Out of scope
- Fixing anything the office_bestie or DevConnect runs find: each finding becomes a `ROADMAP.md`
  line with its file and section (S35-T5 subtask 7).
- Making eval cases name their requirement as `<slug>/REQ-N` in `case.yaml` (61 of 78 do not):
  a ROADMAP line in S35-T6, not this sprint.
- Testing `set -m` under `dash` on Linux: stays in "Not verified".
- Updating the installed plugin cache: V24's last item, on its own yes, after the tag.
