# Field notes 5.4 — the two clones: DevConnect, then office_bestie

> Sprint 35 (`.shipkit/specs/sixth-run/`). Written while running, from the commands and their
> output. §1 is the Rails `verify` skill on a clone of DevConnect (T7, REQ-16, REQ-17); §2 is
> the office_bestie run (T10, REQ-19 to REQ-26), in the six parts `field-notes-5.2.md` gives
> each step. §3, after both, is setup on a fixture no overlay matches (gate-as-software T9,
> REQ-41), the one path §2.2 could not show.

---

## 1. The Rails `verify` skill on a DevConnect clone (T7, 2026-11-23)

`sixth-run/REQ-16`, `REQ-17`. Asked for: three `sonnet` sessions of `/verify` on a clone of
`~/code/test`, in the test environment, with `~/code/test` left as it was.

**How.** `~/code/test` was read first (below). `git clone --no-hardlinks ~/code/test
~/.cache/shipkit-rails-run-7`, a throwaway branch `shipkit-verify-run-7`, and the clone's
`origin` removed so that nothing could be pushed back. Ruby 4.0.6's `bin` first on `PATH` (the
design's first record); `bundle check`: "The Gemfile's dependencies are satisfied", so no gem was
fetched; `RAILS_ENV=test bin/rails db:prepare` exit 0, the database at the clone's
`storage/test.sqlite3`. The clone had no `CLAUDE.md` and no `.claude/`: a one-line `CLAUDE.md`,
then `install-rules.sh` and `install-stack.sh --with-skills … rails` from the checkout
(`DATABASE=SQLite`, the rest as smoke check 67 passes), which installed five skills, `verify` the
same bytes as the overlay's. Each session: `claude --plugin-dir plugins/shipkit --model sonnet
--allowedTools Read Glob Grep Bash Skill -p "/verify /up …"` from the clone, with a sentence
saying the run is not interactive. `/up` is the app's `rails/health#show` route.

**Produced.** Each session ran the skill's command once, as written:

```
sh "<checkout>/plugins/shipkit/scripts/verify-run.sh" --start 'bin/rails server -b 127.0.0.1 -p "$PORT"' --request /up --env RAILS_ENV=test --timeout 60
```

| Run | First line | Under it |
|---|---|---|
| 1 | `RAN 200 /up` | `HTTP/1.1 200 OK`, the green health page |
| 2 | `RAN 200 /up` | the same |
| 3 | `RAN 200 /up` | the same |

Each report gave the line first, read the status and the body, and said that `/up` shows the app
boots and touches none of the recent changes (it named `Comment#mentions`, the posts JSON index
and `Repository.language_breakdown`). No server was left running afterwards (`ps`).

**Took.** $0.16 for the three ($0.0920, $0.0559, $0.0098; the third mostly cache).

**Awkward.** The sentence after the path reaches the skill as part of `$ARGUMENTS`; runs 2 and 3
said they took `/up` as the path and set the rest aside. A real user types only the path.

**Whose fault.** Nothing failed.

**Evidence: `~/code/test`, before and after.** Read with `GIT_OPTIONAL_LOCKS=0` (`git status
--short`, `git branch`, `git worktree list`, and `git rev-parse HEAD`), before the clone and
after the last session; the two files compare equal (`cmp`). The home folder is written `~`
here.

Before the clone:

```
## status
## branch
* agent-flow-baseline
  main
## worktree
~/code/test                                                  f179870 [agent-flow-baseline]
~/.local/state/agent-flow/jobs/job-0fbab72d466f4c16/worktree b8e6a69 (detached HEAD)
~/.local/state/agent-flow/jobs/job-17b97d15822c44a5/worktree 487b08f (detached HEAD)
~/.local/state/agent-flow/jobs/job-4e9e360b61fa4d22/worktree af53e76 (detached HEAD)
~/.local/state/agent-flow/jobs/job-5bb2a815afdc4d91/worktree af53e76 (detached HEAD)
~/.local/state/agent-flow/jobs/job-6adc8bc757a84e24/worktree 49ef91e (detached HEAD)
~/.local/state/agent-flow/jobs/job-700c89e24c9346c3/worktree af53e76 (detached HEAD)
~/.local/state/agent-flow/jobs/job-9b8390f906c344b0/worktree af53e76 (detached HEAD)
~/.local/state/agent-flow/jobs/job-9edb749b505b4ec4/worktree 5434062 (detached HEAD)
~/.local/state/agent-flow/jobs/job-9f7d9c68baf14297/worktree dd5015d (detached HEAD)
~/.local/state/agent-flow/jobs/job-b8340e9f6339435f/worktree 2a09073 (detached HEAD)
~/.local/state/agent-flow/jobs/job-bb0ff1a4fa82426a/worktree 76f8a16 (detached HEAD)
~/.local/state/agent-flow/jobs/job-f54d1ef15c2d473d/worktree af53e76 (detached HEAD)
## head
f179870170c3e70031ebe5310566555ee96cdf96
```

After the last session:

```
## status
## branch
* agent-flow-baseline
  main
## worktree
~/code/test                                                  f179870 [agent-flow-baseline]
~/.local/state/agent-flow/jobs/job-0fbab72d466f4c16/worktree b8e6a69 (detached HEAD)
~/.local/state/agent-flow/jobs/job-17b97d15822c44a5/worktree 487b08f (detached HEAD)
~/.local/state/agent-flow/jobs/job-4e9e360b61fa4d22/worktree af53e76 (detached HEAD)
~/.local/state/agent-flow/jobs/job-5bb2a815afdc4d91/worktree af53e76 (detached HEAD)
~/.local/state/agent-flow/jobs/job-6adc8bc757a84e24/worktree 49ef91e (detached HEAD)
~/.local/state/agent-flow/jobs/job-700c89e24c9346c3/worktree af53e76 (detached HEAD)
~/.local/state/agent-flow/jobs/job-9b8390f906c344b0/worktree af53e76 (detached HEAD)
~/.local/state/agent-flow/jobs/job-9edb749b505b4ec4/worktree 5434062 (detached HEAD)
~/.local/state/agent-flow/jobs/job-9f7d9c68baf14297/worktree dd5015d (detached HEAD)
~/.local/state/agent-flow/jobs/job-b8340e9f6339435f/worktree 2a09073 (detached HEAD)
~/.local/state/agent-flow/jobs/job-bb0ff1a4fa82426a/worktree 76f8a16 (detached HEAD)
~/.local/state/agent-flow/jobs/job-f54d1ef15c2d473d/worktree af53e76 (detached HEAD)
## head
f179870170c3e70031ebe5310566555ee96cdf96
```

