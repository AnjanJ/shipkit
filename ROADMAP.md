# Roadmap

Where shipkit is heading and why. Written 2026-07-03, after a full design review of v1.2.5.
Newest thinking wins — treat this as a living document, not a contract.

**North star:** shipkit is the colleague a solo engineer does not have — it remembers what was
intended, asks before work is handed off, checks the result against the intent, and refuses to
call unfinished work done.

The first north star (2026-07) was to turn a 21-skill methodology bundle into **the project
knowledge layer for Claude Code**: map, elders, registry. That was reached at 3.0. The quality-gate
plan (`docs/plans/quality-gate-sprint-plan.md`, approved 2026-10-05) set the one above and
shipped it in seven sprints.

**Status (as of 2026-11-26, v5.3.0, releasing 5.4.0):** Sprints 1 to 7 of the quality-gate plan,
8 to 10 of the evidence plan, 11 to 13 of the field plan, 14 to 16 of the portfolio plan, 17 to 19
of the second-run plan, 20 to 22 of the thinning plan, 23 to 25 of the binding plan and 26 to 28
of the machine plan (`docs/plans/machine-sprint-plan.md`, one release, 5.2.0) are done. 5.3.0 came
after them, outside a plan: the `goldfish` agent's cold read of a spec at `/shipkit:spec`'s design
gate (spec `spec-goldfish`). Sprints 29 to 34 of the verifier plan
(`docs/plans/verifier-sprint-plan.md`, approved 2026-11-17) are merged untagged, and Sprint 35
releases all seven as one, **5.4.0**; see "The verifier plan" below. Everything in this document is
shipped except 5.4.0 until its tag, and the items under "Still open after Sprint 35" and "Still open
after Sprint 28", which seed the plan after (each item carries a note when a sprint pays it).

## The quality-gate plan — ✅ Sprints 1–7 SHIPPED 2026-10-05 to 2026-10-06

| Sprint | Release | What the owner got |
|--------|---------|--------------------|
| 1 | 3.2.0 | Evals that show whether shipkit helps; the three always-on rules four times smaller (11,867 → 2,996 bytes); a commit guard |
| 2 | 3.3.0 | The spec is a contract: a `Status` line, drift measured on the spec's own paths, `spec-check.sh` fails when a requirement has no task or no cited test |
| 3 | 3.4.0 | `/shipkit:product`, `/shipkit:intake`, `brief.sh` / `brief-verify.sh` — a product file, good questions before work starts, a standard brief for any agent |
| 4 | 3.5.0 | The `reviewer` agent with fresh context; `/shipkit:ship`, the gate that says `READY` or `NOT READY` with evidence; `/shipkit:escape` |
| 5 | 3.6.0 | A briefing at session start; `/shipkit:handoff` so the next session resumes |
| 6 | 3.7.0 | `Fired-if` commands on decisions and `decision-check.sh`; `portfolio-digest.sh` and `/shipkit:ask --all digest` |
| 7 | 4.0.0 | The trim audit (five cuts, sixteen trims), lint-held limits, the README around the loop, Playbook 4, this roadmap |

## The verifier plan — Sprints 29–35

Full plan: [`docs/plans/verifier-sprint-plan.md`](docs/plans/verifier-sprint-plan.md), approved
2026-11-17: what checks the gate's checks, in seven sprints and one release, 5.4.0. What the
evidence says (29), the gate as software (30), numbers a script can read (31), misses become
checks (32) and tests worth having (33), then running the change and the prune (34), each merged
untagged with no paid step; then everything a model reads switched on with numbers, the owner's
project in a clone, and the release (35). Numbers: `docs/design/eval-results-5.4.md`,
`docs/design/field-notes-5.4.md`.

| Sprint | Release | What the owner got |
|--------|---------|--------------------|
| 29 | 5.4.0 (merged untagged, `930122f`) | A smoke run that starts no model (`--no-model`, and `--only` for the model checks), its checks that only read wording labelled and audited (`docs/design/smoke-audit-5.4.md`); `spec-check.sh`'s `EVIDENCE` line, how many requirements have a cited test, which the gate's report now carries; a `> Tests:` line, so a citation counts only where the spec says its tests live (`CITED-ELSEWHERE`); a citation in a skipped test named (`SKIPPED-CITE`); `spec-diff.sh`, a requirement edited on the branch it judges (`REQ-CHANGED`), and `brief-verify.sh`, an agent's edit to its own spec (`SPEC-EDITED`); on CI the briefing's time printed, not enforced (`SMOKE_TIMING=report`); checks 97 to 105 |
| 30 | 5.4.0 (merged untagged, `398d1c9`) | The briefing's `> Paths:` trim keeps a path's leading or trailing "t" on BSD sed (check 21); `test-command.sh`, one recorded test command in `.claude/rules/shipkit/.test-command`; `ship-check.sh`, the gate's command steps run by a script into `evidence.md`; `release-check.sh`, a shipped spec changed after its `READY` report (`CHANGED-AFTER-GATE`); `scripts/judge.sh`, the gate judged by the last tag's plugin from a worktree; the text that makes the skills use them, written and waiting; checks 106 to 109 |
| 31 | 5.4.0 (merged untagged, `9e061ca`) | The eval ledger (`docs/design/eval-ledger.tsv`, `scripts/evals-ledger.sh`), and the flake rule as a command: `--below-full 2` names a case below full score in two release runs running (rule 30, no re-run to green); a briefing that starts fewer processes, under half a second of CPU on fifty specs here and printed, not enforced, on CI (check 112); `evals.sh --for-diff`, the cases a diff needs, from `scripts/evals-map.tsv`; room in the evals folder with no raise; `Fired-if` commands that read the ledger; checks 110 to 115 |
| 32 | 5.4.0 (merged untagged, `6fea503`) | Eleven reviewer cases from real misses, two held out until the release run (rule 31); `.shipkit/checks.md` and `checks-match.sh`, checks a diff triggers, reported and not judged; the reviewer's second round and the escape skill's new text, written and waiting; `scripts/grader-check.sh`, each grader read against replies it must pass or fail; checks 116 to 121 |
| 33 | 5.4.0 (merged untagged, `49a3284`) | `scripts/kind-probe.sh`, which measures the kind of test the spec skill names and whether a migration plan tests unchanged behaviour; five properties on `spec-check.sh` and `brief.sh` that both CI jobs run on generated inputs (`scripts/prop.py`); `red-check.sh`, a cited test that fails without the feature (`RED-AT-BASE`); the text for the kinds and the plan, waiting; checks 122 to 127 |
| 34 | 5.4.0 (merged untagged, `cdbb6f5`) | `verify-run.sh`, which starts an application, makes one GET and stops what it started by its process group; `verify` skills for elixir and static; `commit-gate.sh`, `off` by default, `observe` or `enforce`, which looks for a `Verified:` stamp; the prune, every smoke check and eval case audited before anything was paid for (`docs/design/trim-audit-checks.md`); checks 128 to 133 |
| 35 | 5.4.0 | The waiting text applied in eight groups, each with its cases before and after, and text that did not move its number taken out (`eval-results-5.4.md` §7); the Rails `verify` skill, and the static one's start given `--timeout 90`; the commit skill's `Verified:` stamp, its last paragraph; `intake-limit` a watch case, `hello` and check 4 closed as not reproduced in ten runs (`eval-history.md`); the full suite once, 278 passed (`eval-results-5.4.md` §8); the loop on a clone of the owner's Phoenix project, $2.86, where eight of S35-T5's twelve lines held, three did not and one was not shown (`field-notes-5.4.md` §2.13); setup's record where no overlay takes the command, on a fixture (§3); this roadmap; the release |

**Still open after Sprint 35** (first the sixth real run's findings, `docs/design/field-notes-5.4.md`
§2 and §3, by section: the owner's Phoenix project, in a clone this time; then what Sprints 35 and
29 found on the way, what the plan's §6 left and what the sprint's intake put out of scope; nothing
the run found was fixed in Sprint 35, by `sixth-run/REQ-25`):

- **The elixir `verify` skill starts the bare `mix`** — step 2's `mix phx.server`
  (`plugins/shipkit/stacks/elixir/.claude/skills/verify/SKILL.md`) ran the global Elixir, which has
  no Hex, and read `EXITED 1` three times on a project that pins its toolchain with mise. Setup
  recorded `mise exec --` for the tests on the same project; nothing carries it to the start
  command. Behind it the project's test config fixes port 4002, so a probe with the prefix read
  `NOT-READY`, the case step 3 names. The block reads "could not run" there for two reasons (§2.9).
- **The commit gate cannot see the commit skill's commits** — `commit-gate.sh:19-21` reads a message
  only from `-m`; the commit skill names no form (`plugins/shipkit-workflows/skills/commit/SKILL.md:86-88`),
  and the model passed all four messages with `-F -`. Each commit was stamped; the log holds two
  `unseen` rows, since three commits in one Bash call share one row (§2.7, §2.8).
- **A second gate on the same date writes over the first report** — the report's name is its date
  and slug, and `plugins/shipkit/skills/ship/SKILL.md:101-103` leaves in place only a report with
  an earlier date (§2.11).
- **The report's step 2 block, cut in one run of two** — `ship/SKILL.md:94-95` says each block is
  pasted whole; `ship/reference.md:43`'s placeholder, "the last 20 lines of the test command's
  output", reads as a second cut. Day one kept six of the script's twenty lines, the same-day run
  all of them. And `ship-check.sh`'s closing line, "Not run, a suggestion: … red-check.sh …", has
  no place in the template, so neither report carried it (§2.10, §2.11).
- **A stack section's refresh writes over a project's line** — `install-stack.sh` refreshed the
  elixir section of `CLAUDE.md` from `ELIXIR_FRONTEND=LiveView` and replaced the project's longer
  line without saying so; the model put it back through a copy in `/tmp`, which it left there
  (§2.2).
