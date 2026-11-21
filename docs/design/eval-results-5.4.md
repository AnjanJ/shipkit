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