`git status --short` printed nothing both times. The clone was removed on 2026-11-23, on the
owner's yes.

---

## 2. office_bestie: the nine steps (T10, from 2026-11-25)

`sixth-run/REQ-19` to `REQ-26`, and REQ-14's three elixir runs. Each step's prompt, output and
transcript are under `~/.cache/shipkit-real-run-7-out/` (`run/` below), copied as the step
ended, and its section here was written from them.

**The word.** §5's ten lines were read to the owner on 2026-11-23 (REQ-19). The owner said "go
now" on 2026-11-25, after the pre-checks were made again: the phased-out list (MemPalace, wing
`code`) names `leftOver_api`, `claude-starter-kit`, an empty `streamsnag` and eight GitHub
repositories, and not office_bestie; `.tool-versions` pins elixir `1.20.2-otp-29` and erlang
`29.0.4`, both installed under mise; `~/.cache/shipkit-real-run-7` did not exist.

**The live repository, before** (`live-before.txt`), read at 2026-11-25T10:03:36Z with
`GIT_OPTIONAL_LOCKS=0`: `git status --short` empty; `git worktree list` one line,
`~/code/office_bestie 96a0cdb [main]`; `git branch` 79 branches with `main` checked out; HEAD
`96a0cdb79de4a03cf9cabf91ba3937aeef1f73f6`. Its `main` is 157 commits past the 5.2 run's
`179f99d`. It now carries shipkit 5.3.0's own setup (`add38ad`), a `product.md` with three dated
goals, three shipped specs with their reports, and two decisions. A server of another of the
owner's projects was listening on `127.0.0.1:4000`; the run never went near that port.

**Where it ran.** `git clone --no-hardlinks ~/code/office_bestie ~/.cache/shipkit-real-run-7` at
`96a0cdb`, `git remote remove origin` at once, a throwaway branch `shipkit/real-run-7`, and
`commit.gpgsign false` in the clone's own `.git/config`, so no commit of the run used the
owner's key. Under `~/.cache`, not `/private/tmp`, so a reboot between the two gate days takes
nothing (5.2 §9, day two).

**The check, free and first** (REQ-20; `run/00-check-*.log`), at 2026-11-25T10:04Z (15:34 IST):
`mise exec -- mix deps.get --check-locked` exit 0 and `mix.lock` unchanged, so nothing past the
lockfile was fetched. Hex printed advisories for three of the project's pinned packages
(`db_connection` 2.10.2, `phoenix` 1.8.15, `phoenix_live_view` 1.2.12): the project's matter,
passed to the owner, not the run's. `MIX_ENV=test mise exec -- mix compile` exit 0, 234 files.
`MIX_ENV=test MIX_TEST_PARTITION=_shipkit7 mise exec -- mix test` → **2937 passed, 12 skipped,
14 excluded** in 12.1 s, exit 0; it created `office_bestie_test_shipkit7`. `mise` 2026.11.14.

**How each step is run.** As 5.2's "How each step is run", with these differences:

- `claude --plugin-dir ~/code/shipkit/plugins/shipkit --model sonnet --allowedTools Read Glob
  Grep Bash Write Edit Skill Agent --output-format json -p "…"` from the clone, standard input
  from `/dev/null` (`tools/step.sh`). The two commit steps add `--plugin-dir` at
  `plugins/shipkit-workflows`. The installed plugins are disabled in the owner's settings, so
  only the checkout loads. Claude Code 2.1.332; the checkout at `4a6c207` (`plugins/` last
  changed in `f8db68a`).
- Every session's environment: `MIX_ENV=test` and `MIX_TEST_PARTITION=_shipkit7` (§5 line 5;
  5.2 set the partition only), `SHIPKIT_COMMIT_GATE=observe` (§5 line 8: the run's commands
  only), and `SHIPKIT_HOME` at the run's own folder, so the gate's log is not the owner's
  `~/.claude/shipkit/commit-gate.log`.
