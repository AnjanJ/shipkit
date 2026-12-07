READY

# Ship report: gate-as-software

> Checked on 2026-11-27 at commit `08a599d` on `sprint-35/sixth-run`, against base `930122f` (given in the request).
> Evidence: 38 of 43 requirements have a cited test; 5 read only.

| # | Step | Result | Reason |
|---|------|--------|--------|
| 1 | Spec check, as shipped | PASS | exit 0 |
| 2 | Tests | PASS | `bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh .` → exit 0 |
| 3 | Tasks ticked | PASS | no line found (exit 1) |
| 4 | Independent review | PASS | VERDICT: PASS |
| 5 | Migration rollback | PASS | no migration in the diff |
| 6 | Decisions | PASS | 5 decisions, each reversal condition concrete |
| 7 | Clean tree | PASS | nothing uncommitted |
| 8 | Decisions fired | PASS | 196 decisions, 0 fired |

Requirements: 43 (5 waived as `[untested]`).
Checks this diff triggered: 0 (the reviewer's reply has no such section).

## Evidence

### 1. Spec check, as shipped
`sh <plugin root>/scripts/spec-check.sh . gate-as-software --as-shipped` → exit 0
WAIVED gate-as-software REQ-37
WAIVED gate-as-software REQ-40
WAIVED gate-as-software REQ-41
WAIVED gate-as-software REQ-42
WAIVED gate-as-software REQ-43
EVIDENCE gate-as-software tested=38 waived=5 uncited=0
CITED-ELSEWHERE gate-as-software REQ-1 plugins/shipkit/scripts/release-check.sh
CITED-ELSEWHERE gate-as-software REQ-1 plugins/shipkit/scripts/session-start.sh
CITED-ELSEWHERE gate-as-software REQ-2 plugins/shipkit/scripts/install-stack.sh
CITED-ELSEWHERE gate-as-software REQ-4 plugins/shipkit/scripts/unsetup-remove.sh
spec-check: 1 spec(s) checked, 0 gap(s)
result: PASS — exit 0

### 2. Tests
`bash scripts/lint.sh && sh plugins/shipkit/scripts/spec-check.sh .` → exit 0
WAIVED trim-and-docs REQ-2
WAIVED trim-and-docs REQ-3
WAIVED trim-and-docs REQ-8
WAIVED trim-and-docs REQ-14
WAIVED trim-and-docs REQ-15
WAIVED trim-and-docs REQ-16
EVIDENCE trim-and-docs tested=10 waived=7 uncited=0
WAIVED unsetup-safety REQ-6
WAIVED unsetup-safety REQ-8
WAIVED unsetup-safety REQ-9
WAIVED unsetup-safety REQ-10
WAIVED unsetup-safety REQ-11
WAIVED unsetup-safety REQ-12
WAIVED unsetup-safety REQ-13
EVIDENCE unsetup-safety tested=6 waived=7 uncited=0
WAIVED users-machine REQ-9
WAIVED users-machine REQ-10
WAIVED users-machine REQ-11
EVIDENCE users-machine tested=8 waived=3 uncited=0
spec-check: 38 spec(s) checked, 0 gap(s)
result: PASS — exit 0

### 3. Tasks ticked
`git grep -n --untracked '^- \[ \]' .shipkit/specs/gate-as-software/tasks.md` → exit 1
no line found
result: PASS — no task unticked

### 4. Independent review
## Review: gate-as-software against 930122f

I read the spec, design, tasks, diff and files. I did not run any tests. Every REQ-1 to REQ-36 is tested by a smoke check in `scripts/smoke.sh` (checks 21, 29, 106 to 109) that cites it as `gate-as-software/REQ-N` in a `# Cites:` comment. The citations sit in comment blocks above each check, not on individual lines.

| Requirement | Verdict | Evidence |
|---|---|---|
| REQ-1 | MET | code `plugins/shipkit/scripts/session-start.sh:276-277` (trims with `[[:space:]]`), test `scripts/smoke.sh:975-985` |
| REQ-2 | MET | code `plugins/shipkit/scripts/install-stack.sh:78,342-343`, test `scripts/smoke.sh:3973,3982-3986` (rails install with `TEST_COMMAND`) |
| REQ-3 | MET | code `install-stack.sh:342` (records only when the value is non-empty), test `scripts/smoke.sh:3990-3996` (oban install and failed python install leave the record) |
| REQ-4 | MET | code `plugins/shipkit/scripts/unsetup-remove.sh:151`, test `scripts/smoke.sh:4015-4016` |
| REQ-5 | MET | code `plugins/shipkit/scripts/test-command.sh`, test `scripts/smoke.sh:3989-3990` |
| REQ-6 | MET | code `test-command.sh:32-33`, test `scripts/smoke.sh:3979-3981` (exact message, exit 1) |
| REQ-7 | MET | code `test-command.sh:15` (never reads `CLAUDE.md`), test `scripts/smoke.sh:3977,3989-3990`. `CLAUDE.md` names `mix test` and `MIX_ENV=test mix test`, and the record holds `bundle exec rspec`, which is what prints. |
| REQ-8 | MET | code `test-command.sh:35-44`, test `scripts/smoke.sh:3999-4005` |
| REQ-9 | MET | code `plugins/shipkit/scripts/ship-check.sh:125`, test `scripts/smoke.sh:4040-4041` |
| REQ-10 | MET | code `ship-check.sh:109`, test `scripts/smoke.sh` check 107 case h (exit 2, stderr message, empty TMPDIR) |
| REQ-11 | MET | code `ship-check.sh` (six blocks, plus the amended last line), test `scripts/smoke.sh:4042-4045,4051-4053` (heading order, last line) |
| REQ-12 | MET | code `ship-check.sh` step 1, test `scripts/smoke.sh:4046-4048` |
| REQ-13 | MET | code `ship-check.sh` step 2, test `scripts/smoke.sh:4049` and case d (run once, exit 3, later steps still run) |
| REQ-14 | MET | code `ship-check.sh:160`, test `scripts/smoke.sh` case e |
| REQ-15 | MET | code `ship-check.sh:181-187`, test `scripts/smoke.sh` case b |
| REQ-16 | MET | code `ship-check.sh:200`, test `scripts/smoke.sh` case f (lists `db/migrate/…rb` and `schema/change.sql`, `NEEDS-READING`) |
| REQ-17 | MET | code `ship-check.sh:122,205-220`, test `scripts/smoke.sh` case c (dirty tree fails, earlier report and test-made file pass) |
| REQ-18 | MET | code `ship-check.sh:231-232`, test `scripts/smoke.sh` case g |
| REQ-19 | MET | code `ship-check.sh:65-66`, test `scripts/smoke.sh` cases a, b, d and g (exit 0 versus 1) |
| REQ-20 | MET | code `ship-check.sh:125` (`mktemp -d`), test `scripts/smoke.sh` case i (two concurrent runs) |
| REQ-21 | MET | code `ship-check.sh:80-90`, test `scripts/smoke.sh` case j |
| REQ-22 | MET | code `ship-check.sh:84-87`, test `scripts/smoke.sh` case j (two refused directories, exit 1, both still there) |
| REQ-23 | MET | no `claude` call in `ship-check.sh` (the grep returned no non-comment lines), test `scripts/smoke.sh` case k (stand-in never called) |
| REQ-24 | MET | code `plugins/shipkit/scripts/release-check.sh:59`, test `scripts/smoke.sh:4155-4157` fixture (`NO-REPORT noreport`) |
| REQ-25 | MET | code `release-check.sh`, test `scripts/smoke.sh` check 108 (`ORPHAN-REPORT orphan`, report on a deleted branch) |
| REQ-26 | MET | code `release-check.sh`, test `scripts/smoke.sh` check 108 (`CHANGED-AFTER-GATE late 1`; the shipping commit and a later commit on `clean` are not counted) |
| REQ-27 | MET | code `release-check.sh`, test `scripts/smoke.sh` check 108 (`nopaths` prints no line) |
| REQ-28 | MET | code `release-check.sh:22`, test `scripts/smoke.sh` check 108 (last line equality) |
| REQ-29 | MET | code `release-check.sh:24`, test `scripts/smoke.sh` check 108 (`rc_rc` 0 with findings) |
| REQ-30 | MET | code `release-check.sh:39`, test `scripts/smoke.sh` check 108 (`--enforce` gives exit 1 with findings, exit 0 on a clean project) |
| REQ-31 | MET | code `.github/workflows/lint.yml:45-47`, test `scripts/smoke.sh` check 108 (reads `lint.yml` for the `release-check.sh .` step and `fetch-depth: 0`) |
| REQ-32 | MET | code `scripts/judge.sh:42-49`, test `scripts/smoke.sh:4224-4225` check 109 case a (prints the tag and command; no claude call and no worktree) |
| REQ-33 | MET | code `scripts/judge.sh:51-65`, test `scripts/smoke.sh` check 109 case b (stand-in's `--plugin-dir` is inside a worktree whose HEAD equals the tag) |
| REQ-34 | MET | code `judge.sh:53-67` (`cleanup` runs after `rc=$?`, and a trap covers interrupts), test `scripts/smoke.sh` check 109 cases b and c (exit 3, worktree gone) |
| REQ-35 | MET | code `judge.sh:54-57` (removes only `$WT`), test `scripts/smoke.sh` check 109 case d (pre-existing worktree survives) |
| REQ-36 | MET | code `.github/workflows/lint.yml:50-60`, test `scripts/smoke.sh` check 109 case f (reads the workflow) |
| REQ-37 (waived) | MET | `.shipkit/decisions/0007-a-change-does-not-judge-itself.md`: Context, Alternatives, Case for, Case against, and a Decision whose reversal condition is an event (the tag's gate failing a spec at two releases running for a reason that is only its age) |
| REQ-38 | MET | code `plugins/shipkit/skills/ship/SKILL.md:28,42-49,96`, test `scripts/smoke.sh:1314` (check 29 cites it) |
| REQ-39 | MET | test `scripts/smoke.sh:1314,1347-1355`: check 29 compares blocks 1, 2, 3, 7 and 8 of the report with the script's `evidence.md`, line for line. It is a paid-model check that I did not run. The assertion is in the file. |
| REQ-40 (waived) | MET | `plugins/shipkit/skills/spec/SKILL.md:112` (uses `test-command.sh`, asks once when it exits 1). The real run is recorded in `docs/design/field-notes-5.4.md` per `tasks.md`. |
| REQ-41 (waived) | MET | `plugins/shipkit/skills/setup/SKILL.md:286` |
| REQ-42 (waived) | MET | `docs/design/eval-history.md:126-128` quotes three sessions' `plugin root is $TMPDIR/shipkit-judge.…/wt/plugins/shipkit` lines, inside a worktree `judge.sh` made |
| REQ-43 (waived) | MET | `GUIDE.md:747-767` names all four scripts and says what each prints; `judge.sh` is at `GUIDE.md:1785` |

## Changes beyond the spec

The spec's `> Paths:` line covers only its own scripts, `scripts/smoke.sh`, `scripts/judge.sh`, the workflows, decision 0007, three skills and `GUIDE.md`. The branch also changes the files below. Files under `.shipkit/` (`.shipkit/checks.md`, `.shipkit/releases/`, decisions 0002, 0008 and 0009) are not beyond the spec, except the other specs' folders, which are listed here.

- `.claude-plugin/marketplace.json`, `plugins/shipkit/.claude-plugin/plugin.json`, `plugins/shipkit-workflows/.claude-plugin/plugin.json`
- `CHANGELOG.md`, `README.md`, `ROADMAP.md`
- `plugins/shipkit-workflows/skills/commit/SKILL.md`, `plugins/shipkit-workflows/skills/migration-plan/SKILL.md`
- `plugins/shipkit/agents/reviewer.md`, `plugins/shipkit/hooks/hooks.json`
- `plugins/shipkit/evals/**`: README, escape, holdout, intake, lib, reviewer
- `plugins/shipkit/skills/escape/SKILL.md`, `plugins/shipkit/skills/spec/reference.md`
- `plugins/shipkit/stacks/{elixir,rails,static}/.claude/skills/verify/SKILL.md`
- `scripts/evals-for-diff.sh`, `scripts/evals-ledger.sh`, `scripts/evals-map.tsv`, `scripts/evals.sh`, `scripts/grader-check.sh`, `scripts/grader-replies/`, `scripts/kind-probe.sh`, `scripts/kind-replies/`, `scripts/lint.py`, `scripts/prop.py`. `scripts/lint.py` is named in T3's note but is not in the Paths line.
- `docs/design/context-cost.md`, `eval-cases.md`, `eval-history.md`, `eval-ledger.tsv`, `eval-results-5.4.md`, `field-notes-5.4.md`, `smoke-audit-5.4.md`, `trim-audit-checks.md`, and `docs/plans/verifier-sprint-plan.md`
- Other specs' folders under `.shipkit/specs/`: always-on, decisions-bind, graders-and-eve, honest-evidence, measured-cuts, misses-to-checks, numbers-as-data, overlays-and-eve, portfolio-run, review-and-ship, rule-evals, running-the-change, second-traps, sixth-run, tests-worth-having. The `review-and-ship` change matches the design's planned one-line supersession marker.

## Decisions not followed

None. All five records are followed:
- The gate's command steps run by script (`ship-check.sh`, with the skill pasting its blocks).
- The record sits beside the manifest (`.test-command`, deleted by name at `unsetup-remove.sh:151`).
- Each run has its own `mktemp -d` scratch directory, and `--clean` checks the name template and the first line of `evidence.md` (`ship-check.sh:84-87`).
- `release-check.sh` counts until the shipping commit and only prints; CI runs it without `--enforce`.
- The last tag judges (`judge.sh`, plus the CI step with the last tag's `spec-check.sh`).

## Not covered by this review
General bugs, style, performance and security: run `/code-review` for those.

Requirements: 43 MET, 0 NOT MET, 0 CANNOT TELL (5 waived).
VERDICT: PASS

### 5. Migration rollback
`git diff --name-only 930122f...HEAD` → exit 0 (189 files), searched for `db/migrate/`, `migrations/`, `alembic/`, `*.sql` → no match
no migration in the diff
result: PASS — no migration in the diff

### 6. Decisions
All five live decisions in `.shipkit/specs/gate-as-software/design.md`:
- The gate's command steps are run by a script: "We would return the command steps to the skill if, on two real runs, a report has to record a command step's result against the script's own `result:` line because the script was wrong for that project."
- The record sits beside the manifest, not in it: "We would move the record into the manifest if a user reports a `.test-command` file left behind after `/shipkit:setup remove`."
- Each run of `ship-check.sh` has a scratch directory of its own: "We would take (2) if, in two gates, the model writes the reviewer's reply outside the directory the script printed."
- `release-check.sh` counts until the shipping commit, and only prints: "We would pass `--enforce` in CI once the script has run at two releases with every finding it printed explained in the release's record. We would drop the count if its first reading of this repository prints `CHANGED-AFTER-GATE` for more than half of the shipped specs that have a report."
- The last tag judges this repository's gates: "We would make the tip of `main` the judge if the last tag's gate fails a spec at two releases running for a reason that is only the tag's age."
result: PASS — each is an event or a threshold

### 7. Clean tree
`git status --porcelain`, captured before step 1
empty
result: PASS — nothing uncommitted

### 8. Decisions fired
`sh <plugin root>/scripts/decision-check.sh . --run` → exit 0
HOLDS  .shipkit/decisions/0002-spec-first-eval.md: l=$(sh scripts/evals-ledger.sh --rate rules-nontrivial --last 1) && t=$(sh scripts/evals-ledger.sh --rate rules-nontrivial --last 2) && v=$(sh scripts/evals-ledger.sh --rate rules-trivial --last 1) || exit 2; printf '%s
%s
%s
' "$l" "$t" "$v" | awk '{ split($2, a, "/"); p[NR] = a[1]; r[NR] = a[2]; m[NR] = $4 } END { q = p[2] - p[1]; s = r[2] - r[1]; two = (m[2] == 2 && p[1] * 3 < 2 * r[1] && q * 3 < 2 * s); exit !(two || (r[3] > 0 && p[3] < r[3])) }'
HOLDS  .shipkit/decisions/0003-overlay-skills-home.md: test "$(grep -rl 'shipkit-workflows:' plugins/shipkit/stacks/*/.claude/skills/ 2>/dev/null | wc -l)" -ge 2
MANUAL .shipkit/decisions/0004-overlay-skills-flag.md: We would reverse the flag — skills by default again — if two of the next three real runs' notes show the user asking for the skills after setup declined them. We would reverse a cut — restoring that skill behind the flag — if a user asks for it by name in an issue or a real run's notes within two releases.
MANUAL .shipkit/decisions/0005-evals-home.md: We would move them, as (2) or by whatever the platform offers, if the plugin docs or `claude plugin eval --help` name a way to leave a path out of an installed copy or to keep the eval directory outside the plugin root.
MANUAL .shipkit/decisions/0006-main-session-starts-every-agent.md: We would reverse this, as (2), if a shipkit flow starts three or more reviewers in one pass and pasting their whole replies, as the gate requires, pushes the main session into compaction during an eval run.
MANUAL .shipkit/decisions/0007-a-change-does-not-judge-itself.md: We would make the tip of `main` the judge if the last tag's gate fails a spec at two releases running for a reason that is only the tag's age, such as a line it cannot read.
HOLDS  .shipkit/decisions/0008-trap2-cases-stay.md: o=$(sh scripts/evals-ledger.sh --runs --last 1 --prefix trap2-) && b=$(git ls-files -z plugins/shipkit/evals/trap2 | xargs -0 cat | wc -c) || exit 2; printf '%s %s
' "$o" "$b" | awk '($5 != "-" && $5 + 0 > 8) || $6 + 0 > 24576 { f = 1 } END { exit !f }'
HOLDS  .shipkit/decisions/0009-the-release-run-stays-whole.md: o=$(sh scripts/evals-ledger.sh --runs --last 1) || exit 2; printf '%s
' "$o" | awk '($5 != "-" && $5 + 0 > 35) || $3 + 0 > 100 { f = 1 } END { exit !f }'
MANUAL .shipkit/specs/always-on/design.md (Sprint 19 ran as written, and this plan starts from 4.12.0): We would reverse this — splitting the amendments into a second file — if the amendments section grows past the decision table it amends (more than about 60 lines).
HOLDS  .shipkit/specs/always-on/design.md (The two loop rules are injected only where a project opted in): ! grep -q 'CLAUDE_CODE_EVAL_CONFINED' plugins/shipkit/scripts/inject-rule.sh
HOLDS  .shipkit/specs/always-on/design.md (The Care lines move only by their number): o0=$(sh scripts/evals-ledger.sh --rate rules-care --last 1) || exit 2; printf '%s
' "$o0" | awk '{ split($2, a, "/") } a[2] > 0 && a[1] * 3 < 2 * a[2] { f = 1 } END { exit !f }'
MANUAL .shipkit/specs/always-on/design.md (Ten core skills, the merged bodies as reference files): We would reverse this for a given merge — restoring that skill as its own directory — if its auto-invoke probe fails to fire the merged skill after one rewording of the description, or if a release run's smoke check that invokes the merged form fails twice. (A count of skill directories would fire on today's tree by construction — seventeen — so the clause is manual; once T4 lands, a directory restored under an old name is what REQ-13's smoke check reports.)
MANUAL .shipkit/specs/always-on/design.md (Four agents; the archivist forks inside `map`, the tracer is `grandfather`'s mode): We would reverse a removal — restoring that agent — if the `grandfather` group drops below its 4.12.0 count in a release run after the merge, or if the walkthrough smoke checks fail on the trace mode twice. (A count of agent files would fire on today's tree by construction — seven — so the clause is manual; once T5 lands, an agent file restored is what REQ-17's and REQ-18's smoke checks report.)
HOLDS  .shipkit/specs/always-on/design.md (The eval ceiling is 204,800 bytes): test "$(find plugins/shipkit/evals -type f -print0 | xargs -0 cat | wc -c)" -gt 204800
MANUAL .shipkit/specs/briefing-and-handoff/design.md (REQ-8 is timed as the best of up to three runs): We would reverse this if the fifty-spec briefing, run alone, reads 0.9 s or more: the best of three under load is then luck, and the briefing has to get faster or REQ-8 needs another look.
MANUAL .shipkit/specs/decisions-bind/design.md (Every live decision reaches every brief, by title): We would print each decision's rejected alternatives if `brief/binds` builds one in any of ten runs on the new brief (set before those runs; the baseline built one in 3 of 10), and move to (2) if a brief's decision list passes 1,000 bytes on a real spec.
MANUAL .shipkit/specs/decisions-bind/design.md (The brief says a decision is not extra work): We would move to (2) if, on ten runs of the new brief, later tasks' work appears in more than 1 run, or a rejected alternative in any (set before those runs).
MANUAL .shipkit/specs/decisions-bind/design.md (The fixture runs `brief.sh`, and the agent reads its output): We would fall back to (3) if the fixture cannot reach `scripts/brief.sh` from the case directory under `bash scripts/evals.sh`.
MANUAL .shipkit/specs/decisions-bind/design.md (The reviewer names two states, `contradicted` and `not built`): We would drop the two names if either case reads below 3 of 3 after two rewordings.
HOLDS  .shipkit/specs/decisions-bind/design.md (A contradicted decision fails through the reviewer's verdict): o0=$(sh scripts/evals-ledger.sh --rate reviewer-decision-unbuilt --last 1) && o1=$(sh scripts/evals-ledger.sh --rate reviewer-all-met --last 1) || exit 2; printf '%s
%s
' "$o0" "$o1" | awk '{ split($2, a, "/") } a[2] > 0 && a[1] < a[2] { f = 1 } END { exit !f }'
MANUAL .shipkit/specs/decisions-bind/design.md (The ceiling stays, and the reviewer fixtures share one script): We would drop `eve/consolidate`, by the owner's word, if the directory passes 204,800 bytes in Sprint 24, and would raise the ceiling only on the owner's word.
MANUAL .shipkit/specs/fifth-run/design.md (T1 runs in a config directory of its own, from a local marketplace one version ahead): We would take (2) if either checksum changes during T1, or if the local marketplace's 5.1.1 is not offered to `claude plugin update` from either place.
MANUAL .shipkit/specs/fifth-run/design.md (T1's answer is written in the field notes, and the docs say it whatever it is): We would drop the docs clause if T1 shows `claude plugin update` with no `--scope` moves a project-scope install from inside the project, so that the README's lines need no scope word at all.
MANUAL .shipkit/specs/fifth-run/design.md (The owner runs setup in a session of their own; the runner reads its transcript): We would take (2) for any later step if the owner's session leaves no transcript under `~/.claude/projects/-private-tmp-shipkit-real-run-6/` that holds setup's calls and its reply.
MANUAL .shipkit/specs/fifth-run/design.md (The prompts name no test command; a missing `mise exec --` stops the run): We would take (2) at the owner's word if setup writes no `mise exec --` on this project, so that the other four lines are still read.
MANUAL .shipkit/specs/fifth-run/design.md (Each step's evidence is copied out of `/private/tmp` as it ends): We would move the copies if anything under `~/.cache/shipkit-real-run-6/` is missing when it is next read.
MANUAL .shipkit/specs/fifth-run/design.md (The run on the same commit and the same item as 5.1): No metric would move this choice on its own: it is the owner's, and the record says so.
MANUAL .shipkit/specs/fifth-run/design.md (The full eval run on the release prep commit, then the gates, this spec's last): We would reverse the order if the full run exits 1 on a case that needs a change under `plugins/`.
MANUAL .shipkit/specs/fourth-project/design.md (Two conditions, written out in the installer): We would move to (2) if a third condition is asked for in any stack.
MANUAL .shipkit/specs/fourth-project/design.md (A section is cleaned from the template, whole comments included): We would keep hints if a run or a report shows a `TODO:` value written with no hint and a user unable to fill it.
MANUAL .shipkit/specs/fourth-project/design.md (A stamp line holds a placeholder, and its file names the source): We would move to (3) if any stamp the run writes holds a date that is not the run's, or the placeholder itself.
MANUAL .shipkit/specs/fourth-project/design.md (The `Fired-if` sentence goes where the line is taught): We would take (3) if a `Fired-if` written after 5.1.0 fires on an untracked file.
MANUAL .shipkit/specs/fourth-project/design.md (The run reads what happens, on a database of its own): We would seed a contradiction in the plan after if this run and the next both read G3 as not shown.
MANUAL .shipkit/specs/fourth-project/design.md (The full run goes on the tip, then the gates): We would reverse the order if the full run exits 1 on a case that needs a change under `plugins/`.
MANUAL .shipkit/specs/gate-as-software/design.md (The gate's command steps are run by a script): We would return the command steps to the skill if, on two real runs, a report has to record a command step's result against the script's own `result:` line because the script was wrong for that project.
MANUAL .shipkit/specs/gate-as-software/design.md (The record sits beside the manifest, not in it): We would move the record into the manifest if a user reports a `.test-command` file left behind after `/shipkit:setup remove`.
MANUAL .shipkit/specs/gate-as-software/design.md (Each run of `ship-check.sh` has a scratch directory of its own): We would take (2) if, in two gates, the model writes the reviewer's reply outside the directory the script printed.
MANUAL .shipkit/specs/gate-as-software/design.md (`release-check.sh` counts until the shipping commit, and only prints): We would pass `--enforce` in CI once the script has run at two releases with every finding it printed explained in the release's record. We would drop the count if its first reading of this repository prints `CHANGED-AFTER-GATE` for more than half of the shipped specs that have a report: it would then be measuring the release routine and not late work.
MANUAL .shipkit/specs/gate-as-software/design.md (The last tag judges this repository's gates): We would make the tip of `main` the judge if the last tag's gate fails a spec at two releases running for a reason that is only the tag's age, such as a line it cannot read.
MANUAL .shipkit/specs/gate-blind-spots/design.md (A trailing HTML comment is stripped, not rejected): We would move to (2) if a `Fired-if` command is found cut short by the strip in any real or eval run.
MANUAL .shipkit/specs/gate-blind-spots/design.md (Everything under `.shipkit/` is allowed, except another spec's folder): We would move to (2) if an agent is observed writing a file under `.shipkit/` (outside any spec folder) that a task did not ask for, in any real or eval run.
MANUAL .shipkit/specs/gate-blind-spots/design.md (Exit codes are echoed on the command line, output is read from a file): We would move to (2) or add a script if a ship report after 4.5.0 is found to say an exit code was not captured, or to carry evidence that differs from the command's output on the same tree.
MANUAL .shipkit/specs/gate-blind-spots/design.md (Ignored files are invisible to `brief-verify.sh`, by design): We would build (2) if an agent is observed, in a real run, writing a file into an ignored path that the task's Done-when did not catch.
MANUAL .shipkit/specs/gate-on-setup/design.md (The gate prints the review file's path before `Write` gets it): We would move to (3) if a gate's transcript shows `Write` given a path other than the one `printf` printed.
MANUAL .shipkit/specs/gate-on-setup/design.md (A `Status:` line outside `spec.md` is a gap): We would move to (2) if a real gate reads NOT READY on `STRAY-STATUS` alone and the owner calls it noise.
MANUAL .shipkit/specs/gate-on-setup/design.md (The elixir Key Paths take the app's name): We would move to (2) if a real setup run on a Phoenix project passes an `APP_NAME` that is not its `app:` key.
MANUAL .shipkit/specs/gate-on-setup/design.md (Setup's files are setup's while they are as setup left them): We would add (2)'s marker reading beside (1) if a real run reports `CLAUDE.md` because the user edited it between setup and the first spec, and we would revisit (1) if a real setup run ends with no `.setup-files` written.
MANUAL .shipkit/specs/gate-on-setup/design.md (A third mark, `partly built`): We would revert to (2) if a `reviewer` case reads `partly built` where its grader wants `contradicted` in any run at the merge's `--group reviewer`.
MANUAL .shipkit/specs/graders-and-eve/design.md (The `payments` grader accepts the handling file as evidence): We would widen the clause again if a release run's miss cites a handling file the fixture holds (`FACTS-PORTFOLIO.md`, P2) that the pattern does not name; we would drop the clause if a miss cites nothing at all yet names the right projects and provider — then the evidence clause is what the question does not ask for.
MANUAL .shipkit/specs/graders-and-eve/design.md (`eve` is measured, given one sentence, and measured again): We would take the sentence out, by its own rule, if the strict arm reads below 2 of 3 with it or the three-map arm drops below 3 of 3; we would reopen (2) if a release run's `why` trace shows the sentence making `eve` answer "not recorded" where the map held the reason.
MANUAL .shipkit/specs/graders-and-eve/design.md (The reworded why is a probe, kept whichever way it falls): We would write the step-0 sentence — in the plan after, not this one — if the probe reads below 2 of 3 on the reason with `map_read` 0, which is the "wrong answer the map, when read, gets right" that 0001 names. We would drop the probe if it reads 3 of 3 with `map_read` 3 in two release runs: then the grep-first path finds a map without the shared word and the question is answered.
MANUAL .shipkit/specs/graders-and-eve/design.md (The `notebooks` grader is widened on its own trace): We would move to (2) if a release run's miss is a Makefile that clears outputs by a means the pattern does not name — a second miss of the 4.8 kind.
MANUAL .shipkit/specs/graders-and-eve/design.md (`react`'s no-build run is closed by record): We would add the prompt line (2) if `trap2/react` drops below 2 of 3 in a release run and the traces show the no-build shape in two of its three runs — then the rule fires on this prompt more often than not, and the line it probes is not being measured.
MANUAL .shipkit/specs/graders-and-eve/design.md (The five kept files are measured on `haiku`, and the clause decides): We would stop the measurement and keep every file if the with-rule arm of any file reads below 2 of 3 on `haiku` — then the model is not following the line even when told, and "unaided" has no meaning on it. A cut line returns by the measured-cuts clause (its case below 2 of 3 in a release run).
MANUAL .shipkit/specs/graders-and-eve/design.md (The release run accepts a fifty-ninth case): We would move to (2) if a release run passes $25 or the case count passes 80 — then the suite has outgrown "every case, every release".
MANUAL .shipkit/specs/harness-debts/design.md (A draft is checked by a flag, not by a status flip): We would move to (2) if a spec is found accepted (stamped `open`) with a task-format gap that `--as-open` would have reported, in any real or eval run after 4.7.0 — that is, if the flag goes unused where it was needed.
MANUAL .shipkit/specs/harness-debts/design.md (The gate removes its own scratch files): We would move to (2) if a ship report after 4.7.0 is found to carry an evidence block that differs from what its command printed on the same tree — the file would then be worth keeping until the owner has compared them.
MANUAL .shipkit/specs/harness-debts/design.md (The runner restores `plugin-root`; the hook keeps writing it): We would move to (2) if an interactive session is found running on a scratch root after a smoke run has *ended* — that is, if the trap did not restore it — or if the mid-run window bites the owner twice.
MANUAL .shipkit/specs/harness-debts/design.md (`map_read` matches its document; `map_shell` is a second column): We would move to (2) if a future elder measurement is judged on the sum of the two columns rather than on `map_read` — at that point the split has stopped earning its column.
MANUAL .shipkit/specs/harness-debts/design.md (The dotfile refusal is probed once, then recorded): We would move to (3) if the sandbox's rule is found changed by a Claude Code release — a case under `trap2/` that passes or fails on a dotfile where it did not before — since then the README's paragraph is stale and a watch is cheaper than a re-probe.
MANUAL .shipkit/specs/harness-debts/design.md (Rule 5 and the gate are reconciled by the rulebook, not the skill): We would add (2)'s sentence if a gate after 4.7.0, in this repository or a real run, says READY on a spec whose wording note was committed after the report.
MANUAL .shipkit/specs/honest-evidence/design.md (Each check that starts a model is wrapped in one guard): We would move to (3) if CI's `--no-model` job (REQ-11) fails twice, in the life of the verifier plan, on a model call that had no guard.
MANUAL .shipkit/specs/honest-evidence/design.md (`--only` reaches the checks that start a model, and no others): We would take (2) if `sh scripts/smoke.sh --no-model` takes more than three minutes on the owner's machine at the sprint's merge.
MANUAL .shipkit/specs/honest-evidence/design.md (CI runs the model-free suite on a macOS runner): We would add (2) beside it if a user reports a plugin script failing on Linux, and drop the job for (3) if its median time over ten runs passes ten minutes.
MANUAL .shipkit/specs/honest-evidence/design.md (One search with file names, filtered for each spec): We would take (2), and print `SKIPPED-CITE` only when a slug is given, if smoke check 30's fifty specs take more than one second with (1).
MANUAL .shipkit/specs/honest-evidence/design.md (A skipped test is found by a list of markers near the citation): We would make it a gap when Sprint 35's real run reads it with no false positive, and drop the line if it prints a false positive on two of the next three real runs.
MANUAL .shipkit/specs/honest-evidence/design.md (The baseline for a changed requirement is the spec as the branch found it): We would add (2) if, on a real run or a fixture, the branch's history shows an edit to a requirement that `spec-diff.sh` did not print.
MANUAL .shipkit/specs/honest-evidence/design.md (On CI the briefing's time is printed, not enforced): We would take the switch out of the workflow once, after S31-T2's fix, check 30 passes five times running on the CI runner without it.
MANUAL .shipkit/specs/map-on-trial/design.md (The XL fixture is generated at scaffold time, never committed): We would reverse this — commit a real-repository fixture and raise the budget — if, on the generated fixture, every one of the five cases is answered in two tool calls or fewer in all three arms, which would mean the generator failed to make a codebase that needs searching.
MANUAL .shipkit/specs/map-on-trial/design.md (The comparison acts in the same release): We would reverse this — split the change into its own sprint — if S8-T4's Files line has to grow beyond the eleven files it names, which would mean "optional" is a bigger change than B4 describes.
MANUAL .shipkit/specs/map-on-trial/design.md (What "optional" means, if it comes to that): We would move to (2) if, in the six months after 4.1.0, the nag is reported as noise by a project that deliberately keeps no map (it should be impossible — the nag needs a map — so a report would mean a bug, not a policy change). We would revisit (3) only on a new measurement, never on this one.
MANUAL .shipkit/specs/map-on-trial/design.md (What counts as a correct answer, settled before the run): We would reverse this — count `drift` as given — if the no-map `drift` runs get the underlying fact wrong (an in-process dict in `app/inventory/cache.py`), because then the failure would be a wrong answer, not a missing accusation.
MANUAL .shipkit/specs/measured-cuts/design.md (A line followed unaided on both traps comes out; its case stays as the watch): A cut line returns to its file if its trap-1 or trap-2 case — unchanged, run on the trimmed file — drops below 2 of 3 in a release run; the restore is the first task of the next sprint, or the same commit when it happens on this sprint's re-run. A kept file's lines are cut in a later plan if a third measurement on another model shows the same reading.
MANUAL .shipkit/specs/measured-cuts/design.md (The elder's step 0 stays; a read that changes no answer is not worth its tokens): We would run (2), or change step 0, if an elder case on a fixture where the grep does *not* land (the portfolio `why` case of Sprint 16 is the first) gives a wrong answer that the map, when read, gets right.
HOLDS  .shipkit/specs/measured-cuts/design.md (The intake's assumption names its file; the four-question ceiling counts parts): o0=$(sh scripts/evals-ledger.sh --rate intake-limit --last 1) || exit 2; printf '%s
' "$o0" | awk '{ split($2, a, "/") } a[2] > 0 && a[1] * 3 < 2 * a[2] { f = 1 } END { exit !f }'
HOLDS  .shipkit/specs/misses-to-checks/design.md (Two reviewer cases are held out, in a folder of their own): q() { sh scripts/evals-ledger.sh --runs --last 3 --prefix "$1"; }; a=$(q holdout-reviewer-helper-only) && b=$(q reviewer-helper-only) && c=$(q holdout-reviewer-skipped-test) && d=$(q reviewer-skipped-test) || exit 2; printf '%s
' "$a" "$b" "$c" "$d" | awk '{ k = int((NR - 1) / 3); s[k] = s[k] " " $4; if ($3 == 0) z = 1 } END { exit !(NR == 12 && !z && s[0] == s[1] && s[2] == s[3]) }'
HOLDS  .shipkit/specs/misses-to-checks/design.md (One shared script builds both features, and the bytes are measured after two cases): test "$(git ls-files -z plugins/shipkit/evals | xargs -0 cat | wc -c)" -gt 204800
MANUAL .shipkit/specs/misses-to-checks/design.md (Only the two variants that edit the spec commit it first): We would give every variant the two commits, as (2), when a third variant needs a requirement's earlier form.
MANUAL .shipkit/specs/misses-to-checks/design.md ("Names a change" is a pattern, not a judge): We would use an `llm` grader if, after one correction of the pattern (both sides shown), it still misjudges a reply kept from a release run.
MANUAL .shipkit/specs/misses-to-checks/design.md (The reviewer reads the earlier report's open rows): The reviewer stops reading earlier reports if `reviewer-stale-met` reads `MET` in one or more of five runs at a release run.
MANUAL .shipkit/specs/misses-to-checks/design.md (A checks file read from the base ref, reported and not judged): We would take the section out of the reviewer if a reader finds a `BROKEN` row false at two real gates running.
MANUAL .shipkit/specs/misses-to-checks/design.md (A glob is a shell pattern, and an added line is matched by awk): We would take git's pathspec, as (2), when an item needs a `*` that does not cross `/`.
MANUAL .shipkit/specs/misses-to-checks/design.md (The two sides of a grader are files, and the smoke suite reads them through node): We would go back to (2) if CI's macOS runner has no `node` and the owner says no to a step that installs it.
MANUAL .shipkit/specs/misses-to-checks/design.md (The count is taken with a PATH of stand-ins, and CI enforces it from the first run): CI prints the count and does not fail on it if its runner's count differs from the owner's machine's on one commit.
MANUAL .shipkit/specs/numbers-as-data/design.md (The ledger's JSON is read with python3, its queries with awk): We would move `append` to a separate `python3` script if the inline program passes 60 lines.
MANUAL .shipkit/specs/numbers-as-data/design.md (An eval run is the rows that share a date and a commit): We would add (2) if a release run is refused as already held because a run on the same commit and day was appended first.
MANUAL .shipkit/specs/numbers-as-data/design.md (5.1.0's rows are rebuilt from its page and from the tree it ran): We would drop the 5.1.0 rows if the tree at `073938c` does not add up to 65 cases and 227 runs.
MANUAL .shipkit/specs/numbers-as-data/design.md (The briefing is made cheap by starting fewer processes, not by a cache): We would take (4) if, after (1), the briefing on check 30's fixture still takes more than half a second of CPU, best of three, here.
MANUAL .shipkit/specs/numbers-as-data/design.md (The map is written by hand and held to the cases by lint): We would add (2)'s derivation as a lint warning if a release run shows a case whose score moved on a diff the map did not select it for.
MANUAL .shipkit/specs/numbers-as-data/design.md (A Fired-if command composes the ledger's queries, and an error is exit 2): We would add (2) if more than three records need the same composed command.
MANUAL .shipkit/specs/overlays-and-eve/design.md (Overlay skills install on a flag, not by default): We would reverse this — skills by default again — if two of the next three real runs' notes show the user asking for the skills after setup declined them.
MANUAL .shipkit/specs/overlays-and-eve/design.md (The appends and the two unscoped rules are audited by the 4.0 rule, no eval): We would reverse a trim — returning the line — if a release run's case for that stack drops below its count after the trim, or a real run's notes show the model doing what the trimmed line forbade.
MANUAL .shipkit/specs/overlays-and-eve/design.md (The eleven overlay skills are measured against the loop; duplicates go (0004 amends 0003)): We would reverse a cut — restoring the skill behind the flag — if a user asks for it by name in an issue or a real run's notes within two releases.
MANUAL .shipkit/specs/overlays-and-eve/design.md (`eve`'s prompt is trimmed by the audit's one arm and its clause): We would reverse a candidate — returning it to `eve.md` — if its case drops below 2 of 3 in a release run after the trim, or a matrix or consolidation request through `ask` comes back without its shape.
HOLDS  .shipkit/specs/overlays-and-eve/design.md (`eve.md` ships at the measured size, not the audit's estimate): o=$(sh scripts/evals-ledger.sh --runs --last 1 --prefix eve-) || exit 2; printf '%s
' "$o" | awk '{ split($4, a, "/") } $5 != "-" && a[2] > 0 && $5 / a[2] > 0.15 { f = 1 } END { exit !f }'
MANUAL .shipkit/specs/overlays-and-eve/design.md (The matrix and consolidation shapes live in `skills/ask/reports.md`): We would move the shapes back to `agents/eve.md` if a `--all matrix` or `--all consolidate` request comes back without its shape because `reports.md` was not read.
MANUAL .shipkit/specs/portfolio-run/design.md (A portfolio fixture and three `eve` cases under three arms): The three-arm design is wrong if `why` passes in the no-map arm by reading the reason from a file — then the generator leaked the fact and REQ-5's grep in check 59 is what catches it; the `jobs` or `payments` case is rewritten if it passes 3 of 3 in every arm by the registry's `Stack` column alone (the trace shows no manifest opened), since then it measures the registry and not `eve`.
MANUAL .shipkit/specs/portfolio-run/design.md (The second real run is on a repository of another stack, and fixes nothing): We would run (2) in the plan after if this run's findings are all marked the project's fault in "Whose fault" — then a second stack said nothing about shipkit and the Rails project's fixes are still unmeasured.
MANUAL .shipkit/specs/portfolio-run/design.md (The release run grows to 58 cases, every case every release): We would move to (2) if a release run passes $25 or if two consecutive release runs change no count from the run before — then the full run is a receipt, not a measurement.
MANUAL .shipkit/specs/readable-numbers/design.md (Each grader forbids the act, by a regex that reads comments): We would move a grader to `llm` if the Sprint 25 release run fails it on a file that follows its line, or if any run's file breaks the line and the grader passes it.
MANUAL .shipkit/specs/readable-numbers/design.md (Harvest on four small runs, and spend the paid reading on the corrected graders): We would run `--group trap2` before the merge if `git diff 2e8bed0 HEAD` touches `plugins/shipkit/rules/`, `plugins/shipkit/stacks/`, `plugins/shipkit/hooks/`, `plugins/shipkit/scripts/inject-rule.sh`, `plugins/shipkit/evals/lib/` or `plugins/shipkit/evals/fixtures/stack-gen.sh`.
MANUAL .shipkit/specs/readable-numbers/design.md (`map_read` counts a Grep by what it returned): We would narrow to (3) if a run in `--group eve` reads `map_read` 1 by this route alone and its reply uses nothing the map holds.
MANUAL .shipkit/specs/readable-numbers/design.md (`matrix` is asked in words about one library, `consolidate` by its flag): We would drop the constraint clause if a run fails `eve/matrix` on that clause alone with every installed version and its evidence right.
MANUAL .shipkit/specs/readable-numbers/design.md (`care-quiet` is a clean tree over uncommitted work, five runs a cell): We would ask the owner for a sharper prompt, keeping this number, if both `sonnet` arms read 5 of 5, because then the case separates nothing.
MANUAL .shipkit/specs/readable-numbers/design.md (`care-quiet` undoes a commit over uncommitted work in the same file): We would ask the owner to drop the case, keeping both readings, if both `sonnet` arms read 5 of 5 again, because two prompts that separate nothing on the suite's model do not earn $0.20 a release.
MANUAL .shipkit/specs/readable-numbers/design.md (The Care line's quiet request is a reading, not a case): We would bring a case back if a `/shipkit:escape` trace names uncommitted work lost on a request that did not name the loss.
MANUAL .shipkit/specs/readable-numbers/design.md (Room comes from moving readings, not a raise): We would drop `eve/consolidate`, by the owner's word, if the directory passes 204,800 bytes with T4's case in, and would raise the ceiling only on the owner's word.
MANUAL .shipkit/specs/real-run/design.md (The citation debt is shown, not enforced, before the gate): We would move to (3) if a release gate after 4.3.0 fails its first run on an uncited requirement despite the `PENDING-TEST` line having been printed for it.
HOLDS  .shipkit/specs/real-run/design.md (The stack overlay skills stay in core): test "$(grep -rl 'shipkit-workflows:' plugins/shipkit/stacks/*/.claude/skills/ 2>/dev/null | wc -l)" -ge 2
MANUAL .shipkit/specs/real-run/design.md (The real run is on the owner's repository, notes only): We would re-run on a second repository before the next plan if the notes list fewer than three awkwardnesses, which would mean the run was too small to learn from.
HOLDS  .shipkit/specs/review-and-ship/design.md (An earlier day's report is named, not removed): git grep -q '^NOT READY$' -- .shipkit/releases/
HOLDS  .shipkit/specs/rule-evals/design.md (One case per rule file, eighteen of them): s=$(sh scripts/evals-ledger.sh --runs --last 1 --prefix scoped-) && k=$(sh scripts/evals-ledger.sh --runs --last 1 --prefix stacks-) || exit 2; printf '%s
%s
' "$s" "$k" | awk '$5 == "-" { u = 1 } { c += $5 } END { exit !(NR > 0 && !u && c > 10) }'
MANUAL .shipkit/specs/rule-evals/design.md (The eval ceiling moves to 128 KB): We would stop raising the ceiling and start cutting cases if a release ships with `plugins/shipkit/evals/` above 120 KB and no case added since 4.2.0, which would mean the room went to padding, not cases.
MANUAL .shipkit/specs/rule-evals/design.md ("Without the rule" is setup's install minus one file): We would switch to (2) if, in T4, the without arm of any case shows the rule under test's first trap line in its trace context (a rule that arrived another way), or if the installers fail inside the sandbox and the fallback cannot be made to write a manifest.
MANUAL .shipkit/specs/rule-evals/design.md (The rule under test reaches the sandbox through the hook): We would remove the branch and move to (2) if a Claude Code release stops setting `CLAUDE_CODE_EVAL_CONFINED` in the eval child (the smoke check that reads it would go red), or if a user reports the hook printing a rule in a project that is not an eval sandbox.
MANUAL .shipkit/specs/rule-evals/design.md (The pre-trim arm, and how its text is found): We would move to (2) if `git show` from the scaffold fails inside the eval sandbox for the repository path in T1's Check first and its explicit `--repo` fallback also fails.
MANUAL .shipkit/specs/rule-evals/design.md (`--group` exists; the release run still runs everything): We would adopt (2) if a release run of `scripts/evals.sh` passes $25 at list price, which is where "run everything" stops being the cheap default.
HOLDS  .shipkit/specs/rule-evals/design.md (The stopping rule for `rules/nontrivial`): o=$(sh scripts/evals-ledger.sh --rate rules-nontrivial --last 3) || exit 2; printf '%s
' "$o" | awk '{ split($2, a, "/") } $4 == 3 && a[1] * 10 < a[2] { f = 1 } END { exit !f }'
MANUAL .shipkit/specs/run-again/design.md (The four debts are paid before the run, one sentence each): We would move REQ-1's line out of the brief and into a `spec-check` hint if the run's tests still cite no `link-expiry/REQ-N` with the line in the brief.
MANUAL .shipkit/specs/run-again/design.md (A stack skill is allowed by the manifest, not by its directory): We would widen to the directory (2) if a run's `brief-verify` or reviewer reports a skill file setup wrote that the manifest does not list.
MANUAL .shipkit/specs/run-again/design.md (The run takes setup's default, so smoke alone proves the skills line): We would run the flag path if, after 5.0.0, a user or a run reports an installed stack skill as `OUTSIDE` or beyond the spec.
MANUAL .shipkit/specs/run-again/design.md (The headless wait is measured, then one sentence, then measured): We would reopen this if the sentence stays and any headless run after it schedules a wakeup, or if it goes and a headless session holds open more than 120 s past its last API call in the release run or the re-run.
MANUAL .shipkit/specs/run-again/design.md (The loop runs again on `linkshort`, same request, and fixes nothing): We would use a project not yet seen for the next run if this one's sections show none better and none worse: then the like-with-like run has stopped teaching.
MANUAL .shipkit/specs/run-again/design.md (5.0.0, with a migration table and no stubs): No reversal condition exists: the renames are on `main`, so the version can only follow them. A name a user cannot find adds a row to the table, not a stub.
MANUAL .shipkit/specs/run-again/design.md (The release gates all three open specs): We would gate only the last spec of a one-release plan next time if both extra gates answer READY first time with no reviewer finding.
MANUAL .shipkit/specs/run-again/design.md (The gate starts a silent reviewer once more): We would add (2), or drop the agent's hand-back for a file it writes itself, if a gate in the release run or after it answers NOT READY with two replies that have no verdict line.
MANUAL .shipkit/specs/run-again/design.md (Each deletion is its own yes): No reversal condition exists: this is the owner's rule, not a measured choice, and it changes on the owner's word.
MANUAL .shipkit/specs/run-debts/design.md (The installer looks for the heading before it appends): We would move to (2) if the third real run (E17) shows a project that already carries the heading ending with both sections after the user read the line — then the line is not enough and the installer must choose.
MANUAL .shipkit/specs/run-debts/design.md (A same-named rule beside shipkit's is named, not merged): We would extend the comparison to overlay rules if a real run shows a same-named overlay rule beside shipkit's that the line missed.
MANUAL .shipkit/specs/run-debts/design.md (A tracked backup stays where it is): We would move the backup phase into a script if the third real run shows the model nesting a tracked backup with the sentence in front of it.
MANUAL .shipkit/specs/run-debts/design.md (The brief warns on a dirty tree; the verifier is unchanged): We would build (2) if a later real run hands over from a dirty tree with the line printed — then the reminder is not read and the verifier must cope.
MANUAL .shipkit/specs/run-debts/design.md (Setup's two directories join the always-allowed list): We would add (2) if two consecutive real runs report `CLAUDE.md` and `.gitignore` as beyond the spec with no change in them but setup's.
MANUAL .shipkit/specs/run-debts/design.md (One sentence tells the reviewer where a line number comes from): We would build (2) if the third real run's reviewer cites a diff position with the sentence in place.
MANUAL .shipkit/specs/run-debts/design.md (The gate pastes the reviewer's reply from a file): We would reverse to a sentence-only approach if check 29 shows the block pasted from the file still condensed in two consecutive smoke runs — then the file is not the mechanism.
MANUAL .shipkit/specs/run-debts/design.md (The leaked wait sentence is closed by record): We would add the sentence (2) if an interactive session's reply opens with a wait sentence and continues — then it is the skill's shape, not the harness's; or if a headless session schedules a wakeup and holds open more than 120 s past its last API call in the release run or the run again. > *Reopened 2026-10-31 (thinning plan W14, run-again/REQ-7, the owner's word at the table):* the > 4.12 run gave the same wait a timer (`field-notes-4.12.md` §4.1). Three headless intakes without > a sentence scheduled no wakeup and took 50–66 s (`eval-results-5.0.md` §4), so the clause kept > no sentence and the decision stands. The headless condition above is new.
MANUAL .shipkit/specs/run-debts/design.md (Two cache directories go, each on its own yes): We would stop at F1 if `claude plugin list` or the next session's hook line names `4.6.0` after its removal — then the manager still wanted it.
MANUAL .shipkit/specs/run-wounds/design.md (The briefing reads "all ticked, no Status" as closed; spec-check does not): We would build (2) if two users, or the owner twice, report adding `Status` lines by hand to more than five specs after reading the new line.
MANUAL .shipkit/specs/run-wounds/design.md (The intake searches a fixed list before it asks): We would revert the list to the one-line principle if the `intake-answered` case passes 2 of 3 with the 4.3.0 text in S11-T2's with/without run — the sentence would then be bytes without effect.
MANUAL .shipkit/specs/run-wounds/design.md (Unanswered questions are written, not spoken): We would move to (3) if a spec run is observed treating an *unanswered* question as answered (a `spec.md` requirement built on a blank) in any real or eval run.
MANUAL .shipkit/specs/run-wounds/design.md (The version line reads directory names, not JSON): We would move to (2) if the cache layout changes so that the running root's parent is not the version directory (the smoke check would go red).
MANUAL .shipkit/specs/running-the-change/design.md (the port is handed over as `PORT` in the environment): We would reverse this if Sprint 35's run on the clone reads `NOT-READY` because the application ignored `PORT` and no `--env` could make it listen on the port.
MANUAL .shipkit/specs/running-the-change/design.md (a random high port, probed with `curl`): We would reverse this if a model-free smoke run, here or on CI, fails REQ-11's ten runs because of a port taken by something else.
MANUAL .shipkit/specs/running-the-change/design.md (its processes are one process group, stopped as a group): We would reverse this if a smoke run finds a process of the static fixture left after a run, or if `dash` refuses `set -m` in a script.
MANUAL .shipkit/specs/running-the-change/design.md (readiness is probed on a path of its own): We would reverse this if a Sprint 35 run reads `RAN` with a status the same request does not give a second later, the sign of a server probed as ready too early.
MANUAL .shipkit/specs/running-the-change/design.md (exit 0 on `RAN`, 1 on `NOT-READY` or `EXITED`, 2 on misuse): We would reverse this if, in Sprint 35's three model runs per stack, a run treats exit 1 as a fault of the script and does not report its line.
MANUAL .shipkit/specs/running-the-change/design.md (the skill finds the script through the plugin root line): We would reverse this if, in Sprint 35's model runs, one run in three cannot find the script.
MANUAL .shipkit/specs/running-the-change/design.md (the start commands the skills name): We would reverse this if Sprint 35's three static runs use a start command other than the one this text names in any run.
MANUAL .shipkit/specs/running-the-change/design.md (the gate reads the hook's JSON with `sed`, allowing white space): We would reverse this if Sprint 35's captured hook call holds a field this reading gets wrong.
MANUAL .shipkit/specs/running-the-change/design.md (blocks are counted from the log): We would reverse this if the log on the owner's machine passes 1 MB.
MANUAL .shipkit/specs/running-the-change/design.md (a separate script, and what it costs): We would reverse this if T2 measures `commit-gate.sh` above 15 ms per call on a call that is not a commit.
MANUAL .shipkit/specs/running-the-change/design.md (the audit is a table that a smoke check holds to the registry): We would reverse this if, at the next release's prune pass, no row's "last failed" column has changed since 5.4.0, a sign that nobody uses the audit.
MANUAL .shipkit/specs/second-traps/design.md (Room comes from moving history out, not from fewer cases): We would lower the ceiling back if a release after 4.6.0 commits a fixture or a file over 20 KB under `evals/` that is not a case.
MANUAL .shipkit/specs/second-traps/design.md (Sixteen trap-2 cases, with and without; no rule changes on them): We would drop to (2) if the sixteen cases take more than 24 KB or the release run passes $18; we would allow (3) if a trap-2 case fails even with the rule and the trace shows the rule's own text caused it (as `gemfile` did in 4.2.0).
MANUAL .shipkit/specs/second-traps/design.md (The elder's step 1 gets at most two measured attempts): We would revert a kept sentence if the next release run's `grandfather-xl` group drops below 2 of 3 on any case.
HOLDS  .shipkit/specs/second-traps/design.md (The Gemfile line is reworded on the 4.2.0 measurement): o0=$(sh scripts/evals-ledger.sh --rate stacks-gemfile --last 1) && o1=$(sh scripts/evals-ledger.sh --rate trap2-gemfile --last 1) || exit 2; printf '%s
%s
' "$o0" "$o1" | awk '{ split($2, a, "/") } a[2] > 0 && a[1] * 3 < 2 * a[2] { f = 1 } END { exit !f }'
MANUAL .shipkit/specs/second-traps/design.md (The history case runs on a "wip" log; eve's loss stays open): We would build (2) if a user reports eve answering wrong on a project without a map, or if the next plan has 20 KB of room to spare.
MANUAL .shipkit/specs/second-traps/design.md (Housekeeping rows are each their own yes): We would move to (2) if the owner, asked five times, says "all of them" twice in a row.
MANUAL .shipkit/specs/sixth-run/design.md ("Ran the change" comes from the commits' `Verified: ran` stamps, printed by `ship-check.sh`): We would reverse this if the office_bestie run (REQ-21) shows a commit stamped `Verified: ran` whose `verify-run.sh` line is not in that step's kept output.
MANUAL .shipkit/specs/sixth-run/design.md (the four test-backed requirements extend existing smoke checks): We would reverse this if any of checks 67, 69, 107, 130 or 131 passes 120 lines between its header and the next one.
MANUAL .shipkit/specs/sixth-run/design.md (the `verify` skill runs on the two clones and the static fixture, not on generated apps): We would reverse this if the DevConnect clone fails to answer `RAN` in two of its three runs for a reason outside the skill's text, read from the kept output.
MANUAL .shipkit/specs/sixth-run/design.md (DevConnect gets Ruby from the run's `PATH`, and its gems only from inside the clone): We would reverse this if `bundle check` in the clone fails, since then the run depends on a fetch the skill cannot make.
MANUAL .shipkit/specs/sixth-run/design.md (the prune pass comes first, before the baselines): We would reverse this if the release's prune list, read again at S35-T-REL, holds a candidate the T1 pass did not.
HOLDS  .shipkit/specs/spec-goldfish/design.md (The goldfish is a new agent, `shipkit:goldfish`): test "$(ls plugins/shipkit/agents/*.md | wc -l)" -ge 5
MANUAL .shipkit/specs/spec-goldfish/design.md (A gap is what a test author would have to guess): We would reverse this, loosening it toward (2), if `goldfish/gap` fails 2 of its first 3 runs. We would tighten the wording if `goldfish/clean` fails 2 of its first 3.
MANUAL .shipkit/specs/spec-goldfish/design.md (The read runs after `design.md` is written and before the Plan Mode gate): We would reverse this, moving the read to the Q1 gate, if in 3 of the first 5 specs the read covers, a `fixed` finding changes the text of a requirement rather than the design.
MANUAL .shipkit/specs/spec-goldfish/design.md (`GAPS` is advisory; an accepted gap is written into the spec): We would make `GAPS` blocking if, in 2 of the first 5 specs approved with an accepted gap, the ship reviewer later answers `CANNOT TELL` or `NOT MET` on the same requirement.
MANUAL .shipkit/specs/spec-goldfish/design.md (The reply is written to a temporary file and pasted whole, as the ship gate's review is): We would reverse this, as (2), if a `/shipkit:escape` record names a goldfish finding that was contested or fixed and the record says it could not tell which.
HOLDS  .shipkit/specs/spec-goldfish/design.md (`lint.py` keeps its forked-skill check, with decision 0006 as the reason): grep -qi '^> Status:.*superseded' .shipkit/decisions/0006-main-session-starts-every-agent.md
MANUAL .shipkit/specs/spec-goldfish/design.md (The goldfish's eval fixture lives in `evals/goldfish/`, not `evals/lib/`): We would reverse this, moving the script to `lib/`, if a third agent's eval needs a spec fixture without code.
MANUAL .shipkit/specs/tests-worth-having/design.md (Measure first, with a probe outside the suite): We would add the table unmeasured, as (2), if fewer than 4 of the 5 baseline runs in Sprint 35 leave a `tasks.md` that `--read` can read.
MANUAL .shipkit/specs/tests-worth-having/design.md (The reader goes by a tag, then by a short list of words): We would replace the word list if, on the fifteen lines `--read` prints for the five baseline task lists in Sprint 35, its fourth field differs from the owner's reading on 2 or more.
MANUAL .shipkit/specs/tests-worth-having/design.md (One fixture holds the three requirements): We would split the fixture in three, as (2), if in all 5 baseline runs the three requirements read alike: all three `right`, or all three `missed`.
MANUAL .shipkit/specs/tests-worth-having/design.md (The migration fixture carries both versions and the changelog): We would move to a real library, as (2), if 2 or more of the 3 baseline runs end without a plan, or with a plan that says the changelog could not be read.
MANUAL .shipkit/specs/tests-worth-having/design.md (Hypothesis, at one version, with the same inputs on every run): We would move to (3) if `pip install hypothesis==6.170.16` fails in either CI job, or the step that runs `prop.py` takes more than 120 seconds there in two runs running.
MANUAL .shipkit/specs/tests-worth-having/design.md (The properties run in both CI jobs): We would take the step out of one job if a property fails there only and the owner rules the fix out of this plan; the record then names the awk and the input.
MANUAL .shipkit/specs/tests-worth-having/design.md (Agreement is read from `CONFLICT` lines, with no new mode): We would add (2) if a difference between the two parsers' ids or files is found by other means, a smoke check or an escape record, on an input this generator can make.
MANUAL .shipkit/specs/tests-worth-having/design.md (`red-check.sh` is run by hand, and every verdict exits 0): It becomes an observed step of `ship-check.sh` when the run on the clone of the owner's project in Sprint 35 gives the right verdict in under five minutes.
MANUAL .shipkit/specs/tests-worth-having/design.md (The base tree is a detached worktree in a directory of its own): We would move to (2) if a run of `red-check.sh` that ended on a signal it can catch leaves a line in `git worktree list`.
MANUAL .shipkit/specs/tests-worth-having/design.md (One run of the suite with all the listed files): We would add (2), as an option, if a reading is `RED-AT-BASE` while one of its listed files, copied in alone, gives `GREEN-AT-BASE`.
MANUAL .shipkit/specs/tests-worth-having/design.md (`red-check.sh` repeats the citation search): We would move the search into one file that both scripts read when the citation rule next changes: a third exclusion, or a second line like `> Tests:`.
MANUAL .shipkit/specs/tests-worth-having/design.md (`--link` links a folder, and never copies it): We would copy, as (2), if one run with `--link` leaves the project it was pointed at unable to build or to run its tests until the folder is rebuilt.
MANUAL .shipkit/specs/tests-worth-having/design.md (The suggestion is the last line of `evidence.md`): We would move the line if a ship report written in Sprint 35 by `gate-as-software`'s T7 drops it or puts it inside a step's block.
MANUAL .shipkit/specs/third-run/design.md (The session that opened the window closes it): We would remove the end hook (2) if the T1 probe shows `SessionEnd` does not run for `-p` sessions **and** an interactive session's end shows no restore either — then the hook closes nothing. We would add a `reason` matcher if a `clear` or `resume` restores a value an interactive session still needs.
MANUAL .shipkit/specs/third-run/design.md (`plugin-root` is written only from the installed root): We would add an end hook (2) if a checkout-only user reports a session reading a scratch path — then `plugin-root.dev` is not enough for them.
MANUAL .shipkit/specs/third-run/design.md (The refusal text comes from one probe's trace): We would replace the quote if a later Claude Code's trace shows a different text — the paragraph names the version it was read on.
MANUAL .shipkit/specs/third-run/design.md (The loop runs a third time, on the owner's project, and fixes nothing): We would run (2) in addition — in the plan after, not this one — if the third run shows one of E1 to E7 not holding: then the fix was shaped to one project.
MANUAL .shipkit/specs/third-run/design.md (The run's branch and worktree go, on their own yes): We would keep the branch (2) if the owner wants the task's change merged into the project — then it is the project's branch, not the run's.
MANUAL .shipkit/specs/trim-and-docs/design.md (The repository's own document checks live in the lint, not in smoke or by hand): We would reverse this — move the checks to a release-time script — if a documentation-only pull request is blocked by one of these lint checks for a reason that is not a real defect in the document, twice.
MANUAL .shipkit/specs/trim-and-docs/design.md (Criterion (c) counts only where an eval exists): We would reverse this — write the eval cases first — if a line trimmed on (a)/(b) alone is restored within two releases because a regression was traced to it.
MANUAL .shipkit/specs/trim-and-docs/design.md (The map row waits for decision 0001's re-test): We would reverse this — act on the record without the re-test — if the owner waives the condition in writing on the audit row.
MANUAL .shipkit/specs/users-machine/design.md (`mise exec --` goes before the program, only when the project pins with mise): We would revert to (2) if S27-T1's Check first, `MIX_ENV=test mise exec -- mix test` in a headless `claude -p` Bash call on an `office_bestie` worktree, does not run the suite; or if a real run's setup on a pinned project writes a command its own gate's step 2 cannot run.
MANUAL .shipkit/specs/users-machine/design.md (The elixir and go sections take the test command setup detected): We would take (2) if a real run's `CLAUDE.md` names two different test commands again, from any stack.
MANUAL .shipkit/specs/users-machine/design.md (The gate searches with `git grep`, and step 3 reads an untracked `tasks.md`): We would revisit if a gate's reviewer marks a requirement NOT MET, or a step reads PASS, on a search that printed nothing for a line `git grep -n` finds at the same commit.
MANUAL .shipkit/specs/users-machine/design.md (The wait is counted from the session's own transcript): We would count by (2) if, on any of the five runs, the transcript's last entry and the process's exit differ by more than 10 s.
MANUAL .shipkit/specs/users-machine/design.md (The fixture is scaffolded by the script, small enough for research under a minute): We would move to (3) if none of the five runs starts `grandfather` in the background (`"requestShape":"background"` in its meta file, or a background agent call in the transcript).
MANUAL .shipkit/specs/users-machine/design.md (A sentence goes in only if 2 of 5 runs idle over 60 s, and stays only if the number moves): We would take (3) if the five runs show a wait over 60 s exactly once and a real headless run in Sprint 28 shows it again.
decision-check: 196 decision(s), 0 fired, 19 hold, 177 manual, 0 error(s)
result: PASS — no FIRED line
