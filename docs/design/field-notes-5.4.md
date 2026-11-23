# Field notes 5.4 — the two clones: DevConnect, then office_bestie

> Sprint 35 (`.shipkit/specs/sixth-run/`). Written while running, from the commands and their
> output. §1 is the Rails `verify` skill on a clone of DevConnect (T7, REQ-16, REQ-17); the
> office_bestie run (T10, REQ-19 to REQ-26) follows on the owner's word, in the six parts
> `field-notes-5.2.md` gives each step.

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

`git status --short` printed nothing both times. The clone is kept until the owner says it can
go.