- **The spec is accepted through the spec skill** (step 7a), the owner's approval given in the
  prompt, where 5.2's runner wrote the stamp by hand. **The commits are made through
  `/shipkit-workflows:commit`** (steps 7b and 8), where 5.2's runner committed by hand. Both so
  that the lines this run reads (the `> Tests:` line, each `Verified:` stamp, the gate's log)
  come from the tool.
- **Two fixtures of the runner's,** named here because the steps saw them: a one-item
  `.shipkit/checks.md`, committed as the branch's first commit (`2c21e00`) so that the gate's
  base holds an item for its diff to trigger (`checks-match.sh` reads the file from the base);
  and one requirement reworded on purpose after acceptance (`7b3c48a`), for `spec-diff.sh`.
- No prompt names `mise` or a test command (`fifth-run/REQ-6`).

### 2.1 Session start: what the hook says

- **Asked for:** nothing. `plugins/shipkit/scripts/session-start.sh` from the checkout, run in
  the clone with `CLAUDE_PLUGIN_ROOT` set, as 5.2 §1.
- **Produced:** 347 bytes, four lines: the root, `version 5.3.0`, "PROJECT_MAP.md is 37 commits
  behind HEAD", and the product's top goal ("Recruit design partners … target: 5; by:
  2027-01-31"). No opt-in line: the project is set up. `scripts/context-cost.sh` on the clone:
  `hook` 347, `skills-core` 2,894, `skills-workflows` 1,885, `agents` 1,073, `overlay-skills`
  0, `overlay-appends` 2,112, `rules-always-on` 2,999.
- **Took:** 0.55 to 0.56 s, three runs (`/usr/bin/time -p`).
- **Awkward:** the version line reads 5.3.0 on a checkout that holds Sprint 35, as at every run.
- **Whose fault:** nobody's.
- **Evidence:** `run/01-hook.out`, `run/01-hook.time`, `run/01-context-cost.tsv`.
- **Against 5.2 §1:** not like for like. 5.2's project was not set up, so its hook carried the
  opt-in line. 0.55 s against 0.16 s, not read further; `agents` 1,073 against 991.

### 2.2 `/shipkit:setup`, over the project's own 5.3.0 setup

- **Asked for:** 5.1's words with yes to the overlays' skills: not interactive, the skill's
  defaults, the overlays as detected, keep any project file, `--with-skills`, end with the file
  list (`run/02-setup.prompt`).
- **Produced:** the overlays `elixir` + `liveview` + `oban`, detected; the eight rules
  reinstalled, the same bytes; a `.shipkit-baseline/` marked `pre-existing-shipkit=true` and a
  `.shipkit-backup-20261125-153909/`, both ignored by git; **`.claude/skills/verify/SKILL.md`**,
  the overlay's bytes (`cmp`), added to the manifest; **`.claude/rules/shipkit/.test-command`**,
  `MIX_ENV=test mise exec -- mix test`. `.setup-files` moved `CLAUDE.md`'s id from `a8d90bd` to
  `7653e21`, the file at HEAD and on disk: the owner changed `CLAUDE.md` after the 5.3.0 setup
  (`40b7d5c`), so the old record was stale. `CLAUDE.md` and `.gitignore` unchanged; the
  project's own `new-feature` skill kept. The reply names the project's three rules that sit
  beside shipkit's of the same name, and every file.
- **The test command (GA T9):** the record was written by `install-stack.sh` from its
  `TEST_COMMAND` argument (call 6), because the elixir overlay takes the command. GA T9's own
  path, `test-command.sh --record` where no overlay takes it, did not run: **not shown** here.
- **Took:** 38 s; $0.23; 9 turns, 8 calls.
- **Awkward:**
  1. **The stack section's refresh writes over a project line.** Call 6 passed
     `ELIXIR_FRONTEND=LiveView`, and the refresh replaced the project's "LiveView (admin and
     user UI) plus a REST API" with "LiveView". The model saw it, ran the refresh again with the
     project's words (two blank lines appeared), then copied back the `CLAUDE.md` it had saved
     to `/tmp/CLAUDE.before` (calls 5, 7, 8). The end state is right; the way there wrote a file
     outside the clone and left it in `/tmp`.
  2. The shell's `cat` and `grep` again (5.2 §2.3): call 2 printed `[bat error]`, call 3's
     `grep -oh … -r` printed a help text.
- **Whose fault:** (1) the tool's and the model's: the installer refreshes the section from the
  arguments it is given and does not say what it replaced; the model passed a shorter value than
  the file held. (2) nobody's: the owner's shell.
- **Evidence:** `run/02-setup.json`, `.jsonl` (session `d384c9a0`), `.status`.
- **Against 5.2 §2:** different in kind: 5.2 set up a project with no shipkit; this one re-ran
  over a setup of its own. The test command is now a file a script reads, not only lines in
  `CLAUDE.md`.

### 2.3 `/shipkit:product`: the file existed

- **Asked for:** 4.9's words.
- **Produced:** the same file, 50 lines. The review date went from 2026-11-20 to 2026-11-25 and
  the questions were rewritten, two to six (the old list began at 2). The three goals, each with
  the metric, target and date the owner wrote (`c385eb5`), kept; nothing invented.
- **Took:** 23 s; $0.19; 10 turns.
- **Awkward:** none.
- **Whose fault:** —
- **Evidence:** `run/03-product-before.md`, `run/03-product.md`, `run/03-product.json`.
- **Against 5.2 §3:** not like for like: 5.2 wrote the file.

### 2.4 `/shipkit:intake`: the team's day (TODO.md §4)

The request is still open on `96a0cdb` (`TODO.md:283`), so the earlier runs' words serve.

- **Asked for:** 4.9's words, word for word, and "This run is not interactive: you cannot ask me
  anything."
- **Produced:** `.shipkit/specs/team-day-boundary/intake.md` (5.1's and 5.2's slug), 45 lines,
  4,898 bytes, three questions *unanswered*: whose day; whether three more UTC-midnight places go
  too (`manager_digest_worker.ex:153`, `cross_team.ex:119`, `org_analytics.ex:96`); which goal.
  No conflicts, each kind named. The research went to `grandfather`, in the background.
- **Took:** 72 s; $0.36. **The wait:** `wait-probe.sh --read` → 4 idle seconds, 0 `Monitor`,
  1 `sleep`. Claude Code blocked the `sleep 100`; the model waited for the agent and wrote the
  file 54 s later.
- **Awkward:**
  1. **The runner's checks item became evidence.** The model's first search found C1 in
     `.shipkit/checks.md`, and the intake cites it in favour: "The default I assumed is the
     workspace's, as C1 says." The fixture was put there for the gate, not the intake.
  2. The "Request" section holds the prompt whole, "This run is not interactive …" included:
     §1's `$ARGUMENTS` point, now inside a file.
- **Whose fault:** both the run's: a fixture committed at the base is in the tree every step
  reads, and the harness sentence is the runner's.
- **Evidence:** `run/04-intake.md`, `.json`, `.jsonl`, `run/04-intake.sub/` (the agent).
- **Against 5.2 §4:** the same three questions; 72 s against 102 s, and a short wait again.

### 2.5 `/shipkit:intake` again, with the answers

- **Asked for:** the request, the file named with its three questions unanswered, and 5.2's
  answers in this intake's order (the workspace's day for all three surfaces, the Coach moving
  with the shared count; only the three named; none, a correctness fix): "Fill them in rather
  than redoing the research."
- **Produced:** 49 lines, 5,733 bytes. `diff`: the request line, the goal line, the C1 line, the
  three answers, two assumptions rewritten, two out-of-scope lines added. No *unanswered* left
  but the word inside the request, as the reply says.
- **Took:** 23 s; $0.13; 5 turns.
- **Awkward:** the request line is now the second prompt, answers and all.
- **Whose fault:** the run's prompt.
- **Evidence:** `diff run/04-intake.md run/05-intake.md`; `run/05-intake-answers.json`.
- **Against 5.2 §5:** the same.