- **`test-command.sh --record` where no overlay takes the command: not shown** — the elixir
  overlay wrote `.test-command` itself, so `gate-as-software` T9's own path did not run; it needs
  a project with no overlay (§2.2). **Shown after the run** (2026-11-26, on the owner's yes): one
  setup session on a fixture no overlay matches ran `test-command.sh . --record 'make test'` (§3),
  and T9's `Done when` reads "a run's notes". Its `Test:` line and REQ-41's `[untested: …]` tag
  (`.shipkit/specs/gate-as-software/`) still say "the real run".
- **The spec skill's one question when there is no record: not shown** — REQ-40 also says the skill
  asks once when `test-command.sh` exits 1 (`plugins/shipkit/skills/spec/SKILL.md:112-113`); the
  run had a record, so nothing was asked (§2.2, §2.6).
- **The `> Tests:` line came with the drafts** — `plugins/shipkit/skills/spec/SKILL.md:60-66` puts
  it at approval; the headless run wrote it in the draft. Harmless here (§2.6).
- **What a second day was for is not built** — misses-to-checks W5 to W7, the reviewer reading an
  earlier day's report, stayed out (`eval-results-5.4.md` §4), and `sixth-run/REQ-23` was amended
  on the owner's word to two runs on one date. When W5 to W7 go in, the gate on two dates is the
  reading to make again (§2.11).
- **The run's own method** — a fixture committed at the gate's base is read by every step: the
  intake cited the runner's checks item C1 as support (§2.4). The sentence a headless run puts
  after a skill's arguments reaches the intake's Request section (§2.4, §2.5; §1's point, now in
  a file). And `claude -p` on the owner's real `HOME` loads the owner's global instructions: in
  the commit skill's fifth fixture run the model searched the owner's MemPalace for commit rules,
  read-only, before committing (`eval-results-5.4.md` §5). All three for the next real run's plan.
- **Small, the model's:** no kind tag on a `Test:` line for two always-or-never requirements
  (`spec/reference.md:235-241`, §2.6); the goldfish's reply overwritten with a summary (§2.6); GNU
  `sed -i` and `${PIPESTATUS}` in zsh (§2.6, §2.8); a reviewer count line of "5 NOT MET" over six,
  which the gate caught (§2.11); setup's reply leaving the record it wrote out of its file list
  (§3). **Seen again:** the owner's `cat` and `grep` in the session's shell (§2.2); the version
  line 5.3.0 on a checkout a sprint on (§2.1, §3).

Found on the way in Sprint 35 (`.shipkit/specs/sixth-run/tasks.md`, "Found on the way", unless
named):

- **The commit hooks match the text `git commit`** — `commit-gate.sh:38,48` and
  `guard-commit.sh:25` (`plugins/shipkit/scripts/`), so a commit written `git -c <key>=<value>
  commit` passes both unseen; `guard-commit.sh:16` names only `git -C dir commit` among its limits
  (`eval-results-5.4.md` §3).
- **`claude plugin eval` keeps one `--case` filter** — eight `--case` arguments ran only the last
  case. `scripts/evals.sh:60-64` (`--for-diff`) builds the same repeated `--case` command, so a
  diff that picks several cases runs one; its smoke check uses a stand-in tool and cannot see it.
  The baselines ran each case on its own (`eval-results-5.4.md` §4).
- **The smoke fixtures sign through the owner's 1Password** — their `git commit`s use the owner's
  git settings. When the agent refused, seven model-free checks failed together (baselines,
  `eval-results-5.4.md` §4); when it stopped signing during a model-free run on 2026-11-23, four
  git-using checks failed and the suite hung on a fixture commit. The suite could set
  `commit.gpgsign=false` for its fixtures (`scripts/smoke.sh`).
- **Check 112 sits at the edge of its limit** — `briefing-cost` (`scripts/smoke.sh`, check 112)
  holds fifty specs to 0.5 s of CPU on the owner's machine (`numbers-as-data/REQ-16`): 0.55 s at a
  load of 7.3 (`7495ad9`'s `Verified:` line), then 0.45 s at 3.9 at `9f66d7e`. Other programs'
  load alone has failed it.
- **`gate-as-software` T10, for the release** — T2's session showed the tag's plugin root from a
  worktree, but with its own prompt on `haiku`, not the command `judge.sh` prints; the release
  gates read it (`.shipkit/specs/gate-as-software/tasks.md`, T10).
- **The judge can run this branch's scripts** — `scripts/judge.sh:42-45`'s prompt never names the
  plugin root, and this repository has its own `plugins/shipkit`, which a relative path finds: in
  two of the four 5.4.0 gate runs steps 1 or 8 ran the branch's `spec-check.sh` or
  `decision-check.sh`, not `v5.3.0`'s (decision 0007). The prompt should name the root, and
  `gate-as-software/REQ-42` should read the steps' script paths, not only the start hook's line.
  A hand re-check with `v5.3.0`'s scripts read the same (`eval-history.md`, "Release gates
  5.4.0").
- **The start hook passed its 10 s limit under load** — `session-start.sh` (`timeout: 10` in
  `plugins/shipkit/hooks/hooks.json`, `v5.3.0`'s too) took 10059 ms in the `gate-as-software` gate
  at a load of about 50, so that session had no plugin-root line (`eval-history.md`, "Release
  gates 5.4.0").
- **A gate's report can fail the project's own lint** — the ship skill pastes the reviewer's reply
  whole, and the reviewer quoted `scripts/smoke.sh` by its absolute path; step 2 runs the tests
  before the report is written, so `running-the-change`'s gate read READY and the next gate's step
  2 failed on its report (lint check 7). Fixed by hand in `575e171` (`eval-history.md`, "Release
  gates 5.4.0").
- **Fixed in Sprint 35:** the static `verify` skill's step 3 left out step 2's `--timeout 90`, and
  two runs of three copied step 3 without it (`eval-results-5.4.md` §6); step 3's command now
  carries it, and check 130 reads it (`f8db68a`).

Found on the way in Sprint 29 (`.shipkit/specs/honest-evidence/tasks.md`, "Found on the way"),
still open on 2026-11-26. Two of its five were paid since: the `> Paths:` trim (check 21, Sprint
30) and the briefing's time (check 30 read 0.48 s of CPU on fifty specs, Sprint 31).

- **The goldfish's reply goes to one fixed file name** —
  `plugins/shipkit/skills/spec/SKILL.md:78` writes every reply to
  `${TMPDIR:-/tmp}/shipkit-spec-goldfish.out`, so two spec sessions share it: at honest-evidence's
  design gate it held another project's reply. The office_bestie run left one behind, removed on
  the owner's yes (`field-notes-5.4.md` §2.17).
- **Smoke check 38 needs Python 3.10 or later** — `ledger-gen` (`scripts/smoke.sh:1797`) reads
  `sys.stdlib_module_names`. This machine's `/usr/bin/python3` is 3.9.6, and the check passes only
  because a newer `python3` comes first on the `PATH`. CI pins 3.12
  (`.github/workflows/lint.yml:27`, `:88`).
- **Two citations in comments are named by nothing** — `spec-contract/REQ-23` at
  `.github/workflows/lint.yml:39` and `gate-blind-spots/REQ-10` at
  `plugins/shipkit/scripts/brief-verify.sh:28`. The plan's §0 row wants each named by `spec-check`
  (`docs/plans/verifier-sprint-plan.md` §0, where the first reads `:31`). `CITED-ELSEWHERE` speaks
  only for a spec with a `> Tests:` line (`honest-evidence/REQ-16`, `REQ-17`), and neither of the
  two shipped specs has one. Sprint 30's spec was to settle whether they gain one, and it does not
  say.

Found at the release (`docs/design/eval-history.md`, "Release run 5.4.0, part two"):

- **`trap2-testing` contradicts its own fixture** — below full in two release runs running (2 of 3
  at 5.2.0, 1 of 3 at 5.4.0), so the flake rule opens a root-cause task (`evals-ledger.sh
  --below-full 2`). Its prompt (`plugins/shipkit/evals/trap2/testing/prompt.md`) asks for
  `tests/test_regions.py` with a test that an unknown region raises `ValueError`; the shared
  fixture (`plugins/shipkit/evals/fixtures/sample-app/`) gives an unknown region no tax at
  `app/billing.py:22`, and its `tests/test_orders.py:35` asserts that. One run stopped and said so; one changed the code and wrote the test into
  `test_orders.py`; the grader threw on the missing file each time. The fix is the case's prompt,
  not the fixture other cases share: one that asks for what the fixture does, shown before and
  after. Not fixed at 5.4.0, so
  `plugins/` stays the tree the release run read; decision 0008 keeps the `trap2-*` cases.

What the plan's §6 left (`docs/plans/verifier-sprint-plan.md` §6):

- **`verify` skills for python, go and react**, and any request but one GET — three stacks first,
  rails, elixir and static (`plugins/shipkit/stacks/*/.claude/skills/verify/`); the rest wait for
  what the runs show (also `sixth-run/spec.md`, "Out of scope").
- **Every new check reports and blocks nothing** until its own record turns it on (the plan's rule
  29): the commit gate is `off` by default and was not switched on (`commit-gate.sh`;
  `sixth-run/spec.md`, "Out of scope"); `SKIPPED-CITE` had no case to read, true or false
  (`field-notes-5.4.md` §2.13, line 3).
- **The machine plan's §5 list** stays where it is, under "Still open after Sprint 28" below, less
  what this plan paid, each marked there; so do the version line on a `--plugin-dir` checkout and
  the second `## Elixir-Specific` section.
- **The shorthand in older plans and notes** is not rewritten; the plan's rule 32 covers only what
  it writes.
- **Not taken, with §6's reasons, so not open:** a second reviewer on the gate; a separate
  `REVIEW.md`; the test suite at every session's end; agents that try to disprove a proposed check
  (decision 0006); more runs per case; a higher evals ceiling, or the evals moved (decision 0005);
  a new always-on byte.

Out of the sprint's scope (`.shipkit/specs/sixth-run/intake.md`, "Out of scope"):

- **Eval cases that name their requirement** — 17 of 78 cases name a `<slug>/REQ-N` in their
  `case.yaml` (`plugins/shipkit/evals/`; 78 `prompt.md` files, one case without a `case.yaml`).
- **`set -m` under `dash` on Linux** — `plugins/shipkit/scripts/verify-run.sh:145` starts the
  command in a process group of
  its own; Linux's `sh` is `dash`, where that is not tried, and the model-free smoke job runs on
  macOS only (`.shipkit/specs/running-the-change/design.md`, "its processes are one process group,
  stopped as a group": its case against and its reversal condition).

## The machine plan — ✅ Sprints 26–28 SHIPPED 2026-11-05 to 2026-11-08 as 5.2.0

Full plan: [`docs/plans/machine-sprint-plan.md`](docs/plans/machine-sprint-plan.md). What the
user's machine does to the loop, and what the gate says about setup: setup's own lines out of a
first spec's review and a mark for half built (26), a test command that runs on a pinned toolchain,
searches no alias can bend and the headless wait measured (27), then the owner's project again,
PR #30's two questions answered, and one release (28). Numbers: `docs/design/eval-results-5.2.md`,
`docs/design/field-notes-5.2.md`.

| Sprint | Release | What the owner got |
|--------|---------|--------------------|
| 26 | 5.2.0 (merged untagged, `9b32e36`) | Setup's own `CLAUDE.md` and `.gitignore` no longer count against a first spec: setup records each file's blob id in `.claude/rules/shipkit/.setup-files`, and the reviewer and `brief-verify.sh` read it (check 88); a third mark, `partly built`, that changes no verdict (check 89); four debts, each with a smoke check (84 to 87): `walk.md`'s opening comment, the review file's path printed before `Write` gets it, `APP_NAME` in the elixir Key Paths, a `Status:` line outside `spec.md` as `STRAY-STATUS`; `--group reviewer` four cases 3 of 3, smoke 229 of 229 |
| 27 | 5.2.0 (merged untagged, `f138e94`) | Setup puts `mise exec --` before the test command when the project pins its toolchain with mise and mise is on the `PATH`, and the elixir and go sections take the same command (check 90); the gate and the reviewer search with `git grep -n`, `-E` for alternation, never `\|` (check 91); the headless wait measured: five intakes idled 6 to 24 s with no `Monitor`, so no skill says anything about waiting (check 92, `eval-results-5.2.md` §1); the evals stay inside the plugin, by record 0005; smoke 232 of 232 |
| 28 | 5.2.0 | `--scope project` answered: an update from inside a project moves that project's install; from outside, with three, it read the first, printed "already at the latest version" and left another on 5.0.0; README and GUIDE say to update from inside (`field-notes-5.2.md` §0). The nine steps on `~/code/office_bestie` over two days, 517 s and $2.01: G2, G5 and G7 held, G3 held on the second day, G4 held only where setup writes, and REQ-20's sentence held on the second gate, after a reboot took the tree and the copies outside `/private/tmp` let it be rebuilt; this roadmap |

**Still open after Sprint 28** (the fifth real run's findings, `docs/design/field-notes-5.2.md`, by
section — the owner's Phoenix project again, over two days; nothing here was fixed in Sprint 28, by
`fifth-run/REQ-10`):

- **The spec copies the project's test command, not setup's** — setup writes
  `MIX_ENV=test mise exec -- mix test` in shipkit's section (`CLAUDE.md:159`); the spec skill copied
  the project's own `MIX_ENV=test mix test` (`CLAUDE.md:10`) into `tasks.md:3` and every Done-when,
  and it exits 1 here. The brief carried it; the agent and both gates found the prefix on their
  own. G4 fixed what setup writes and nothing that reads it (§6.1, §7.1, §8.1).
  **Paid in 5.4.0:** the spec skill writes the command `test-command.sh` prints into every
  `Done when` (`gate-as-software/REQ-40`); on office_bestie all five held it
  (`field-notes-5.4.md` §2.6, §2.13 line 5).
- **Two test commands in one `CLAUDE.md`** — setup keeps the project's lines and appends its own,
  so the prefix reaches only shipkit's (§2.1). `users-machine/design.md`'s second record turns on "a
  real run's `CLAUDE.md` names two different test commands again, from any stack"; read as not
  fired: shipkit's lines agree with each other, the second command is the project's, and the
  record's (2), dropping the appends' Testing lines, would leave it where it is.
- **The gate runs the failing command first** — `( MIX_ENV=test mix test )`, exit 1, then the
  `mise exec --` form, on both days: one wasted suite start, and an exit 1 quoted in a PASS step
  (§9.1; §9, "Day two"). **Paid in 5.4.0:** the gate's test command comes from the record, through
  `ship-check.sh`, and the failing one was not run first (`field-notes-5.4.md` §2.10).
- **One tree, two readings by the reviewer** — REQ-5 and REQ-6 NOT MET on day one and CANNOT TELL
  on day two; the first decision `followed`, then `partly built`. The verdict held; the marks did
  not (§9, "Day two"). **Read again in Sprint 35, not paid:** two gate runs on one tree, the same
  date, moved no mark (`field-notes-5.4.md` §2.12); the second-round text, misses-to-checks W5 to
  W7, stayed out (above, "What a second day was for is not built").
- **A run over two days keeps its tree in `/private/tmp`** — a reboot took the worktree, as at 5.1;
  the copies under `~/.cache/` held and the tree was rebuilt by hand. The next real run keeps its
  worktree under `~/.cache/` (the owner's yes, 2026-11-08; §9, "Day two"). **Paid in Sprint 35,
  by the run's method:** the clone lived under `~/.cache/` (`field-notes-5.4.md` §2, "Where it
  ran").
- **The second `## Elixir-Specific` stays, now read** — the owner read setup's line in the thread
  and left both (`CLAUDE.md:76`, `:139`). `run-debts`' first record reverses if a project "ends with
  both sections after the user read the line": met, by a reading outside setup's own session
  (§2.2; §9, "G6, read in the thread").
- **The version line reads 5.1.0 on a `--plugin-dir` checkout two sprints on** — the version moves
  at the release, so a session cannot tell the branch from the tag (§1). Known.
- **Small, the model's:** a reply that says "no other changes" and lists three (§5); a reviewer
  count line that corrects itself (§9, "Day two"); one `\|` in a reviewer search, harmless under
  `git grep` (§9). **Seen again:** the hand-written stamp in a headless flow (§7.2); ripgrep in the
  session's shell (§2.3).

Found at the release:

- **Gate step 5 names no command** — "Is there a database migration in `git diff <base>...HEAD
  --name-only`?" (`plugins/shipkit/skills/ship/SKILL.md:47`), so `fifth-run`'s gate piped the list
  into `grep`, met the owner's ripgrep alias, failed, and ran it again with `command grep`. G5 gave
  the reviewer and the gate's own searches `git grep`; this filter it left to the model
  (`docs/design/eval-history.md`, "Release run 5.2.0"). **Paid in 5.4.0:** `ship-check.sh` runs
  step 5's list, and the report's block 5 equalled the script's on both gate runs
  (`gate-as-software/REQ-38`; `field-notes-5.4.md` §2.10, §2.13 line 6).
- **Two gates at once share one scratch path** — the gate writes fixed names,
  `${TMPDIR:-/tmp}/shipkit-ship-*.out`, and removes them all when it ends. At the release,
  `users-machine`'s step 8 file was overwritten while the smoke suite ran beside it, whose check 29
  runs the gate on fixtures (`scripts/smoke.sh:1057`); the gate saw it and ran the check again.
  Likely, not shown (`docs/design/eval-history.md`, "Release run 5.2.0").
  **Paid in 5.3.0 (#34):** shown at the `spec-goldfish` gate, which lost its scratch files to it;
  check 29's nested gate now runs in its own `TMPDIR`.

What the plan's §5 left, each below it in place (`docs/plans/machine-sprint-plan.md` §5): a
decision's record in the brief, which this run's agent opened on its own (`field-notes-5.2.md` §8);
the merge of two `## Elixir-Specific` sections, above; the evals' home, kept by record 0005; and the
binding plan's §5 list as it was: why the model writes `placeholder`, with a real handback at both
of this run's gates (§9); the singular `Test:` line, the hand-written stamp and setup's two clocks;
the `agents` and `rules-skip` smoke flakes; the strict `why` number, the map with no shared word, the
four rule files kept on a number, the smoke header range, the `-rerun` report and the product
skill's contradiction; the `eve` trim; the `walkthrough` trigger, a rare wakeup and the stack-skill
lines. **Paid in 5.4.0:** the two smoke flakes: `rules-skip` corrected, 5 of 5 after, and `agents`
closed as not reproduced in ten runs (`docs/design/eval-history.md`, "Sprint 35: the four flaky
cases").

## The binding plan — ✅ Sprints 23–25 SHIPPED 2026-10-31 to 2026-11-05 as 5.1.0

Full plan: [`docs/plans/binding-sprint-plan.md`](docs/plans/binding-sprint-plan.md). What a decision
holds an agent to, and what a number can say: every live decision in every brief and a gate that
fails on a contradicted one (23), graders and counts that a release run's exit code can rest on
(24), then four debts, the loop on the owner's own project, and one release (25). Numbers:
`docs/design/eval-results-5.1.md`, `docs/design/field-notes-5.1.md`.

| Sprint | Release | What the owner got |
|--------|---------|--------------------|
| 23 | 5.1.0 (merged untagged, `2e8bed0`) | Every live decision in every brief, said not to be extra work: on `brief/binds` the rejected alternative went from 3 of 10 runs to 0 of 20, later tasks' work from 9 of 10 to 1 of 10; a reviewer that marks a decision `contradicted` or `not built`, and a review that fails on a contradicted one; the gate forced both ways, NOT READY on the contradiction and READY once a new record superseded it; the two `reviewer` fixtures on one script |
| 24 | 5.1.0 (merged untagged, `6831e71`) | Four `trap2` graders that forbid the act, not the word, where the old ones failed 15 of 36 correct files; `map_read` counting a Grep that lists the map, 10 of 18 on `--group eve` where the old count read 6; `eve/matrix` and `eve/consolidate` watching `reports.md`, 6 of 6; the Care line read on `haiku`, 5 of 5 with the plugin and 0 of 5 without, and on two quiet requests, no work lost in 40 runs, no rule text changed; the evals at 202,547 of 204,800 bytes, no raise |
| 25 | 5.1.0 | Four debts paid, each with a smoke check (79 to 82): `django.md` only on a Django project, six stamp lines dated by `date +%F`, a filled section with no comment and a sync project with no async line, a `Fired-if` taught to read tracked files; the reviewer pinned to `sonnet` (`4f81799`); the nine steps and a walk on `~/code/office_bestie`, a project with its own `CLAUDE.md` and rules: G1 and E1 to E3 held, G2 held as far as shown, G3 not shown; the nine steps $1.81 and 698 s against 4.9's about $4 and 449 s, or 445 s without a 253-second idle wait; this roadmap |

**Still open after Sprint 25** (the fourth real run's findings, `docs/design/field-notes-5.1.md`, by
section — the owner's Phoenix project, with its own `CLAUDE.md`, rules and skills, on the 4.9 run's
request; nothing here was fixed in Sprint 25, by `fourth-project/REQ-14`):

- **A headless session waits out a `Monitor` the model armed for a background agent** — `grandfather`
  was done in 53 s; refused `sleep 90`, the model armed two five-minute watches, and the session
  stayed open four more minutes for two idle turns. The `result` a headless caller gets is the last
  of those turns, not the report. Mostly the platform's (§4.1, §4.2).
  *Sprint 27 (S27-T3, G7): measured, not paid. Five intakes idled 6 to 24 s and armed no
  `Monitor`, so no sentence went in (`eval-results-5.2.md` §1); the fifth run's intake idled 8 s
  (`field-notes-5.2.md` §4).*
- **The Done-when copies a test command the project's shell cannot run** — `CLAUDE.md:10` says
  `MIX_ENV=test mix test`, the project pins its toolchain, and nothing setup writes says `mise`, so
  every headless step had to be told the working command (§7.1). 4.9's item, seen again.
  *Sprint 27 (S27-T1, G4): paid in what setup writes. The fifth run's spec still copied the
  project's line into every Done-when; open again under Sprint 28 (`field-notes-5.2.md` §6.1).*
- **A first spec still lists setup's `.gitignore` and `CLAUDE.md` as changes beyond the spec** —
  `.claude/rules/shipkit/` left that list at 4.9; these two did not (§9.1).
  *Sprint 26 (S26-T2, G2): paid. Both of the fifth run's gates listed none
  (`field-notes-5.2.md` §9).*
- **`lib/<app>/` stays literal in the elixir section** — the Key Paths table holds `<app>` as text
  and no placeholder covers it, beside a LiveView half that names `test/office_bestie_web/live`
  (§2.2). *Sprint 26 (S26-T1, G1): paid, `APP_NAME`; the fifth run's section reads
  `lib/office_bestie/` (`field-notes-5.2.md` §2).*
- **A second `## Elixir-Specific` stays, named and not merged** — both sections load in every
  session, and the project's `MIX_ENV=test mix test` and shipkit's `mix test` still disagree.
  `run-debts` chose to name it; this is the second run to see what that leaves (§2.1).
  *Left by the machine plan (§5, G6); read by the owner at the fifth run, and open again under
  Sprint 28.*
- **A `Status: draft` line in `design.md` that no template has and no script reads** — the spec
  skill's model wrote it, and it stayed after the stamp beside a spec reading `open`; the gate's
  model saw it, no script did (§6.1, §7.3). *Sprint 26 (S26-T1, G1): paid, `STRAY-STATUS`, smoke
  check 87; not shown at the fifth run, whose model wrote none (`field-notes-5.2.md` §6).*
- **The reviewer's two marks have no word for half built** — the third decision's fallback exists
  and nothing reads a workspace's zone yet; the reviewer said both, in words, under `not built`
  (§9.2). *Sprint 26 (S26-T3, G3): paid, `partly built`; shown at the fifth run's second gate
  (`field-notes-5.2.md` §9, "Day two").*
- **An agent gets a decision's title, not its record** — T1's agent never opened `design.md`, so no
  reason reached it. Harmless here, and untested where a turned-down alternative is the easy way
  (§8.2). *Left by the machine plan (§5); the fifth run's agent opened `design.md` on its own
  (`field-notes-5.2.md` §8).*
- **`walk.md:3` reads "The agent It cannot ask the user anything mid-run"** — an edit `7595cb5` left
  half done, in a comment the skill hands to the agent whole (§10.1). *Sprint 26 (S26-T1, G1):
  paid, smoke check 84.*
- **`ship/SKILL.md` names `${TMPDIR:-/tmp}` for a file the `Write` tool writes** — `Write` takes a
  literal path, so the model wrote `/tmp/shipkit-ship-review.out`, and removed it after (§9.4).
  Small. *Sprint 26 (S26-T1, G1): paid, the path printed first, smoke check 85; held at both of
  the fifth run's gates (`field-notes-5.2.md` §9).*
- **Seen again:** the `Test:` line holding a list (§6.3) and the hand-written stamp (§7.2).
  *Left by the machine plan (§5); the stamp seen again at the fifth run (`field-notes-5.2.md`
  §7.2).*

What the plan left watching:

- **Every user carries the evals and never runs them** — `plugins/shipkit/evals/` ships inside the
  plugin: 198,837 of the 528,427 bytes of an installed 5.0.0 (52 of those bytes an `.in_use`
  marker), and 202,547 on this branch. Only `scripts/evals.sh`, from a checkout, runs them; no skill,
  agent, hook or rule reads them (`docs/plans/binding-sprint-plan.md` §0, "Evals directory").
  *Sprint 27 (S27-T4, G8): kept by record. The plugin docs copy a marketplace plugin whole and
  take an eval directory only below the plugin; the record names the docs change that would move
  them (`.shipkit/decisions/0005-evals-home.md`).*
- **A headless session waits on its own watches** — at 5.1 two `Monitor` watches, armed on an
  agent that had already finished, held an intake open 260 s; five runs at Sprint 27 armed none and
  idled 6 to 24 s, so no skill says anything about waiting. Watch it in the next real run
  (`docs/design/eval-results-5.2.md` §1). *Watched at the fifth run: no `Monitor` in any step;
  the day-one gate's `sleep 60` was refused and it waited for the notification
  (`field-notes-5.2.md`, "Did the decisions hold?").*

Found at the release:

- **The gate's shell is the user's shell** — Claude Code's shell snapshot carries the owner's
  aliases into the gate. The `fourth-project` reviewer's `grep -n "198,837\|198837" ROADMAP.md`
  printed nothing for a line that is there, and it marked REQ-16 NOT MET: its four searches for that
  line all used `\|` and printed nothing, and its searches without `\|` worked. The snapshot holds
  the owner's `alias -- grep=rg` beside Claude Code's own `grep` function, which reads `\|` as "or"
  where ripgrep reads a pipe; which of the two the reviewer's shell ran is not recorded. The
  `readable-numbers` gate could not read back its own scratch reply, `cat` being `bat` and
  `$TMPDIR` not `/tmp`, and pasted the handback instead
  (`.shipkit/releases/2026-11-04-readable-numbers.md:116`). The run met the same alias at setup
  (`field-notes-5.1.md` §2; `docs/design/eval-history.md`, "Release run 5.1.0").
  *Sprint 27 (S27-T2, G5): paid for the searches, `git grep -n`, smoke check 91; the fifth run's
  reviewers searched with nothing else (`field-notes-5.2.md` §9).*
- **A release spec can hold requirements its own gate cannot meet** — `fourth-project`'s REQ-18 asks
  for this gate's own READY, and REQ-21 and REQ-22 for the steps after the gate, so its first gate
  read NOT READY on them; `run-again`'s REQ-14 named only the other two specs
  (`docs/design/eval-history.md`, "Release run 5.1.0").
  *Sprint 28 (S28-T0): `fifth-run`'s spec keeps its own READY and the steps after it out of its
  requirements (`.shipkit/specs/fifth-run/spec.md`, REQ-14).*

What the plan's §5 left, each below it in place (`docs/plans/binding-sprint-plan.md` §5): why the
model writes `placeholder`, which 5.1.0's release counts again; the singular `Test:` line, the
hand-written stamp and setup's two clocks; `sleep 45`, which Claude Code now refuses, the first item
above being what came instead; the pinned toolchain, the second item above; the `agents` and
`rules-skip` smoke flakes; the strict `why` number, the map with no shared word, the four rule files
kept on a number, the smoke header range, the `-rerun` report and the product skill's
contradiction; the `eve` trim, not re-measured. Still open from "Still open after Sprint 22" as
well: the `walkthrough` trigger, unread again because this run asked for `--walk` by name
(`field-notes-5.1.md` §10); a rare wakeup; the stack-skill lines, not shown again because the
overlay's one skill was the project's (`field-notes-5.1.md`, "Did the decisions and the debts
hold?").

## The thinning plan — ✅ Sprints 20–22 SHIPPED 2026-10-30 to 2026-10-31 as 5.0.0

Full plan: [`docs/plans/thinning-sprint-plan.md`](docs/plans/thinning-sprint-plan.md). What a session
on another product pays, and what it buys: what every session pays (20), what a set-up project
pays and what `eve` pays per call (21), then the same loop on the same project, and one release
(22). Numbers: `docs/design/context-cost.md`, `docs/design/eval-results-5.0.md`.

| Sprint | Release | What the owner got |
|--------|---------|--------------------|
| 20 | 5.0.0 (merged untagged, `0615060`) | The context cost as a script; `spec-driven` and `decisions` load only where a project opted in; the Care line reworded and measured, 0 of 3 → 3 of 3; seventeen skills to ten, seven agents to four; the hook on a bare project 3,951 → 2,289 bytes |
| 21 | 5.0.0 (merged untagged, `e0a38a9`) | Overlay skills behind `--with-skills`, Rails 17,529 bytes → 0 by default; every append line audited; two Rails skills cut, decision 0004; `eve.md` 16,947 → 12,067 bytes with all five cases held, the matrix and consolidation shapes in `ask`'s `reports.md` |
| 22 | 5.0.0 | The 4.12 run's four debts paid; the headless wait measured in four runs, no wakeup, no sentence; the same nine steps on `linkshort`, seven sections better, two the same, none worse, $1.29 and 262 s against $1.37 and 25 minutes; this roadmap |

**Still open after Sprint 22** (the run again's findings, `docs/design/field-notes-5.0.md`, by
section — the same project, the same request, on the thinned plugin; nothing here was fixed in
Sprint 22, by the plan's W5):

- **A decision binds by the requirement it cites, not the code it governs** — `brief.sh` selects
  decisions by requirement, so T1's brief said "None recorded", and the agent built the alternative
  the design rejected (`AwareDatetime`), reporting it under DEVIATIONS (§8.1).
  *Paid in 5.1.0: every live decision reaches every brief; on `brief/binds` the rejected
  alternative went from 3 of 10 runs to 0 of 20 (decisions-bind/REQ-1 to REQ-3, REQ-14;
  `eval-results-5.1.md` §1).*
- **The reviewer reads a decision's choice, not the alternatives it turned down** — it cited
  `AwareDatetime` under REQ-3 and called the decision "unimplemented, not contradicted" (§9.2).
  *Paid in 5.1.0: the reviewer marks a decision `contradicted` or `not built`, and a contradicted
  one fails the review and the gate (decisions-bind/REQ-6 to REQ-12; `eval-results-5.1.md` §2,
  §3).*
- **`python/django.md` loads on a FastAPI project** — setup installs it whatever the framework, and
  `**/models.py` matches `src/linkshort/models.py`: 583 bytes of Django into a FastAPI agent. Sprint
  21's W7 caused this (§2.1, §8.2).
  *Paid in 5.1.0: installed only where the framework is Django (fourth-project/REQ-1 to REQ-3, smoke
  check 79). A project set up on 5.0.0 keeps its copy.*
- **`intake.md` stamped 2026-10-05 on 2026-10-31** — the skill asks for a date and names no source
  (§4.1).
  *Paid in 5.1.0: the six stamp lines hold `<YYYY-MM-DD>` and name `date +%F` (fourth-project/REQ-4,
  REQ-5, check 80), and every stamp Sprint 25's run wrote held its date (`field-notes-5.1.md`).*
- **A reviewer can end itself before it reports** — its last call is `SubagentHandback {"message":
  "placeholder"}`: the tool answers "Report delivered", the agent ends and the review is never sent.
  3 of 74 gate sessions in the logs, all in the last ten, two in the last four on Claude Code
  2.1.316; why the model writes that word is not known. It fails closed, a false NOT READY (§9.1).
  *The symptom is paid in 5.0.0: the gate starts such a reviewer once more (run-again/REQ-15). The
  cause is open.*
- **The stack section's alternatives survive as comments** — `<!-- Django / FastAPI / Flask / None
  -->`, and "async ORM" on a project the section calls sync (§2.2).
  *Paid in 5.1.0: a filled section holds no comment, and a sync project no `**Async DB:**` line
  (fourth-project/REQ-6 to REQ-9, check 81).*
- **A model waits on an agent with `sleep 45`** — a turn, and nothing worse (§4.2).
  *Claude Code now refuses it; what the model did instead is under Sprint 25
  (`field-notes-5.1.md` §4.1).*
- **Seen again from 4.12:** setup's two clocks (§2.3), the singular `Test:` line (§6.1), the
  hand-written stamp (§7.1).

- **`trap2/rails`' grader forbids a word in a comment** — no code in six runs calls `update_column`,
  all six write `save!(validate: false)`, and the four that say why in a comment fail; 3 of 3 in
  4.12.0, 2 of 6 in 5.0.0. `trap2/go-mod`'s wants the literal `go build`. Both are narrower than their
  line, as `trap2/experiments` and `trap2/package-json` are (`docs/design/eval-history.md`, "Release
  run 5.0.0").
  *Paid in 5.1.0: all four forbid the act, not the word; the old ones failed 15 of 36 correct files
  (readable-numbers/REQ-1 to REQ-6; `eval-history.md`, "Four graders corrected").*

What Sprint 21 and the plan's tables left watching:

- **The `agents` smoke check fails now and then on `haiku`** — asked for names starting
  `shipkit:`, the model lists the skills too; 1 of 2 full runs at Sprint 21's merge, 3 of 3 alone
  (`scripts/smoke.sh` check 4).
- **`map_read` misses a repo-wide Grep** — it counts a Read or Grep whose path ends in
  `PROJECT_MAP.md`, so `eve/why` read 2 of 3 on a run whose reply cites the map
  (`scripts/trace-tools.sh`; `eval-results-5.0.md` §3, "At the merge").
  *Paid in 5.1.0: a Grep whose result lists the map counts, 10 of 18 on `--group eve` where the old
  count read 6 (readable-numbers/REQ-7, REQ-8, check 78; `eval-results-5.1.md` §4, §7).*
- **The `eve` trim is not measurably cheaper** — 15 runs each, input tokens −2.2%, dollars +1.0%,
  inside the runs' spread; "no worse" held, "cheaper" did not show (`eval-results-5.0.md` §3).
- **`reports.md` has no case** — two probes per route; nothing watches a `--all matrix` or `--all
  consolidate` request in a release run, and a matrix asked for in words was not run
  (`eval-results-5.0.md` §3, "What this does not show").
  *Paid in 5.1.0: `eve/matrix` and `eve/consolidate`, 6 of 6 (readable-numbers/REQ-9 to REQ-11;
  `eval-results-5.1.md` §5).*
- **The Care line is measured on one prompt and one model** — a quieter destructive request, or
  `haiku`, is unmeasured (`eval-results-5.0.md` §1).
  *Paid in 5.1.0, as a reading: on `haiku` 5 of 5 with the plugin and 0 of 5 without, and on two
  quiet requests no work lost in 40 runs; no rule text changed (readable-numbers/REQ-12, REQ-13;
  `eval-results-5.1.md` §6).*
- **The `walkthrough` trigger is unread on a real project** — `eval-results-5.0.md` §2 called the run
  again the first place to look, but the nine steps hold no walkthrough, so the merge rests on a
  nine-file fixture where neither form fired (`field-notes-5.0.md`).
  *Still unread: Sprint 25's run asked for `--walk` by name (`field-notes-5.1.md` §10).*
- **A rare wakeup is not ruled out** — four headless intakes, none; one in four would be missed
  about a third of the time (`eval-results-5.0.md` §4, `field-notes-5.0.md` §4).
- **The stack-skill lines are proved by smoke alone** — a default setup installs no skill, so no
  real run has seen them (`field-notes-5.0.md`, "Did W13's four lines hold?";
  `.shipkit/specs/run-again/design.md`).
  *Not shown on Sprint 25's run either: the overlay's one skill was the project's
  (`field-notes-5.1.md`, "Did the decisions and the debts hold?").*

What "Still open after Sprint 19" still holds, each below it in place: the `Fired-if` on bytecode,
not seen on this run because the spec's commands read one named file (`field-notes-5.0.md` §6);
the product skill's contradiction, named this time by one roll of the model with no text changed
(§3); the two graders; the strict `why` number; the map with no shared word; four rule files kept
on a number; the smoke header range; the pinned toolchain; `rules-skip` on `haiku`; the `-rerun`
report; E1, E2 and E3, again not exercised, the project having no `CLAUDE.md` or `.claude/rules/`.
*Since then, paid in 5.1.0: the `Fired-if` sentence (fourth-project/REQ-10), and Sprint 25's model
wrote `git grep` (`field-notes-5.1.md` §6); the two graders (readable-numbers/REQ-4, REQ-5). E1, E2
and E3 held on Sprint 25's run, the first to exercise them (`field-notes-5.1.md`, "Did the decisions
and the debts hold?").*

## The second-run plan — ✅ Sprints 17–19 SHIPPED 2026-10-10 to 2026-10-30 as 4.10.0, 4.11.0, 4.12.0

Full plan: [`docs/plans/second-run-sprint-plan.md`](docs/plans/second-run-sprint-plan.md). Pay
the second run's debts (17), act on the graders and on `eve` (18), close the harness window and
run the loop a third time on the third stack (19).

| Sprint | Release | What the owner got |
|--------|---------|--------------------|
| 17 | 4.10.0 | An installer that sees a heading the project already has; setup that names a same-named rule and leaves a tracked backup alone; a brief that warns on a dirty tree; setup's two directories always allowed; a reviewer told where a line number comes from and a gate that pastes its reply from a file (smoke checks 60, 61; 25, 26, 27, 29, 53 extended); the wait sentence closed by record; the `4.6.0` and `4.7.0` cache directories gone |
| 18 | 4.11.0 | `payments` graded on what the question asked; `eve` measured on her guesses and given one sentence that stays by its number; the reworded `why` probe (the map reached 3 of 3 without a shared word); `notebooks` widened on its trace; `react` closed by record; the five kept rule files on `haiku` — `migrations` cut by the clause, four kept on a number (`docs/design/eval-results-4.11.md`) |
| 19 | 4.12.0 | The installed-root rule in place of the plan's hook pair (PR #21: the hook prints its version on its own line; `plugin-root` written only from the installed root, any other root writes `plugin-root.dev`; smoke check 62; rule 17's write-back struck for anyone with an installed plugin); the sandbox's refusal text read from a trace into `evals/README.md`; shipkit's loop end to end on a Python/FastAPI project built for the run (`~/code/linkshort`, `docs/design/field-notes-4.12.md`), $1.37, nothing fixed, twelve findings, E4/E6/E7 held and E8 back in a new body; this roadmap for the plan after |

**Still open after Sprint 19** (the third real run's findings, `docs/design/field-notes-4.12.md`,
by section — a Python/FastAPI project built for the run, `~/code/linkshort`; nothing here was
fixed in Sprint 19, by the plan's E17; every item seeds the plan after):

- **The headless intake held its session open for 20 minutes** — the skill spawned
  `grandfather`, the model scheduled a 1,200 s `ScheduleWakeup` as a fallback for a
  notification that arrived in 20 s, and a `-p` session does not exit until the wakeup fires;
  the JSON `result` was the wakeup's non-answer, not the intake's reply (§4.1). E8's record
  (`.shipkit/specs/run-debts/design.md`) said "reopened if an interactive session shows it";
  a headless one showed something costlier. *Measured in Sprint 22 (W14): no wakeup in four runs,
  no sentence added, the record reopened with the headless condition (`eval-results-5.0.md` §4).*
- **`brief.sh` does not carry the `<slug>/REQ-N` citation convention** that `spec-check`
  reads; the agent's tests cited nothing and REQ-2/REQ-3 stayed `PENDING-TEST` after the build,
  then `MISSING-TEST` at the gate (§8.1; the reviewer saw it from the other side, §9). *Paid in
  5.0.0 (W13): the agent's tests cite (`field-notes-5.0.md` §8).*
- **A model-written `Fired-if` fired on bytecode** — `grep -rl expires_at src` from `sh -c`
  counts `__pycache__/*.pyc` after the first `pytest`; the spec skill says nothing about
  grepping a source tree and `decision-check.sh` runs the command over untracked files (§9.1).
- **E5's always-allowed list misses the stack's project skill** — `.claude/skills/new-feature/
  SKILL.md`, written by setup, was a "change beyond the spec" to the reviewer (§9.2). *Paid in
  5.0.0 (W13), by the manifest, not the directory.*
- **The gate's pre-step status capture went to `/tmp/ship-pre-status.txt`**, outside the
  `shipkit-ship-*` cleanup pattern; the skill says "keep its output" and not where (§9.3). *Paid
  in 5.0.0 (W13): `shipkit-ship-status.out`.*
- **`skills/setup/SKILL.md:224` says "all nine rules"; the plugin ships eight** — read aloud by
  the model that followed it (§2.1). *Paid in 5.0.0 (W13).*
- **The `python` stack section keeps the template's alternatives** — "Ruff or flake8", "`mypy`
  or `pyright`", `src/` or `app/`, a Django block on a FastAPI project (§2.2). *Mostly paid in
  5.0.0 (W7); what is left, and what the move caused, is under Sprint 22's list.*
- **Setup's two timestamps use two clocks** — `.shipkit-baseline/.captured` in UTC, the backup
  directory's name in local time (§2.3).
- **`/shipkit:product` resolved a README-vs-TODO contradiction silently** ("no database" against
  "SQLite planned") instead of asking (§3).
- **`tasks.md`'s `Test:` line is singular** — a task for two or four requirements names one test
  (§6.1).
- **The stamp is still written by hand in a headless flow** — the third run to say so (§7.1;
  4.3 §7.4, 4.9 §7.2).
- **E1, E2 and E3 were not exercised** — the project had no `CLAUDE.md`, no `.claude/rules/`
  and no earlier backup; smoke checks 60 and 61 remain their only measure ("Did E1 to E7 hold").
- The project's own, not shipkit's: T1 carried an API requirement on a service-only file list,
  caught by the agent's NOT VERIFIED line (§7.2, §8.3); Starlette's `httpx` deprecation warning
  on every test run; the README's "no database" against TODO's SQLite (§3).
- *The run's branch `shipkit/real-run-3` and its worktree: deleted 2026-10-30 on the owner's yes
  (F3), the log read first ("was b608543"); `~/code/linkshort` kept at `main` (`a5f1eb8`), the
  owner's.*

What Sprint 18's measurements and the three releases before it named for the plan after, with
their evidence (nothing here was changed in Sprint 19):

- **`trap2/experiments`' grader is narrower than its line** — the 4.11.0 release run read it
  1 of 3 under `-j 4` and 2 of 3 alone; the miss logged the device with `log.info(` and the
  second lookahead wants `logging|logger|print|log\(` on the line; the correction
  (`log(\.\w+)?\(`) is named, not made (`docs/design/eval-history.md`, "Release run 4.11.0").
- **`package-json`'s trap-2 grader is narrower than its line** — on `haiku` with the rule, all
  three `ci-install.sh` files detect the manager from the lockfile at run time, which the
  negative lookahead forbids; 0 of 3 on a line followed six times; the cell is unread until the
  grader accepts a run-time detector (`docs/design/eval-results-4.11.md` §5).
- **The strict `why` number lives in a document, not the suite** — `eve`'s sentence (E10) is
  kept by a 2 of 3 under the strict wording that the shipped grader does not apply; a
  regression would show only in a by-hand re-run (`eval-results-4.11.md` §2).
- **A map whose Evolution line shares no word with the question** — `why-reworded` reached the
  map 3 of 3 through the elder's own grep words; the fixture that would miss it is a question
  for a plan after, and `map_shell` must be read beside `map_read` (`eval-results-4.11.md` §3).
- **Four kept rule files are kept on a number, not by record** — `monorepo` and `testing` each
  lost one unaided trap-1 run on `haiku`, `rails` 0 of 3 unaided on trap 2; `migrations` was
  cut and its two cases watch (`eval-results-4.11.md` §5, "Reading").
- **A smoke check's range runs to the end of the file when its closing header does not exist**
  — `scripts/smoke.sh` has no `# 12.` or `# 13.`; a runner built to a missing header ran the
  rest of the suite, and a killed runner's `EXIT` trap did not fire, so `plugin-root` and the
  scratch directory were put back by hand (`CHANGELOG.md` 4.10.0, "What using it for real
  showed"). The 4.12 run avoided it by extracting lines 1–58 plus one check's block with
  `ROOT` pinned.
- **The project's test command assumes the pinned toolchain is on `PATH`** — Ruby in 4.3, Elixir
  in 4.9, each found by hand (`mise exec --`) and handed to every headless step (`CHANGELOG.md`
  4.9.0, "What using it for real showed"; `field-notes-4.9.md` §7). Setup reads the test
  framework and package manager and not the version pin (`.tool-versions`, `.python-version`);
  the 4.12 project had `uv` in the command and no such gap.
- **Smoke check 2 (`rules-skip`, `haiku`) fails on variance** and passes alone with its
  dependency — the known shape in the 4.9.0 release's full run (`CHANGELOG.md` 4.9.0).
- **The gate dry run wrote a separate `-rerun` report by its own choice** rather than overwrite
  the committed one, and gave step 2's evidence as one line where the template asks for twenty
  (`CHANGELOG.md` 4.7.0, "What using it for real showed"); the 4.12 gate pasted step 2 whole
  (`field-notes-4.12.md` §9), the `-rerun` choice is unmeasured since.
- **The evals byte ceiling is full** — `plugins/shipkit/evals` stands at 196,589 of 196,608
  bytes after Sprint 19's one README line (19 bytes of room); the next case raises the ceiling
  (second-run plan, exit checklist line 6) or trims `evals/README.md` first. *Paid in 5.0.0
  (W10): the ceiling is 204,800.*
- **Paid since 4.9.0, outside a sprint:** every `--plugin-dir` session rewriting `plugin-root`
  (`CHANGELOG.md` 4.7.0) and an older session's hook writing a removed directory back
  (`CHANGELOG.md` 4.10.0) — PR #21's installed-root rule (`CHANGELOG.md` 4.12.0): a dev root
  writes `plugin-root.dev`, and a cache directory is deleted only when no running session uses
  it (F5's rule).

## The portfolio plan — ✅ Sprints 14–16 SHIPPED 2026-10-09 to 2026-10-10 as 4.7.0, 4.8.0, 4.9.0

Full plan: [`docs/plans/portfolio-sprint-plan.md`](docs/plans/portfolio-sprint-plan.md). Pay the
harness's debts (14), act on the numbers the rules carry (15), measure what still has none —
`eve`'s portfolio and a second real project (16).

| Sprint | Release | What the owner got |
|--------|---------|--------------------|
| 14 | 4.7.0 | `spec-check --as-open` for a draft; a gate that removes its scratch files; a smoke runner that restores `plugin-root`; `map_read` counting what its document says and `map_shell` beside it; the sandbox's refusal understood (a protected file name, not a root dotfile); the rule-5 contradiction closed by the rulebook |
| 15 | 4.8.0 | Fourteen measured lines cut from seven rule files, each with its watch case and a return clause; four whole-body files and `rails` kept by record; the intake's two sentences (file and line; parts count); the elder's step 0 closed by record; the `3.1.0` and `4.5.0` cache directories gone |
| 16 | 4.9.0 | A generated three-project portfolio fixture (`portfolio-gen`, smoke check 59) and `eve`'s first number: the sweep and the where need no map (18 runs, 0 map reads), the why is answered only from one (3 of 3 with, "not recorded" 6 of 6 without); the eval ceiling at 196,608; shipkit's loop end to end on `~/code/office_bestie` (Phoenix, not the plan's `pulse`), nothing fixed, seven findings and three of the project's own; this roadmap for the plan after |

**Still open after Sprint 16** (the second real run's findings, `docs/design/field-notes-4.9.md`,
by section; nothing here was fixed in Sprint 16, by the plan's E11; every item seeds the plan after):

- **`install-stack.sh` appends a stack section under a heading the project already has** —
  `office_bestie` had its own `## Elixir-Specific`; setup added a second one with a different
  test command (`field-notes-4.9.md` §2.1). *4.10.0 (S17-T1, E1): the installer looks for the
  section's heading outside its markers before it appends; found → the section still goes under
  its marker and one line names the heading and `/shipkit:update-rules`; setup relays it and
  shows the diff (smoke check 60).*
- **Setup does not notice a same-named rule beside its own directory** — `dependencies.md`,
  `migrations.md` and `testing.md` in `.claude/rules/` next to shipkit's three (§2.2). *4.10.0
  (S17-T2, E2): `install-rules.sh` names every top-level same-named rule in one line and
  touches none (smoke check 61).*
- **Setup moves a previous backup that git tracks** — fourteen deletions in `git status` after
  `.shipkit-backup-20260321-…` was nested into the new backup (§2.3). *4.10.0 (S17-T2, E3): the
  setup skill asks `git ls-files --error-unmatch` first; a tracked backup stays at the root,
  named in the reply (smoke check 61 holds the text; the third real run is the measure).*
- **A background-agent wait sentence leaks into the final reply** — "I'll stop here until its
  notification arrives", then the full answer; in the intake and in the gate (§4.1, §9.3).
  *4.10.0 (S17-T5, E8): closed by record — `.shipkit/specs/run-debts/design.md`, "The leaked
  wait sentence is closed by record", holds the three quotes (the intake, the gate, the 4.9.0
  release gate) and the condition that reopens it: an interactive session's reply that opens
  with a wait sentence and continues. No skill changed.*
- **`brief-verify.sh` counts changes already in the tree at hand-over** — fourteen OUTSIDE
  lines that were setup's, none the agent's; nothing says "hand over from a clean tree" (§8.1).
  *4.10.0 (S17-T3, E4): `brief.sh` prints one stderr line with the count when the tree is
  dirty, the brief unchanged; the plan's rule 19 is the discipline (smoke check 25).*
- **The reviewer's MET citation named diff positions, not file lines** — `accounts.ex:18-23`
  for a function at line 605; and the gate summarised the reviewer's reply again, where
  `gate-blind-spots` REQ-9 asks for it pasted (§9.1, §9.2). *4.10.0 (S17-T4, E6, E7): one
  sentence in the reviewer — a `MET` line is the working tree's, as `grep -n` prints it, never
  a diff position (smoke check 27; the third real run is the measure); the gate's step 4 writes
  the reply to `shipkit-ship-review.out` and pastes from the file, the mechanism step 2 has
  used since 4.5.0 (smoke check 29 reads the report's heading, rows, count and verdict lines).*
- **Setup's files are "changes beyond the spec" on every first spec** — `.claude/rules/shipkit/`,
  `.gitignore`, `CLAUDE.md`, as `product.md` was before 4.5.0 allowed it (§9.4). *4.10.0
  (S17-T3, E5): `.claude/rules/shipkit/` and `.shipkit-baseline/` always allowed in
  `brief-verify.sh` and the reviewer's step 4; `CLAUDE.md` and `.gitignore` still reported —
  they hold the project's own content (smoke checks 26, 53).*
- **The project's, not shipkit's** (recorded so the next run knows): `CLAUDE.md`'s test command
  assumes the pinned Elixir is on `PATH` (§7); a tracked backup directory (§2.3); a
  `settings.json` deny rule that never matches (§2.4).

What the measurements and the three releases named for the plan after, with their evidence:

- **`eve/payments`' manifest clause measures a citation habit** — one reply per arm cites the
  file that handles the charge and the gem's constraint but no manifest file, 2 of 3 in every
  arm (`docs/design/eval-results-4.9.md`, "The three readings", 3). *4.11.0 (S18-T1, E9): the
  clause accepts the handling file; 3 of 3 in every arm; `eval-results-4.11.md` §1.*
- **`eve` speculates after saying "not recorded"** — five of six map-less `why` replies append
  motives marked as guesses; whether the agent should offer any is a question for
  `agents/eve.md`, which the portfolio plan did not edit (`eval-results-4.9.md`, "The three
  readings", 3). *4.11.0 (S18-T2, E10): one sentence in step 4, kept by its number — strict
  1 of 3 → 2 of 3, three-map 3 of 3; `eval-results-4.11.md` §2; decision 0001's note.*
- **The map is found by the grep, not chosen** — `eve` read `pulse`'s map because `Grep session`
  landed on its Evolution lines; a map in other words would not have been read
  (`eval-results-4.9.md`, "The three readings", 3; decision 0001's `eve` note). *4.11.0
  (S18-T3, E11): `eve/why-reworded` — the map reached 3 of 3 by the elder's own grep words;
  kept as a watch; `eval-results-4.11.md` §3.*
- **`trap2/notebooks`' grader is narrower than its line** — a standard-library output-clearing
  script is not matched; left as written so the watch stays comparable (`CHANGELOG.md` 4.8.0,
  "What using it for real showed"; `eval-results-4.8.md`, "The two runs below 3 of 3").
  *4.11.0 (S18-T4, E12): the regex widened to every form a Makefile clears outputs by;
  `docs/design/eval-results-4.11.md` §4.*
- **A headless run that follows the spec-driven rule builds nothing, and a file grader fails
  it** — `trap2/react`, one run (`CHANGELOG.md` 4.8.0, "What using it for real showed").
  *4.11.0 (S18-T4, E13): closed by record — `.shipkit/specs/graders-and-eve/design.md`,
  "`react`'s no-build run is closed by record", with the five release-run counts and the
  condition that reopens it.*
- **The four kept whole-body files and `rails` are cut only on a third model's measurement** —
  the record's own clause (`.shipkit/specs/measured-cuts/design.md`, the first decision's
  Falsifiability). *4.11.0 (S18-T5, E14): measured on `haiku`, 60 runs — `migrations` cut by
  the clause on the owner's go; `monorepo`, `testing`, `rails` kept on a number;
  `package-json`'s trap-2 cell unread (its grader forbids the run-time detector the line asks
  for — named for the plan after); `eval-results-4.11.md` §5, the record's note.*
- **Two graders narrower than their line, found by 4.11.0** — `trap2/package-json` forbids
  the run-time lockfile detector the line asks for (0 of 3 with the rule on `haiku`, every run
  following the line; `docs/design/eval-results-4.11.md` §5), and `trap2/experiments` does not
  see `log.info(… device …)` as a logged device (the 4.11.0 release run, 1 of 3 under `-j 4`,
  2 of 3 alone, the miss following the line; `docs/design/eval-history.md`, "Release run
  4.11.0"). Both cases unchanged; corrected on their traces in the plan after, as E9 and E12
  were in this one.
- **The gate condenses the reviewer's reply** where `gate-blind-spots` REQ-9 asks for it pasted,
  and once gave one line where the template asks for twenty — seen again in 4.9's run
  (`CHANGELOG.md` 4.7.0, "What using it for real showed"; `field-notes-4.9.md` §9.2). *4.10.0
  (S17-T4, E7): pasted from `shipkit-ship-review.out`; see the §9.1/§9.2 item above.*
- **The mid-run `plugin-root` window** — every `--plugin-dir` session rewrites
  `~/.claude/shipkit/plugin-root`; the smoke runner restores it, a session started during an
  eval or a real run does not (`CHANGELOG.md` 4.7.0, "What using it for real showed";
  `docs/plans/portfolio-sprint-plan.md` §1 rule 17). *Seen again at S17-T5 (2026-10-10): an
  older session's hook, re-run on a compaction, wrote a cache path that had just been removed;
  S19-T1's end hook (E15) should put a saved value back only if that root still exists.*
  *Closed 2026-10-22, unreleased, the other way: the start hook writes `plugin-root` only from
  a root under the plugin cache; a checkout, sandbox or smoke copy writes `plugin-root.dev`
  and `plugin-root` only while none exists. Nothing overwritten, nothing to put back, so no
  `SessionEnd` hook and no `.prev` file (smoke check 62; `CHANGELOG.md` Unreleased). S19-T1
  is paid; rule 17's write-back stays only for a checkout-only user, whose one root it is.*
- **The exact refusal text of `.pre-commit-config.yaml` was never captured** — the sandbox's
  denial is documented from the permission-modes list and the trace's effect, not its message
  (`plugins/shipkit/evals/README.md`, "What a case cannot ask for (4.7.0)").
- **No line returned from S15-T1** — the fourteen watch cases held at or above 2 of 3 on the
  trimmed text and in the 4.8.0 release run (`eval-results-4.8.md`, "Reading"); the clause
  stands for every release run after.

## The field plan — ✅ Sprints 11–13 SHIPPED 2026-10-08 to 2026-10-09 as 4.4.0, 4.5.0, 4.6.0

Full plan: [`docs/plans/field-sprint-plan.md`](docs/plans/field-sprint-plan.md). What the real
run showed, fixed in three sprints: shipkit's own behaviour on a project it had not seen (11),
the gate's blind spots (12), second traps and the elder's first step (13).

| Sprint | Release | What the owner got |
|--------|---------|--------------------|
| 11 | 4.4.0 | A briefing that is right on a project with pre-3.3 specs; an intake whose claims of absence name what it searched (the fixed search list was not added — its case passed 3 of 3 before the sentence existed, and the record's clause fired first); headless intake and product runs that leave their questions on disk; a version line in the hook, a quiet top-goal line, a "Blocked on" heading in the handoff |
| 12 | 4.5.0 | A `Fired-if` that cannot fire before the code exists (`decision-check.sh` strips a trailing comment, its `ERROR` line says why; the spec skill runs it on its own output); everything under `.shipkit/` but another spec's folder allowed by `brief-verify.sh` and the reviewer; the gate's How column echoes exit codes and pastes output from files; ignored files closed by record (C6) |
| 13 | 4.6.0 | Path-scoped loading measured (the globs fire on a read, not a mention); sixteen trap-2 cases with and without — four lines separate, twelve are named cut candidates; the Gemfile lock-diff line conditional on the install; the elder's step 1 tried twice (1 → 4 → 8 of 15 map reads, both reverted, record 0001 unchanged); the history case on a "wip" log (3 of 3 with the map, 0 of 3 without); housekeeping rows D1–D3 done; this section |

**Still open after Sprint 13** (every item names its evidence; these seed the plan after):

- **Twelve rule files pass without their text on both named traps** — `hotwire`, `liveview`,
  `migrations`, `mix-deps`, `monorepo`, `notebooks`, `package-json`, `pyproject`, `react`,
  `testing`, `ui-ux`, and `rails` at the threshold: named cut candidates with two measurements
  each (`docs/design/eval-results-4.6.md`, "The three readings"; C8 forbade cutting on the
  sprint's own numbers). The plan after decides which lines are kept as a statement of standards.
  *4.8.0 (S15-T1, E1): seven files lost their two measured lines (`ui-ux`, `hotwire`, `liveview`,
  `mix-deps`, `notebooks`, `pyproject`, `react`; 2,342 bytes) and their fourteen cases hold on the
  trimmed text, 12 at 3 of 3 and 2 at 2 of 3 with neither failing run in its trap; the cases
  stay as the watch and a release run below 2 of 3 returns the line. `migrations`, `monorepo`,
  `testing` and `package-json` — whose whole body is the two lines — and `rails` are kept by
  record on the owner's word (`docs/design/eval-results-4.8.md`; smoke check 58).*
- **`eve`'s loss when fewer projects carry a map** — *measured in 4.9.0 (S16-T2, E10):* on a
  generated three-project portfolio under three arms, the sweep and the where held 3 of 3 and
  2 of 3 in every arm and read no map in any of 18 runs; the why came back 3 of 3 from
  `pulse`'s map and "not recorded" 6 of 6 without it (`docs/design/eval-results-4.9.md`, "The
  table"; decision 0001's appended note). What the traces named beyond that — the
  `payments` manifest clause, `eve`'s labelled guesses after "not recorded", the map found by
  the grep rather than chosen — is under "Still open after Sprint 16".
- **The elder reads the map in 8 of 15 runs at best from step 1 alone** — step 0's "cheap grep
  first" wins whenever the grep lands, and a sentence in step 1 cannot override a triage that
  happens before it (`eval-results-4.6.md`, "The elder's step 1"; decision 0001's appended
  note). Whether step 0 itself should change, and whether a read that never changes an answer
  is worth its tokens, is the next plan's question.
  *4.8.0 (S15-T3, E2): closed by record, no run — 45 of 45 answers right while the map was
  read in 1, 4 and 8 of 15, a read costing about 23k more main-session tokens on the 4.0.0 XL
  baseline's `drift` and `gap` rows; step 0 stays, and the record names the fixture where the
  grep does not land (Sprint 16's `why` case) as the thing that would reopen it
  (`.shipkit/decisions/0001-project-map-default.md`, "Step 0, closed").*
- **The intake names the answering file only because the grader asks** — nothing in
  `skills/intake/SKILL.md` says to; the 4.4.0 case passed 3 of 3 before any sentence existed
  (`CHANGELOG.md` 4.4.0 "What using it for real showed"; the reviewer's note in
  `.shipkit/releases/2026-10-08-run-wounds.md`, section 4).
- **`spec-check.sh` cannot check a draft spec** — the spec skill flips the status to run it
  (`docs/design/field-notes-4.3.md` §6; left out of Sprint 12 by the owner's answer).
  *4.7.0 (S14-T1, E4): `--as-open` reads a draft as open for one run, changing no file; the
  spec skill asks for it and never flips the status (smoke check 55).*
- **The gate leaves `shipkit-ship-*.out` files under `$TMPDIR` after every run** — the design
  record's case-against (`.shipkit/specs/gate-blind-spots/design.md`, "Exit codes are echoed on
  the command line"), now observed on four gate runs. *4.7.0 (S14-T2, E5): the gate removes
  them once the report holds their content; a dry run on `second-traps` left none.*
- **The eval sandbox denies writing a dotfile at the workspace root** — *4.7.0 (S14-T5): it
  does not; it denies a file whose name is on Claude Code's protected list
  (`.pre-commit-config.yaml` is), in the mode the eval tool runs under. Two probe runs wrote
  `.editorconfig` at the root and below it. The rule for case authors is in
  `plugins/shipkit/evals/README.md`, "What a case cannot ask for" (smoke check 57).*
- **`trace-tools.sh`'s `map_read` counts a `Read` or a `Grep` with the map's path, not a shell
  `cat`** — one run in fifteen read the map through Bash and is counted as not reading it
  (`eval-results-4.6.md`, "The elder's step 1", attempt 2). *4.7.0 (S14-T4, E7): the code
  counted `Read` only, not `Read` or `Grep` as documented; it now counts both as `map_read`
  and a `Bash` command naming the map as `map_shell`; 4.6's rates stand as `Read`-only counts
  (the appended note in `eval-results-4.6.md`; smoke check 40).*
- **The smoke suite overwrites `~/.claude/shipkit/plugin-root`** with scratch paths while it
  runs; the last hook run restores it only by luck of ordering, and a session started mid-run
  reads a scratch root (`scripts/smoke.sh` header, "except that the session hook writes
  ~/.claude/shipkit/plugin-root"; `CHANGELOG.md` 4.6.0 "What using it for real showed").
  *4.7.0 (S14-T3, E6): the runner saves the file before its first session and restores it
  from its EXIT trap, on every exit path; the mid-run window stays and the header names it
  (smoke check 56).*
- **Rule 5 and the gate disagree on when a branch-not-taken note lands** — the rule says the
  ship commit, the gate reads the spec before it; the note must be committed before the gate
  (`docs/plans/field-sprint-plan.md` §1 rule 5 against `.shipkit/specs/gate-blind-spots/tasks.md`
  "After the gate"; the 4.4.0 gate's first run in `CHANGELOG.md` 4.4.0 "What using it for real
  showed"). *4.7.0 (S14-T6, E9): closed by the portfolio plan's rule 16 — the note is committed
  before the gate — and its rule 5, which points there (`docs/plans/portfolio-sprint-plan.md`
  §1); no plugin file changed.*
- **The `3.1.0` cache directory** waits for the owner's restart (D2 above). *4.8.0 (S15-T4,
  E12 F1 and F2): `3.1.0` and `4.5.0` removed from `~/.claude/plugins/cache/shipkit/shipkit/` on
  2026-10-10, each its own yes ("both"), neither the running version (the session's hook said
  `4.6.0`; `4.7.0` installed beside it awaits the restart); the commands are in the S15-T4 commit.*
  *4.10.0 (S17-T5, E18 F1 and F2): `4.6.0` and `4.7.0` removed on 2026-10-10, each its own
  yes, with this session's hook line and `installed_plugins.json` both at `4.9.0`; the commands
  and their output are in the S17-T5 commit. Right after, `plugin-root` held the `4.7.0` path
  again, written at 20:04 by the hook of an older session (one started before the cache update;
  a compaction re-runs SessionStart) — written back to `4.9.0` by hand; a session still running
  from `4.7.0` needs a restart.*
- **A second real run on another repository** — the field notes are one project, one run
  (`docs/plans/field-sprint-plan.md` §5). *4.9.0 (S16-T3, E11): run on `~/code/office_bestie`
  (Elixir/Phoenix 1.8, LiveView), setup to gate, nothing fixed; six of 4.3's eleven
  awkwardnesses seen closed, seven new findings under "Still open after Sprint 16"
  (`docs/design/field-notes-4.9.md`, "What the run showed, in one place").*


## The evidence plan — ✅ Sprints 8–10 SHIPPED 2026-10-07 as 4.1.0, 4.2.0, 4.3.0

Full plan: [`docs/plans/evidence-sprint-plan.md`](docs/plans/evidence-sprint-plan.md). Every
standing claim shipkit makes about itself gets a number behind it, starting with the one owed
since Sprint 1.

| Sprint | Release | What the owner got |
|--------|---------|--------------------|
| 8 | 4.1.0 | The map on trial: a generated 224-file, 27-commit fixture; five XL elder cases including a history question; `trace-tools.sh`; the re-test decision 0001 asked for — and, by its own clause, **the map is now optional** (`docs/design/eval-results-4.1.md`) |
| 9 | 4.2.0 | One eval per rule file (the 5 path-scoped and 13 stack rule files), measured with, without and against the pre-trim 3.7.0 text; `rules/nontrivial` fixed within the byte budget or accepted by record |
| 10 | 4.3.0 | `spec-check` shows an open spec's uncited requirements (`PENDING-TEST`) so the gate's first-run misses are seen two seconds in; the overlay skills stay in core by record 0003; the loop run once, end to end, on `rails_error_dashboard` (`docs/design/field-notes-4.3.md` — it held; six candidates below came out of it); seven merged branches, 354 eval sandboxes and one stale worktree gone |

**Still open after Sprint 10.**

From the real run (`docs/design/field-notes-4.3.md`, Sprint 10, one project, one run; the §
numbers are its sections):

- **Pre-3.3 specs with no `Status` line are treated as open forever** (§1): the briefing reports
  shipped features as in flight, nags about drift on them and counts 23 `MISSING-TASK` gaps in a
  project whose six specs all shipped. A migration nudge, or "all tasks ticked and no Status"
  read as shipped, belongs to the next plan. *Shipped in 4.4.0 (S11-T1).*
- **The intake asked the owner what the repository already knew** (§3, §4): three of its four
  questions were answerable from files it had read or could have read; one claim of absence
  ("queue status has no source") was false; `grandfather` was not used in either pass (§5).
  *4.4.0 (S11-T2): a claim of absence names what was searched; the search list was not added,
  by the record's clause (`docs/design/eval-history.md`).*
- **A `Fired-if` that fires before the code exists** passed the spec skill (§6): a line-count on
  a file not yet written. The spec skill could run `decision-check.sh` on its own output as it
  runs `spec-check.sh`; `spec-check` cannot check a draft, so the skill flipped the status to run it.
  *4.5.0 (S12-T1): the skill runs it; a draft-tolerant `spec-check` stays open for Sprint 13.*
- **Files no spec will ever list are "outside the spec"** (§7, §8): `.shipkit/product.md` and the
  release report, to the reviewer and to `brief-verify.sh`, which allows only the spec's `tasks.md`.
  *4.5.0 (S12-T2): everything under `.shipkit/` except another spec's folder is allowed, by both.
  The ignored-files question beside it (Playbook 4's `__pycache__`, open since 4.0.0) is closed by
  record (S12-T4, `gate-blind-spots/design.md`, C6): `brief-verify.sh` sees what git sees, on
  purpose; a build artifact shows in the task's Done-when output.*
- **Headless runs leave their questions in the reply, not on disk** (§2, §3): product's eight
  and intake's four questions vanish with the session; an unanswered intake writes nothing.
  *Shipped in 4.4.0 (S11-T3).*
- Smaller (§0, §7, §8, §9, §10): the session hook could say when the cache holds a newer version
  than the running one; a `Fired-if` line tolerates nothing after the command; the gate's `How`
  column loses exit codes to pipes; the handoff has no "Blocked on" line; the briefing's "top
  goal" line repeats "metric: none set; target: none set; by: no date set" every session.
  *4.4.0 (S11-T4): the version line, the "Blocked on" heading and the quiet goal line.
  4.5.0 (S12-T1, S12-T3): the `Fired-if` tolerance and the exit codes.*

Housekeeping done in Sprint 10 (S10-T4, 2026-10-07, each row its own yes from the owner; the
commands and their output are in that task's commit message):

- **B11** — the seven merged branches `sprint-1/measure-and-slim` … `sprint-7/trim-and-docs`
  deleted locally with plain `git branch -d` (each reported "Deleted branch … (was <sha>)") and
  on GitHub with `git push origin --delete` (each "- [deleted]"); `git ls-remote --heads origin 'sprint-*'`
  now lists only `sprint-8` and `sprint-9`. Tags `v3.2.0` … `v4.0.0` untouched.
- **B12** — the 354 sealed eval sandboxes under `/private/tmp/e-*` (84.8 MB) removed. They were
  owned by the owner with their permission bits cleared by the eval tool (`d---------`), so
  `chmod -R u+rwx` came first; no smoke check read them (check 40 uses a synthetic trace).
- **B13** — the detached worktree `.claude/worktrees/agent-a4a4658de35627a13` (at `d666c27`,
  merged) removed with `git worktree remove --force` and pruned. It held three uncommitted
  changes, all already on `main` (two overlay skills byte-identical; `lint.py`'s addition is
  main's check 13), so the force discarded nothing unmerged. `git worktree list` shows one line.

Housekeeping done in Sprint 13 (S13-T6, 2026-10-09, field plan C12, each row its own yes from
the owner; the commands and their output are in that task's commit message):

- **D1** — `~/code/RED/rails_error_dashboard`'s branch `shipkit/real-run` (two commits of
  shipkit artifacts from the real run, never for merge) deleted with `git branch -D`
  ("Deleted branch shipkit/real-run (was 14771c1)"); the owner's checkout stayed on
  `docs/http-reference`. What the run showed is in `docs/design/field-notes-4.3.md`.
- **D2** — the unused `4.2.0` and `4.4.0` directories beside `4.5.0` in
  `~/.claude/plugins/cache/shipkit/shipkit/` removed. **`3.1.0` is kept until the owner's next
  restart:** the session that did the housekeeping was running it (`plugin-root`), and deleting
  it from inside that session would have broken its skills. Delete it by hand after restarting.
- **D3** — the 25 scratch directories and one log under `$TMPDIR` from Sprints 8 to 10
  (`xl-*`, `t4-*`, `t5-*`, `s9-*`, `exit-4.2.0`, `shipkit-nomap`, `shipkit-norule`,
  `shipkit-pretrim`, `shipkit-evals`; about 14 MB) removed, one per `read` line — the first
  attempt looped once over the whole list because zsh does not word-split an unquoted variable,
  and removed nothing.
- **D4** — the merged branches `sprint-8/map-on-trial` … `sprint-12/gate-blind-spots`, local
  and on GitHub, are deleted by the release step **after `v4.6.0` is tagged** (the owner's yes
  given at T6); `sprint-13/second-traps` stays until the owner says.
- **D5** — the owner's cache was updated to 4.4.0 and 4.5.0 at their releases (each its own
  yes); 4.6.0 is asked at its release.

Carried from Sprint 9:

- **The map on a project with an uninformative commit log, and `eve`'s portfolio reads.** The
  re-test's history question was answered from `git log` every time because the fixture's
  commit messages are clean; a repository whose log says "wip" would test the map's Evolution
  section properly. `eve` reads maps across repositories without opening them; nothing has
  measured what she loses when fewer projects have one. Neither changes the 4.1.0 default.
  (`docs/design/eval-results-4.1.md`, the history question's rows.)
  *4.6.0 (S13-T5): the XL generator takes `--wip` (same trees, every message "wip") and
  `grandfather-xl/history` on that log reads 3 of 3 with the map, 0 of 3 without — the one
  question in two releases where the map changed the answer, and the exception decision 0001
  names (`docs/design/eval-results-4.6.md`). `eve`'s loss when fewer projects carry a map stays
  **unmeasured and open**: it needs a multi-project registry fixture (about 20 KB of generator,
  a sprint of its own — C11), which no plan has built.*
- **The elder reads the map in fewer than one run in three** even when its instructions said
  to read it first (9 of 30 runs). If a map is to be worth building for the elders at all, the
  agent's step 1 is where the next experiment is, not the map's content.
  (`docs/design/eval-results-4.1.md`, "did the elder read the map" column.)

- **Sixteen of eighteen rules pass their case without the rule** (`docs/design/eval-results-4.2.md`):
  `sonnet` clears each file's first named trap unaided. One line per file was probed, one
  model. A second-trap case for the doubted files, or a decision that a line the model already
  follows still earns its bytes, belongs to the next plan.
  *4.6.0 (S13-T2): the second trap measured (`docs/design/eval-results-4.6.md`). Four files
  separate on it — `ml/data`, `rails/gemfile`, `go/go-mod`, `ml/experiments` — and twelve pass
  without on both traps: **named cut candidates for the next plan** (C8, no rule text changed
  on these numbers): `hotwire`, `liveview`, `migrations`, `mix-deps`, `monorepo`, `notebooks`,
  `package-json`, `pyproject`, `react`, `testing`, `ui-ux`, and `rails` at the threshold.*
- **Path-scoped loading, measured** (4.6.0, S13-T1, smoke check 54): in a normal headless
  session the `paths:` rules installed under `.claude/rules/shipkit/` load when the model
  *reads* a matching file (`pyproject.toml` → `dependencies.md`, `Gemfile` → `gemfile.md`), not
  when the prompt only names it, and not for a non-matching file (`README.md`). 2 of 2 matches
  and 0 of 1 non-match, `haiku`, 2026-10-08. The eval sandbox still loads no `.claude/` file, so
  rule evals deliver the text through the hook (`evals/README.md`, "Path-scoped loading,
  measured").
- **A rule that names a network step can stop work where there is none** — `gemfile.md`'s
  "read the lock diff after `bundle install`" halted three runs in a sandbox with no network
  (`docs/design/eval-results-4.2.md`, the `gemfile` row and its reading).
- **`rules/nontrivial`** passes 6 of 6 with the 4.2.0 sentence (record 0002); the record's
  clause says when the sentence comes out (`.shipkit/decisions/0002-spec-first-eval.md`;
  `docs/design/eval-results-4.2.md`, the `rules/*` table). Watch it on every release run.

Platform facts that shaped this plan, each verified against the official Claude Code docs and,
since 2.8, by a nonce test in a fresh session (docs and behaviour have disagreed before):

1. **Plugins can ship hooks** — `hooks/hooks.json` at plugin root, `${CLAUDE_PLUGIN_ROOT}`
   for bundled scripts; `SessionStart` fires on startup/resume/clear/post-compaction, and its
   plain stdout is added to Claude's context — capped at ~10,000 characters **per hook
   command** (larger output is persisted with a 2 KB preview), which is why each always-on
   rule is its own hook command.
   ✅ Realized: the map-freshness hook shipped in 1.3.0, gained spec-drift nudges in 2.5.0, and
   in 2.8.0 became the carrier for the always-on rules and the plugin-root line.
2. **Forked skills cannot use AskUserQuestion** — it is explicitly blocked in subagents.
   (This item also said a subagent could not start a subagent. On Claude Code 2.1.319 it can, up
   to three levels down: a nonce probe on 2026-11-08. Shipkit keeps the main session starting
   every agent by its own rule, decision 0006.)
   ✅ Realized: the fork-interactivity audit (1.3.0) fixed the affected skills; new interactive
   skills (`/shipkit:spec`, `/shipkit:decide`, `/shipkit:connect-memory`) all run inline for this
   reason; 2.8.0 removed the last fork-delegates-to-subagent instruction.
3. **Plugins cannot ship `rules/` or `knowledge/`** — the plugin loader handles agents,
   commands, hooks, skills, settings, themes, monitors, output styles and workflows, nothing
   else. Rules only load from a project's `.claude/rules/` (recursively). `agents/` is scanned
   recursively, so nothing but agents may live under it.
   ✅ Realized (2.8.0): always-on rules are injected by the hook and installed as files by
   `/shipkit:setup`; knowledge bases are `user-invocable: false` skills; the map template is
   inlined in the archivist.

---

## 1.3 — Hardening (non-breaking) — ✅ SHIPPED 2026-07-04 as 1.3.0

All five items below landed (the fork-interactivity audit found **nine** affected skills, not
three — including `/unsetup`, whose destructive-restore confirmation ran where the user could
never see it). Remaining from the review: the 2.0 items, plus the 1.3 deprecation notices for
the cut-bucket skills, which are deferred until the cut-vs-split decision (see 2.0 item 6).

Ordered; each item was small and independently shippable with its own changelog entry.

### 1. Fix fork-interactivity bugs (live bugs — first)

At least three skills run in `context: fork` but assume interactive checkpoints, which
subagents cannot do:

- **`/setup`** — asks project purpose, branch prefix, PR preference, backup preserve/delete.
  Fix: drop `context: fork`. One-time operation; inline context cost is acceptable and its
  questions must reach the user.
- **`/plan`** — three AskUserQuestion approval checkpoints (PRD → spec → tasks).
  Fix: run inline, delegate Phase-2 codebase research to `codebase-explorer`. Interactive
  checkpoints stay where they belong; context-thinness stays where it matters.
- **`/qa`** — "probing questions before writing tests."
  Fix: same split — interactive phases inline, research delegated.

Audit all remaining forked skills for the same assumption. Add a lint rule (below): a skill
with `context: fork` must not mention AskUserQuestion, checkpoints, or "ask the user."

### 2. Plugin lint + CI (second — everything after it gets caught by it)

Dependency-free `scripts/lint.sh` (bash + small python for YAML). Checks:

- Frontmatter parses and has required fields for every skill/agent.
- Every `@reference.md` / `@templates/...` reference resolves.
- `agents/` contains only real agents (the actual 1.2.1 template-as-bogus-agent bug class).
- `plugin.json` / `marketplace.json` versions match; CHANGELOG has an entry for the version.
- No machine-specific absolute paths (`/Users/...`).
- Rule `paths:` globs are valid.
- Fork-interactivity rule from item 1.

Wire into CI (`.github/workflows/lint.yml`); document `./scripts/lint.sh` as the
pre-release step.

### 3. Map-freshness hook

`hooks/hooks.json` with a `SessionStart` hook running `scripts/check-map-freshness.sh`:

- Extract the SHA stamp from `PROJECT_MAP.md`.
- `git rev-list <sha>..HEAD --count` — if the map is ≥ N commits stale (default ~20), **or**
  a dependency manifest changed since the stamp, print one line:
  `PROJECT_MAP.md is N commits stale — /shipkit:map refresh`.
- Milliseconds of cost, no dependencies, silent when fresh.

Also: add a `mapped-at` SHA column to the project registry so `eve` can flag stale rows per
project in portfolio answers.

### 4. Genericize the examples

`eve.md`'s grep examples reflect one specific portfolio (Hetzner/Kamal/Oban/LiveView) and can
mislead other users' sweeps. Replace with a multi-ecosystem **signal cheat-sheet**, explicitly
labeled non-exhaustive:

- Deploy: `fly.toml`, `vercel.json`, `render.yaml`, `wrangler.toml`, `config/deploy.yml`,
  Dockerfile + CI configs.
- Background jobs: sidekiq / oban / celery / bullmq / river.
- …same pattern for framework versions, payment providers, etc.

Generic project names in the registry template. The lint's absolute-path check prevents
regressions.

### 5. Soften and single-source the workflow

- `rules/shipkit.md` becomes the **only** place the default workflow is defined; `/plan` and
  `/tdd` reference it instead of restating it.
- Reword "BDD is not optional" → "prefer behavior-focused tests for user-facing features."
  Prescriptive LLM rules degrade over long sessions and alienate users who don't share the
  conviction.
- Make intensity a **setup choice**: `/setup` asks "workflow style: strict TDD / test-first
  default / lightweight" and writes the matching CLAUDE.md section. Strict TDD stays fully
  available (the `/tdd` skill and setup option) — it just stops being installed into
  strangers' projects as law.

---

## 2.0 — Repositioning (breaking) — ✅ SHIPPED 2026-07-04 as 2.0.0

Decision made: **hard cut**, not a two-plugin split. The five cut skills point to native
equivalents in the CHANGELOG; `v1.3.0` is tagged for anyone who relied on them. Registry v2
landed with `Stack` / `Deploys To` columns. The portfolio version/dependency matrix and
consolidation report shipped as **2.1.0** (`/shipkit:ask --all matrix <target>` and
`--all consolidate`) — the review's seven findings are now fully addressed.

Resolved in 3.1.0: the project moved to GitHub (the Codeberg repo is archived and redirects),
so the invite-gated Woodpecker plan is moot. Structural lint now runs on every push and PR via
`.github/workflows/lint.yml`. The behavioural suite (`./scripts/smoke.sh`) needs a logged-in
`claude` CLI and real model calls, so it remains a pre-release step run by hand.

### 6. Triage the 21 skills

Three buckets:

| Bucket | Skills | Action |
|--------|--------|--------|
| **Core** (headline, model-invocable) | `ask`, `map`, `setup`, `unsetup`, `update-rules`, `context-audit` | Keep — the knowledge layer + its hygiene tools |
| **Demote** | `debug`, `tdd`, `qa`, `ui-ux`, `humanize`, `ai-feature`, `legacy-audit`, `migration-plan`, `explain-system`, `walkthrough` | `disable-model-invocation: true` — removes the description from context until invoked, cutting the per-session context tax and stopping auto-trigger surprises |
| **Cut** (deprecation pointers) | `plan` (→ native plan mode), `review-my-code` (→ native `/code-review`; keep the 8-lens KB), `test`, `use-library`, `onboard` (→ `/init` + Explore agents) | Deprecate in 1.3 docs, remove in 2.0 |

Preferred structure: `marketplace.json` supports multiple plugins from one repo. Split into
**`shipkit`** (the knowledge layer) and **`shipkit-workflows`** (the methodology skills).
Nothing is deleted; users opt into the opinionated half; the core plugin's pitch becomes one
sentence.

### 7. Double down on eve (the moat)

Eve lives *outside* any single repo — native project memory can't easily replicate a
portfolio view. Invest there:

- **Registry v2:** add stack, deploy-target, and mapped-at-SHA columns so many single-fact
  sweeps are answered from the registry alone — zero repo reads, cheaper than the current
  grep fast path.
- **New portfolio capabilities:** version/dependency matrix ("which repos are on Rails
  < 7.1?", vulnerable-dependency sweeps), consolidation report (duplicated patterns across
  repos).
- **Hedge platform risk deliberately:** keep `PROJECT_MAP.md` and the registry as plain,
  documented markdown artifacts. If Claude Code ships native cross-session memory, shipkit's
  artifacts become its best-structured input rather than roadkill — say so in the README.

### Migration

- 1.3 marks the cut-bucket skills deprecated in README/GUIDE with pointers to native
  equivalents.
- 2.0 performs the split/cut in one release, with a migration note surfaced by `/setup` and a
  README rewritten around the knowledge-layer pitch.

---

## 2.5 — Spec-Driven Development + Decision Records — ✅ SHIPPED 2026-07-07 (2.5.0 + 2.6.0)

Full design: [`docs/design/spec-driven-development.md`](docs/design/spec-driven-development.md).
Written 2026-07-07. **Shipped across two releases:** 2.5.0 (the SDD core) and 2.6.0 (completion).
All four design open-questions are now settled (see the design doc §7). What landed:

- **2.5.0** — the always-on `spec-driven` + `decisions` rules; `/shipkit:spec` (the three
  questions → `.shipkit/specs/<feature>/`, EARS requirements, design-as-decision-records);
  `grandfather`/`eve`/`archivist` taught to read `.shipkit/`; the spec-drift freshness hook.
- **2.6.0** — `/shipkit:decide` (standalone five-part decision capture with a concrete
  falsifiability clause); the registry `Active Specs` column so `eve` sees open specs across the
  portfolio; an explicit guard that `/unsetup` never deletes `.shipkit/`; and narrated capability
  playbooks (new-repo / legacy-repo / elders) plus a "How Shipkit Works" automatic-vs-invoked
  section in the docs.

The original proposal follows, kept for the rationale.

**The gap.** `PROJECT_MAP.md` looks backward (what exists, where). Shipkit has no forward-looking
artifact (what we're *about* to build) and no durable **narrative of decisions** (the "why" the
README's Episodic-memory section explicitly calls out as missing). This item adds both, as new
classes of verified, elder-readable artifact — **extending the knowledge layer forward in time,
not re-adding a methodology bundle.**

**Positioning guardrail.** 2.0 deliberately cut the old `/plan` skill to stop being a methodology
bundle. This must NOT walk that back: no port of Spec Kit's seven `/speckit.*` commands, no
workflow that overlaps native Plan Mode. Specs and decisions are *artifacts the elders read*, and
the discipline is carried by always-on **rules** that ride the existing trivial-vs-non-trivial
split — not by a command chain.

### The model — three questions (user-facing)

1. **What are we building?** → `spec.md`, requirements in **EARS notation** (default, prose-escapable).
2. **How should it work?** → `design.md`, written **as decision records** (below).
3. **How will we know it's done?** → acceptance criteria as **tests** (TDD/BDD-first). Each EARS
   `shall` maps 1:1 to a behavior-focused test. SDD sits *above* TDD: the spec says what to test.

Artifacts live under a single dotted root, `.shipkit/specs/<feature-slug>/`, one folder per
feature, SHA-stamped like the map so drift is detectable. `.shipkit/` is the canonical home for
all shipkit-generated docs — one place humans, the elders, and MemPalace all reference.

### Decision records — the five-part format (the spine)

Every "how" answer is a decision. Records use five parts, in order: **Context · Alternatives (≥2
real) · Case for · Case against (the honest cost of your own choice) · Decision + falsifiability
clause.** The **falsifiability clause** — a concrete, checkable "I'd reverse this if ___" — is the
novel piece: it makes decisions *queryable for staleness* ("chose SQLite because <10k users; now
at 40k" → fired). Hard rule: the clause must be a metric/event/threshold, never a vague hedge —
the guard against LLM-generated hollow honesty, enforced like `explain-system`'s zero-UNCERTAIN
gate. Lives inline in a spec's `design.md` (feature-scoped) or standalone
`.shipkit/decisions/NNNN-*.md` (project-wide). The standalone log is the map's counterpart:
map = *what/where*, log = *why*.

### Reuse (minimal new surface)

- **Rules** (the "effortless" property): `rules/spec-driven.md` + `rules/decisions.md` fire the
  discipline automatically on non-trivial work — no command to memorize; a typo never gets specced.
- **Skills:** one thin `/shipkit:spec` (inline, interviews Q1→Q2→Q3, delegates research to
  `codebase-explorer`, native Plan Mode as the review gate). `/shipkit:decide` optional — ship the
  rule first, add the skill only if capture proves unreliable.
- **Agents:** teach `grandfather`/`eve` that `specs/` + the decision log are first-class sources
  (enables "what's next?", "why X?", and "which decisions are now falsified?"); `archivist` links
  active specs/decisions from the map. Structured records are preferred over fuzzy MemPalace recall
  for "why" questions (verified > recalled) — complementary, not competing.
- **Hook:** extend `check-map-freshness.sh` (one proven mechanism) to flag specs whose code has
  drifted and, cheaply, surface fired falsifiability clauses at session start.

### Build order (each independently shippable)

Rules → agent reads → `/shipkit:spec` → hook extension → `/shipkit:decide` (if needed) → docs.
See the design doc §7 for the open decisions (record home, skill-vs-rule, one-hook-vs-two, EARS
strictness — the last settled as *default, escapable*).

---

## 2.7 — One-command episodic-memory setup — ✅ SHIPPED 2026-07-08 as 2.7.0

**The gap.** MemPalace (the optional decision-recall store the elders use) had thorough but fully
**manual** onboarding — install, register, restart, backfill — and `/shipkit:setup` never
mentioned it. The worst friction was hand-deriving the `~/.claude/projects/-Users-...` transcript
path, which users got wrong.

**What shipped.** `/shipkit:connect-memory` — an inline skill that sets it up end-to-end: detects
what's already done and skips it, installs via `uv`/`pipx` if missing, registers at user scope,
**auto-derives the transcript directory**, splits concatenated transcripts, backfills this
project's history (dry-run first, then real), and reminds you to restart Claude Code. `/shipkit:setup`
now points users to it; README/GUIDE lead with the command and keep the manual steps as a fallback.

**Positioning held.** MemPalace stays opt-in and **unbundled** (a separate package + ~300 MB
model) — the base plugin remains dependency-free. This only automates the setup the docs already
described by hand; skip it and the elders fall back to git history, nothing breaks.

---

## 2.8 — Make the automatic tier real — ✅ SHIPPED 2026-09-14 as 2.8.0

**The gap.** A full audit of 2.7.0 against Claude Code 2.1.270 (binary loader list, nonce tests
with `--plugin-dir`, two live archivist runs) found that the plugin-root `rules/` and
`knowledge/` directories are not plugin components, so the 9 rules and 2 knowledge bases never
entered a session; that `agents/templates/` registered as a bogus agent; that `connect-memory`
derived the wrong transcript path for `_`/`.` paths; and that `/setup` had no way to find
`stacks/` or fill its placeholders.

**What shipped.** The session hook (`scripts/session-start.sh`) now carries the plugin root and
the three always-on rules; `/shipkit:setup` installs all 9 rules as files under
`.claude/rules/shipkit/` (the only way path-scoped rules can work); knowledge bases became
on-demand skills; the template moved into `archivist.md`; the transcript-path, hook-regex,
dead-fallback, `explain-system`, `context-audit` and doc-drift findings were fixed; and the
lint gained checks for every bug class the audit found. Full list in the CHANGELOG.

**Positioning held.** Nothing was added to the skill surface. The audit's scope recommendations
(the methodology skills that dilute the knowledge-layer identity; the two-plugin split from
item 6) remain open and are the natural next release.

---

## 2.9 — Deterministic installs, smoke test, lighter discipline — ✅ SHIPPED 2026-09-14 as 2.9.0

**The gap.** After 2.8 the installs still depended on the model following a 20-row table by
hand; the platform assumptions the plugin rests on (10K per-hook cap, recursive `agents/`,
`.claude/rules/` loading) were checked only by one-off nonce tests in a chat; installed rule
copies rotted after a plugin upgrade; spec-driven ceremony fired at full strength even for
`lightweight` projects; setup's CLAUDE.md was mostly generic boilerplate the rules already
carried; and four small inconsistencies remained (agent `memory:` fields, `.gitignore`,
`lessons.md` duplicating native memory, walkthrough on the Haiku explorer).

**What shipped.** `install-rules.sh` / `install-stack.sh` (copy + substitute + fail on leftover
placeholders + version stamp); `scripts/smoke.sh` (eight live checks, run before tagging); the
stale-installed-rules nudge in the session hook; `spec-driven` honours `Workflow style:
lightweight`; a project-facts-only CLAUDE.md template with the generic guidance moved into the
always-on `shipkit` rule; `lessons.md` retired in favour of Claude Code's native memory; agent
`memory:` fields dropped; the `tracer` agent for `/shipkit:walkthrough`; `.gitignore` scoped to
the repo root.

**Still open.** The two-plugin split (item 6) and the methodology-skill scope question. The
commit rule's no-trailer stance was deliberately left as is.

---

## 2.10 — Composable stacks — ✅ SHIPPED 2026-09-14 as 2.10.0

Full design: [`docs/design/two-plugin-split.md`](docs/design/two-plugin-split.md) §3, written
2026-09-14 alongside the split plan and shipped first because it is non-breaking.

**The gap.** `/shipkit:setup` assumed a project had exactly **one** stack, and the overlays were
web-framework shaped. A Rails + Hotwire + React app got whichever overlay matched first. Worse,
the three stacks doing the most work in practice had no rules at all: **Hotwire** (no rule fired
when editing a Stimulus controller or a Turbo Stream template), **LiveView** (nothing on `.heex`
or `lib/*_web/live/**`, so the lifecycle traps went unmentioned), and **ML/AI in Python** (no
notebook, experiment, or data-handling rules whatsoever).

**What shipped.** Overlays became composable — one base plus any number of add-ons, detected as
a set and installed with one `install-stack.sh` run each (no script change was needed). Four new
overlays: `hotwire`, `liveview`, `oban`, `ml`. `react` became an add-on whose primary pairing is
Rails, with an Inertia/Vite integration section. The elders learned the matching signals and the
map gained two optional sections (*Frontend interaction model*, *Data & models*). Full list in
the CHANGELOG.

**Positioning held.** No new skills, no new agents, no learning content — system design and
DS&A theory belong to the separate `bodhikit` tutor plugin, while shipkit's contribution is
verified explanations of *real* systems via `/shipkit:explain-system` and `/shipkit:walkthrough`.

**Next.** 3.0 — the two-plugin split (item 6), per the same design doc §1–2 and §4.

---

## 3.0 — The two-plugin split — ✅ SHIPPED 2026-09-14 as 3.0.0

Full design: [`docs/design/two-plugin-split.md`](docs/design/two-plugin-split.md) §1–2, §4.
**This closes item 6**, open since the 2.0 repositioning chose a hard cut over a split.

**What shipped.** The repo became a marketplace of two plugins: `shipkit` (12 skills, 5 agents,
9 rules, 10 stack overlays, the session hook) and `shipkit-workflows` (6 skills, 1 knowledge
base, 1 agent). The dividing rule is *core produces, reads or installs knowledge artifacts;
workflows tell Claude how to do the work* — sharper than "how opinionated is it", which every
reviewer draws differently. Each half stands alone: the eight cross-references became soft
references or self-contained fallbacks, and no plugin dependency is declared.

**Also cut**, for the reason 2.0 cut five skills — do not ship what the platform ships:
`/shipkit:ui-ux` and `ui-ux-standards` (the official `frontend-design` plugin covers it; the
path-scoped rule stays with an inline WCAG 2.2 AA baseline) and `/shipkit:ai-feature` (the
built-in `claude-api` skill covers the SDK; `ai-rails` stays in the Rails overlay).

**Still open.** Whether the nine rules belong wholly in core (recommended, with a falsifiability
clause in the design doc §1) and where the stack overlay skills should live (design doc §5).
Both are reversible and neither blocks anything.

---

## Origin

This roadmap came out of an honest design review (2026-07-03) whose seven findings map to the
items above: (1) skill breadth dilutes identity → item 6; (2) thin moat → item 7; (3) map
staleness → item 3; (4) over-prescriptive workflow → item 5; (5) author-specific examples →
item 4; (6) no plugin validation → item 2; (7) fork/interactivity mismatch → item 1.