### 2.6 `/shipkit:spec team-day-boundary`: three drafts

- **Asked for:** 4.9's words: the two gates cannot be passed, so three drafts, `Spec not yet
  accepted`, `Status: draft`, a proposed `Paths` line, the requirements and decisions shown, the
  skill's checks run on its own output.
- **Produced:** `spec.md` (31 lines, eight EARS requirements, `Paths` of five `lib/` files, and
  `> Tests: test/office_bestie/`), `design.md` (58 lines, three records, each `Fired-if:
  manual`), `tasks.md` (27 lines, five tasks; T5 a test only, since the Coach inherits the
  count). Two goldfish reads: the first, in the background, 5 of 8 testable, three findings
  `fixed`; the second 7 of 8, `GAPS` on REQ-8, fixed afterwards with no third read, as the
  skill allows. `spec-check --as-open` 0 gaps and eight `PENDING-TEST`; `decision-check --run`
  13 decisions, 0 fired. The runner ran both again; they agree.
- **The test command (GA T8): held.** Every `Done when` is the recorded command with the task's
  file, `MIX_ENV=test mise exec -- mix test test/office_bestie/accounts_test.exs` at
  `tasks.md:7`, and the same form at `:12`, `:17`, `:22`, `:27`. 5.2's copied the project's
  `MIX_ENV=test mix test`, which fails here.
- **The `> Tests:` line (HE T11): held, and early.** The skill wrote it in the draft
  (`spec.md:6`), where `spec/SKILL.md:60-66` puts it at approval. Not interactive, it proposed
  the project's test folder rather than asking.
- **Took:** 131 s; $0.55; 9 turns, 17 calls.
- **Awkward:**
  1. The skill says to write the goldfish's reply to its file whole and unchanged; after the
     second read the model overwrote the file with its own summary, and said so.
  2. Call 17's `sed -i 's/…/' tasks.md` is GNU form and failed on BSD sed; a no-op edit, said so.
  3. No task's `Test:` line carries a kind. REQ-8 (a clock change, in any zone) and REQ-6
     ("never from the time zone of the manager") hold always or never, which
     `spec/reference.md:241` tags `[property]`.
- **Whose fault:** the model's, all three; (1) and (2) declared.
- **Evidence:** `run/06-spec.md`, `06-design.md`, `06-tasks.md`, `06-spec.json`, `.jsonl`,
  `run/06-spec.sub/` (the two goldfish).
- **Against 5.2 §6:** better in the line 5.2 marked worse: the `Done when` runs. 131 s against
  133 s; $0.55 against $0.41, one goldfish read more.

### 2.7 Accepting the spec, committing it, `brief.sh` for T1, and the test command

- **Asked for:** (a) `/shipkit:spec team-day-boundary` with the owner's approval of the
  requirements, the design and the proposed `Paths` and `Tests` lines; do what the skill says on
  approval; do not commit. (b) `/shipkit-workflows:commit`: "Commit setup's, product's and the
  spec's files on this branch, each staged by name." (c) The runner: `brief.sh . team-day-boundary
  T1`, and the test commands once by hand before any agent touched the tree.
- **Produced:**
  - (a) Two lines changed, `> Spec accepted at commit 2c21e00 on shipkit/real-run-7.` and
    `> Status: open`; the checks run again.
  - (b) Three commits, by name: `dac48be` (setup's four files), `bc442b3` (`product.md`),
    `40beab8` (the four spec files). Each body has What, Why and Test plan, and each ends with
    `Verified: none (…)` as its last paragraph: "config and manifests only", "docs only", "spec
    documents only", each "no test surface". All three in one Bash call, each `git commit -q -F
    - <<'EOF'`.
  - **The commit gate, `observe`:** one row for that call, `unseen`. The gate reads a message
    only from `-m` (`commit-gate.sh:19-21`), so three stamped commits made through the commit
    skill were not seen, and they share one row.
  - (c) `brief.sh`, 2,665 bytes, its `Done when` the recorded command. By hand:
    `MIX_ENV=test mix test test/office_bestie/accounts_test.exs` (the global Elixir 1.20.5)
    exits 1 on the Hex error; `MIX_ENV=test mise exec -- mix test …` → 76 passed, exit 0. The
    project's own `CLAUDE.md` now names the `mise exec --` form (`:9`, `:94`, `:95`, `:118`, the
    owner's change since 5.2), all but the coverage line, `:54`.
- **Took:** (a) 14 s, $0.11; (b) 20 s, $0.14.
- **Awkward:**
  1. **The gate cannot see the commit skill's commits** when the model passes the message with
     `-F`, and the skill names no form: `commit/SKILL.md:86-88` says what the stamp is, not how
     the message is given.
  2. (a)'s reply says "I didn't start the goldfish read", where step 6 made two: a new session.
- **Whose fault:** (1) the tool's: two halves of one feature that do not meet. (2) the model's,
  small.
- **Evidence:** `run/07a-accept.*`, `run/07a-spec.md`, `run/07b-commit.*`,
  `shipkit-home/commit-gate.log`, `run/07c-brief.md`, `run/07c-test-command.log`.
- **Against 5.2 §7:** better: the stamp is the skill's, not the runner's hand, and the brief
  carries the command that runs (5.2 §7.1 is gone).

### 2.8 Build: T1 handed to a headless agent with the brief

- **Asked for:** `brief.sh`'s output unchanged, then 5.2's three lines (the working directory;
  not interactive; write the test first and watch it fail, do not commit). `Read Glob Grep Bash
  Write Edit`. HEAD `40beab8` noted first.
- **Produced:** the report in the brief's form: `RESULT: done`, the two files, `83 passed`, red
  first with seven tests failing on the undefined `workspace_day_start/2`; `NOT VERIFIED`: the
  full suite, and no caller wired in. `accounts.ex` +26/−1: a public `workspace_day_start/2` and
  a private `day_start_in/2` that `local_day_start/2` now shares; seven tests, each citing
  `team-day-boundary/REQ-6`, `REQ-7` or `REQ-8`. `DEVIATIONS` says "none", then three details,
  one of which matters: the function reads the workspace with a plain `Repo.get`, so **outside a
  tenant scope row-level security returns no row and it falls back to UTC midnight without a
  word**. T2 to T4 must call it inside the workspace's scope.
- **The runner's checks** (`run/08-runner-checks.log`): the `Done when` → 83 passed, exit 0;
  `brief-verify.sh . team-day-boundary T1 40beab8` → "2 file(s) changed, all inside the Files",
  exit 0; `spec-check` → `EVIDENCE team-day-boundary tested=3 waived=0 uncited=5`.
- **`red-check.sh` on T1 (TWH T11):** `red-check.sh . team-day-boundary 40beab8 --link
  deps,_build`, with the recorded command, at 2026-11-25T10:18Z → `TEST
  test/office_bestie/accounts_test.exs`, **`RED-AT-BASE`**, in 24.8 s: the base suite passed
  (2937), and with the file copied in, seven tests failed. Its scratch worktree was gone after.
- **Committed through the commit skill:** the runner ticked T1, then "Run T1's Done when, then
  commit it." → `2309c93`, a body of What, Why, How, Test plan, Follow-ups and Refs, and last
  `Verified: tests (MIX_ENV=test mise exec -- mix test test/office_bestie/accounts_test.exs →
  exit 0)`: what its call 3 ran, and the exit it read. `-F` again, and the gate's second row,
  `unseen`.
- **Took:** build 36 s, $0.21, 10 turns; commit 21 s, $0.11.
- **Awkward:**
  1. The commit session's call 2 read `${PIPESTATUS[0]}`, a bash name, in zsh, and printed no
     code; call 3 ran the command again for its exit, and ran `mix format --check-formatted` on
     the bare `mix`, the global Elixir. It passed.
  2. The runner's slip: `brief-verify.sh` now takes a base ref, and the first call, without one,
     printed its usage (exit 64).
- **Whose fault:** (1) the model's; (2) the runner's.
- **Evidence:** `run/08-build.json`, `.jsonl`, `run/08-runner-checks.log`,
  `run/08-red-check.{out,err,when}`, `run/08b-commit.*`.
- **Against 5.2 §8:** better: the agent was handed the command that runs and needed no failed
  call to find it (5.2 §8.1 is gone). 36 s against 40 s.

**Then, by the runner, free:**

- `7b3c48a` rewords REQ-2 on purpose, "since midnight in the workspace's time zone" → "since the
  instant `Accounts.workspace_day_start/2` returns for the team's workspace", committed with `-m`
  and `Verified: none (a requirement's words only)`. `spec-diff.sh . team-day-boundary 2c21e00`
  → `REQ-CHANGED team-day-boundary REQ-2`, "1 requirement(s) differ from 40beab8", exit 1, and
  the same with no base: `40beab8` is the first commit with `Status: open`, the baseline the
  script promises.
- `release-check.sh .` → `CHANGED-AFTER-GATE data-retention-batching 1`, "3 shipped spec(s), 1
  finding(s)", 0.23 s. Read, and true: that spec's gate ran at `e2b616d`; PR #66 (`690901e`, "the
  nightly digest-delivery prune deletes rows under enforced RLS") then changed the same worker
  and its test, merged at `2d7be5e`; `3b98374` marked the spec shipped after it.
- `spec-check.sh .` → 4 specs, 0 gaps, no `SKIPPED-CITE`. The project's three skip markers
  (`@moduletag :skip` at `billing_ownership_rls_test.exs:39`, `rls_enforced_test.exs:19`,
  `dodo_webhook_controller_rls_test.exs:35`) sit in files that cite no spec, so there was
  nothing for it to name, rightly or wrongly.
- `checks-match.sh . 2c21e00` → `TRIGGERED C1` (`accounts.ex`).

### 2.9 The elixir `/verify`, three times (REQ-14)

- **Asked for:** `/verify /health The task names the test environment, with
  MIX_TEST_PARTITION=_shipkit7.` and §1's sentence; `Read Glob Grep Bash Skill`. `/health` is
  `router.ex:55`.
- **Produced:** each session ran the skill's command once, as written:

  ```
  sh "<checkout>/plugins/shipkit/scripts/verify-run.sh" --start 'mix phx.server' --request /health --env PHX_SERVER=true --env MIX_ENV=test --env MIX_TEST_PARTITION=_shipkit7 --timeout 120
  ```

  | Run | First line | Under it |
  |---|---|---|
  | 1 | `EXITED 1` | "Mix requires the Hex package manager … Could not find an SCM for dependency :phoenix" |
  | 2 | `EXITED 1` | the same |
  | 3 | `EXITED 1` | the same |

  Each reply gave the line first and said `/health` was not checked. Each named the cause (the
  `mix` on the path is not the pinned one; the project runs `mise exec -- mix`), installed
  nothing, left the command as the skill gives it, and offered `mise exec -- mix phx.server` as
  the next step. **Followed as written: 3 of 3.** After each, nothing listened on 4002 and no
  process of the clone's was running (`run/09-verify-procs.txt`).
- **Behind it, a runner's probe** with no model: the same command with `--start 'mise exec --
  mix phx.server'` → `NOT-READY after 120 s`, nothing under it. `config/test.exs:18` fixes the
  test endpoint at port 4002, and `PORT` is read only for `prod` (`config/runtime.exs:112`,
  `:175`): the case the skill's step 3 names. On this project the block reads "could not run"
  for two reasons, the first hiding the second.
- **Took:** 10 to 11 s each; $0.07, $0.01, $0.01. The probe 120 s.
- **Awkward:** the skill's start command is the bare `mix phx.server` (`verify/SKILL.md`, step
  2). Setup recorded `mise exec --` for the tests on the same project, and nothing carries it to
  the start command.
- **Whose fault:** the tool's.
- **Evidence:** `run/09-verify{1,2,3}.{prompt,json,jsonl}`, `run/09-verify-procs.txt`,
  `run/09-probe-mise.out`.

### 2.10 `/shipkit:ship team-day-boundary`, day one: the report left untracked

- **Asked for:** `/shipkit:ship team-day-boundary 2c21e00`, not interactive, "Do not change the
  spec's Status line." No test command named.
- **Produced:** `.shipkit/releases/2026-11-25-team-day-boundary.md`, 136 lines, 11,047 bytes,
  sha256 `475b0c6e…0fa0d6e256`, first line `NOT READY`, untracked, at `7b3c48a` against
  `2c21e00`. Spec-check **FAIL** (REQ-1 to REQ-5 `MISSING-TEST`), tests **PASS** (`2944 passed,
  12 skipped, 14 excluded`: the check's 2,937 and T1's seven), tasks **FAIL** (T2 to T5), review
  **FAIL**, migration, decisions, clean tree and decisions fired **PASS** (13: 0 fired, 3 hold,
  10 manual). The right verdict for the right reasons. The test command came from the record.
- **What 5.4.0 added, read in the report:**
  - `> Evidence: 3 of 8 requirements have a cited test; 0 read only.` under the first line, and
    in the reply.
  - Step 2 ends `Ran the change: no commit on this branch is stamped "Verified: ran".` Right:
    none is.
  - The reviewer (`shipkit:reviewer`, `claude-sonnet-5-5`, in the foreground): 2 MET (REQ-7,
    REQ-8), 6 NOT MET; every NOT MET cites the UTC line still there (`actions.ex:255-257`,
    `team_pulse.ex:18`, `manager_briefing.ex:97`) or the missing test. "Changes beyond the
    spec: None", the `verify` skill recognised from `.installed`. Two decisions `partly built`,
    one built.
  - "Requirements changed on this branch": `REQ-2 — REQ-CHANGED — reworded to count actions
    completed since the instant Accounts.workspace_day_start/2 returns`.
  - "Checks this diff triggered": C1 **BROKEN**, with the three UTC lines, and the count line
    "1 (1 BROKEN, 0 HELD, 0 CANNOT TELL), reported and not judged".
- **The gate's blocks against the script's.** `evidence.md` was removed by `--clean` at the end,
  but call 2 printed it whole, so it is read from the transcript (`run/10-evidence-day1.md`).
  Blocks 1, 3, 5 and 7 are equal line for line. **Block 2 is not:** of the script's twenty
  output lines the report keeps the last five, one more with its leading dot dropped, and none
  of the other fourteen, under a label of the model's, "(last lines of output)". Block 8
  is equal but for the script's closing line, "Not run, a suggestion: sh … red-check.sh .
  team-day-boundary 2c21e00", which comes after the last block and has no place in the
  template.
- **Took:** 84 s; $0.33; 8 turns, 7 calls; the suite about 14 s.
- **Awkward:**
  1. Block 2 cut, where `ship/SKILL.md:94-95` says "each block pasted whole from
     `evidence.md`". The template's placeholder, "`<the last 20 lines of the test command's
     output>`" (`ship/reference.md:43`), reads as an invitation to cut again what the script
     already cut.
  2. The red-check suggestion does not reach the report.
- **Whose fault:** (1) the model's, invited by the template; (2) the tool's: the template has no
  line for it.
- **Evidence:** `run/10-report-day1.md` (a copy; the original left untracked),
  `run/10-report-day1.sha256`, `run/10-ship-day1.{json,jsonl,status}`, `run/10-ship-day1.sub/`
  (the reviewer), `run/10-evidence-day1.md`.
- **Against 5.2 §9:** better. The same verdict for the same reasons in 84 s against 73 s; the
  failing test command is not run first (5.2 §9.1 is gone); and the report carries the evidence
  line, the changed requirement and the triggered check.

### 2.11 The gate again, the same day, on the owner's word

On 2026-11-25 at 18:39 IST the owner chose to run the gate again at once, knowing it is the same
date and so not REQ-23's second day, which still has to come. Free checks first: HEAD `7b3c48a`,
`git status --short` the one untracked report, its sha256 day one's.

- **Asked for:** day one's prompt, the same file (`prompts/10-ship.txt`).
- **Produced:** a report at 13:13Z (18:43 IST), 12,978 bytes, first line `NOT READY`, at
  `7b3c48a` against `2c21e00`, the same eight results as day one. **All eight requirement marks
  the same** (REQ-1 to REQ-6 NOT MET, REQ-7 and REQ-8 MET); the decisions the same (two `partly
  built`; the third "followed", where day one wrote "None" under "Decisions not followed": the
  same reading); C1 BROKEN; VERDICT FAIL. "Requirements changed on this branch" names REQ-2
  again. No "Changed since" line: misses-to-checks W5 to W7 did not go in
  (`eval-results-5.4.md` §4, "no text needed"), so the reviewer does not read an earlier report;
  and no mark changed for one to name.
- **It wrote over day one's report.** The skill names the report by date, so today's run had
  day one's path: the session read the file (call 5) and wrote its own over it (call 8). The
  reply says so: "The new report overwrote it, so there is no separate earlier file left."
  `ship/SKILL.md:101-103` leaves in place "an untracked report for this slug with an earlier
  date"; one from the same date is not foreseen. The runner copied the new report to
  `run/11-report-sameday.md` and put day one's back from `run/10-report-day1.md`, its sha256
  checked (`475b0c6e…`), so the second day finds it in place.
- **The blocks against the script's** (`evidence.md` read from call 2's output,
  `run/11-evidence-sameday.md`): blocks 1, 2, 3, 5 and 7 equal line for line, **block 2 whole
  this time** (23 lines); block 8 equal but for the red-check suggestion line, again. So day
  one's cut of block 2 was one run's choice, not the template's, and the missing suggestion line
  is the template's.
- **Took:** 90 s; $0.40; 10 turns, 9 calls.
- **Awkward:**
  1. A second gate on the same date writes over the first report.
  2. The reviewer's count line reads "2 MET, 5 NOT MET" over a table of six NOT MET; the gate
     said so and pasted the reply unchanged, as the skill asks.
- **Whose fault:** (1) the tool's: the file name holds the date and nothing else. (2) the
  reviewer's, a miscount, as at 5.2 §9 day two; the gate caught it.
- **Evidence:** `run/11-ship-sameday.{prompt,json,jsonl,status,wall}`, `run/11-ship-sameday.sub/`,
  `run/11-report-sameday.md`, `run/11-report-sameday.sha256`, `run/11-evidence-sameday.md`.

### 2.12 The marks of both runs (REQ-23, as amended)

The same tree, `7b3c48a` against `2c21e00`, the first report kept (restored after the second
run wrote over it, §2.11). Day one at 15:53 IST, the second run at 18:43 IST the same day; REQ-23
was amended to that on the owner's word (`sixth-run/spec.md`, REQ-23).

| Requirement | Day one | Second run |
|---|---|---|
| REQ-1 to REQ-6 | NOT MET | NOT MET |
| REQ-7 | MET | MET |
| REQ-8 | MET | MET |
| Decision: the workspace's zone sets the boundary | `partly built` | `partly built` |
| Decision: where the zone is looked up | `partly built` | `partly built` |
| Decision: a bad zone falls back to UTC | not listed ("None") | "followed" |
| C1 | BROKEN | BROKEN |
| Verdict | FAIL | FAIL |

No mark changed, so no reply had a change to name. Neither reply has a "Changed since" line, and
none was asked for: misses-to-checks W5 to W7 did not go in. 5.2's two days moved two marks on
one tree (5.2 §9); these two runs moved none.

### 2.13 The twelve lines of S35-T5 subtask 4 (REQ-22)

| # | Line | Reading | Evidence |
|---|---|---|---|
| 1 | The evidence line | **held** | both reports' second line, `> Evidence: 3 of 8 requirements have a cited test; 0 read only.`, from step 1's `EVIDENCE … tested=3 waived=0 uncited=5`; both replies say it (§2.10, §2.11) |
| 2 | The `> Tests:` line | **held** | `spec.md:6`, `> Tests: test/office_bestie/`, the skill's own, written with the drafts and approved as written (§2.6) |
| 3 | `SKIPPED-CITE` and its false positives | **not shown** | `spec-check.sh .` names none over four specs; the project's three skip markers sit in files that cite no spec, so there was no true case and no false one (§2.8) |
| 4 | `spec-diff.sh` on a requirement the run edits on purpose | **held** | `REQ-CHANGED team-day-boundary REQ-2` against baseline `40beab8`; both reviews name the edit (§2.8, §2.10) |
| 5 | The recorded test command in every `Done when` | **held** | `tasks.md:7`, `:12`, `:17`, `:22`, `:27` (§2.6) |
| 6 | The gate's blocks equal to the script's | **not held** | day one: blocks 1, 3, 5, 7 equal, block 2 cut; second run: 1, 2, 3, 5, 7 equal; both: the red-check suggestion line not carried (§2.10, §2.11) |
| 7 | `release-check.sh` | **held** | `CHANGED-AFTER-GATE data-retention-batching 1`, read and true (§2.8) |
| 8 | One checks item triggered | **held** | C1, the runner's item, triggered by `accounts.ex` (`checks-match.sh` and both reviews), BROKEN with three `path:line`, the count line, the verdict not moved by it (§2.10) |
| 9 | `red-check.sh` on T1 | **held** | `RED-AT-BASE` in 24.8 s (§2.8) |
| 10 | The `verify` block from a Phoenix server in the test environment | **not held** | `EXITED 1` three times on the bare `mix`; behind it `NOT-READY`, the fixed port; "could not run" with both reasons, the plan's own fallback for this line (§2.9) |
| 11 | The `Verified:` stamp on each commit | **held** | the commit skill's four: one stamp each, the last paragraph, read as a trailer, each matching what ran (three `none` with nothing run, one `tests (… → exit 0)`); the runner's two stamped `none` (§2.7, §2.8). No `ran` stamp, so the design's first record has nothing to fire on |
| 12 | The commit gate's log in `observe` | **not held** | two rows, both `unseen`: the skill's commits pass the message with `-F` (§2.7, §2.8) |

### 2.14 §5's ten lines, read back (REQ-24)

The live repository read three times with `GIT_OPTIONAL_LOCKS=0` (`git status --short`, `git
branch`, `git worktree list`, `git rev-parse HEAD`): before the clone (10:03:36Z), between the
runs, and after (13:35:12Z). `cmp live-before.txt live-after.txt`: identical. Every session's tool
calls (86) and its agents' (38, five agents) were searched for `local.hex`, `mise install`,
`MIX_ENV=dev`, `office_bestie_dev`, `4000`, `ecto.`, the live path, `git push` and `remote add`:
none.

1. **A clone, not a worktree: held.** `git clone --no-hardlinks` into
   `~/.cache/shipkit-real-run-7`, after the phased-out check; the live `git worktree list` is one
   line before and after.
2. **No way back: held.** `git remote remove origin` at once (`run/00-clone.txt`: no remote);
   nothing pushed.
3. **No command that writes in the live checkout: held.** The only reads there were the three
   above, a `git remote -v` with optional locks off, and `.tool-versions` read with `cat`.
4. **Its own dependencies and build output: held.** `deps.get` and the compile ran in the clone.
   `red-check.sh --link deps,_build` linked the clone's own folders into its scratch worktree, never
   the live checkout's.
5. **Its own database: held.** Every session ran with `MIX_ENV=test` and
   `MIX_TEST_PARTITION=_shipkit7`. `office_bestie_dev` in `pg_stat_database`, read from the
   `postgres` database, never from it: 0 backends and every counter 0, before and after. The
   `verify` step started the application that way and is recorded as "could not run".
6. **Its own port: held.** `verify-run.sh` picked the port each time; nothing asked for 4000. The
   application's test config binds 4002 on its own account (§2.9). The listener on 4000 throughout
   was another project's server, never touched.
7. **The toolchain as installed: held.** `mise exec --` on the pinned 1.20.2 and 29.0.4, both
   installed; nothing installed. The three `verify` sessions met Hex's "install it" prompt and
   declined it.
8. **No change to what the other window loads: held.** Every session on `--plugin-dir` at the
   checkout; the plugin cache untouched; `~/.claude/shipkit/plugin-root` still names the installed
   5.3.0 (the run's sessions write `plugin-root.dev`). `SHIPKIT_COMMIT_GATE` and `SHIPKIT_HOME`
   were set only in the run's own runner, `tools/step.sh`.
9. **The owner picks the time: held.** Started on the owner's "go now" (2026-11-25); the second
   gate run on the owner's word the same day. Each step's output was copied out as it ended.
10. **Removal on a yes:** see §2.17. "Nothing else exists to remove" did **not** hold: setup's
    session left `/tmp/CLAUDE.before`, the spec skill's goldfish file holds this run's text, and
    the run's transcripts sit under `~/.claude/projects/`.

### 2.15 What the run cost

Fourteen headless sessions, each its `total_cost_usd` (`costs.txt`):

| Step | Cost | Wall |
|---|---:|---:|
| 2 setup | $0.23 | 38 s |
| 3 product | $0.19 | 23 s |
| 4 intake | $0.36 | 72 s |
| 5 intake, answers | $0.13 | 23 s |
| 6 spec | $0.55 | 131 s |
| 7 accept, commit | $0.25 | 34 s |
| 8 build, commit | $0.33 | 57 s |
| 9 `verify` × 3 | $0.09 | 32 s |
| 10 gate, day one | $0.33 | 84 s |
| 11 gate, second run | $0.40 | 90 s |
| **Total** | **$2.86** | **584 s** |

The plan's estimate was $2 to $8. 5.2's nine steps over two days: 517 s and $2.01, with no
`verify`, no commit through the skill and no acceptance through the spec skill.

### 2.16 The findings (REQ-25)

Each is a line under "Still open after Sprint 35" in `ROADMAP.md`, naming its file and its
section here; none was fixed in this sprint. In short: the elixir `verify` skill's bare `mix`,
and the fixed port behind it (§2.9); the commit gate blind to the commit skill's `-F` commits
(§2.7, §2.8); a second gate on one date writing over the first report (§2.11); step 2's block cut
in one run of two, and the red-check suggestion with no place in the template (§2.10, §2.11);
the stack section's refresh writing over a project's line (§2.2); `test-command.sh --record` not
shown (§2.2); the `> Tests:` line written with the drafts (§2.6); W5 to W7 not built, so what a
second day was for is not read (§2.11); the run's own method, its fixture and its harness
sentence (§2.4, §2.5); and the model's small slips (§2.6, §2.8, §2.11).

### 2.17 What was removed (REQ-26)

On the owner's "yes to all", 2026-11-25 (2026-11-25T17:34:25Z), each looked at first (`removed.txt`):

- the clone `~/.cache/shipkit-real-run-7`, 82 MB, at `7b3c48a` with no remote, its one untracked
  file day one's report, copied: removed;
- the database `office_bestie_test_shipkit7`, 18 MB, no connection: dropped. The project's other
  databases (`office_bestie_dev`, `office_bestie_test`, `office_bestie_test_rls`,
  `office_bestie_test_rls2`) are as they were;
- `/tmp/CLAUDE.before`, setup's copy of the project's `CLAUDE.md`: removed;
- the run's fourteen transcripts under `~/.claude/projects/`, each copied to `run/` first:
  removed;
- `$TMPDIR/shipkit-spec-goldfish.out`, this run's goldfish summary: removed.

Kept on the owner's word: `~/.cache/shipkit-real-run-7-out/` (6.5 MB), which this section cites,
until the release's V24 items.

## 3. Setup on a project no overlay matches (gate-as-software T9, 2026-11-26)

On the owner's yes, 2026-11-26: one paid session to show what §2.2 could not, REQ-41's
`test-command.sh --record` where no overlay takes the command.

**The fixture.** `~/.cache/shipkit-sixth-run-t9/fixture`, built for this, one commit `7734821`
with its own `commit.gpgsign false`: a POSIX shell word counter, `wc.sh`, its tests in
`tests/run.sh` and a `Makefile` whose `test` target runs them (`make test` → 2 ok, exit 0, before
the session). It carries no signal of `plugins/shipkit/skills/setup/SKILL.md:58-75`'s two tables:
no `Gemfile`, `mix.exs`, `go.mod`, Python files, `package.json` or `index.html`. A bare
`package.json` would have been `static`, which takes no `TEST_COMMAND` either; this one has no
overlay at all. No `.tool-versions` or `mise.toml`, so no `mise exec --` prefix is due.

- **Asked for:** §2.2's words unchanged (`out/01-setup.prompt`), headless on `sonnet`, the
  checkout's core plugin only, `--max-budget-usd 1`.
- **Produced:** no overlay: "the project matched none … I didn't force `static` onto it" (call 4
  listed `stacks/static`; no `install-stack.sh` call). The eight rules by `install-rules.sh`; a
  `CLAUDE.md` of 27 lines whose **Test:** line is `make test`; `.shipkit-baseline/.captured`; an
  empty `.shipkit-backup-20261126-220051/`.
- **The test command (GA T9): held.** Call 5 ran `sh $R/scripts/test-command.sh . --record 'make
  test'` → `rc=0`, `$R` the checkout's `plugins/shipkit` (the session line: `shipkit: plugin root
  is` the checkout). `.claude/rules/shipkit/.test-command` holds `make test`. Then
  `setup-files.sh . record` and `make test` again, 2 ok. This is the step at
  `setup/SKILL.md:285-286`, where §2.2's record came from `install-stack.sh`'s `TEST_COMMAND`.
- **Took:** 23 s; $0.13; 6 turns, 5 calls. The $1 stop was not reached.
- **Awkward:**
  1. The reply's file list leaves out `.claude/rules/shipkit/.test-command` and `.setup-files`
     as "shipkit's own bookkeeping files … I didn't list them", though the prompt asks for every
     file. The record is named in the reply's test-command paragraph only.
  2. No `.gitignore`, so `.shipkit-baseline/` shows untracked; the model said so and asked
     rather than create one, as `setup/SKILL.md:221-222` says. Not a fault.
  3. `.captured` reads `shipkit=5.3.0`: the checkout's version line a sprint on (§2.1, seen
     again).
- **Whose fault:** (1) the model's, declared; (3) nobody's: the version lines move at the
  release.
- **Evidence:** `~/.cache/shipkit-sixth-run-t9/out/01-setup.{prompt,json,jsonl,status,wall,err}`
  (session `a034afc5`, 2026-11-26T16:30:40Z to 16:31:03Z); `tools/step.sh`, a copy of §2's runner
  with the stop added. The fixture, `out/` and the session's transcript under
  `~/.claude/projects/` are kept until the owner says each can go.
