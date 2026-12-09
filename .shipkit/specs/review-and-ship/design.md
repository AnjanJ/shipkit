# Design: Reviewer and ship gate (Sprint 4, release 3.5.0)

## Approach

The reviewer is an agent with read-only tools that is handed two things — a spec's name and a
base ref — and nothing the implementer said. The gate is a skill that runs inline in the main
session: it runs two scripts, starts the reviewer, reads the answers and writes a report. The
main session starts the reviewer; no agent starts another.

---

## Decision: The reviewer uses the session's model   (→ REQ-2, REQ-6)

> **Superseded on 2026-10-31** by the record that follows. Its own clause fired: 21 of the 55
> reviews on Opus 5.5 cost more than $2 at list price, the highest $9.34. Kept as written, below,
> so the reasoning stays readable.

**Context.** The reviewer reads a spec and a diff and judges each requirement. A wrong `MET`
is the costly error: it lets unfinished work through the gate. The owner settled this as A4.
Whether an agent file may omit `model:` and inherit the session's model is a platform claim
the plan has not yet tested; S4-T1 checks it first.

**Alternatives.**
1. No `model:` in the agent file; it inherits the session's model.
2. Pin `model: sonnet` to cap the cost of every review.
3. Pin the most capable model available, whatever the session uses.

**Case for (1).** The review is only worth running if it is at least as careful as the work
it checks; a reviewer weaker than the implementer waves through what it cannot follow. The
user has already chosen what they are willing to pay for in this session. Option 3 names a
model that will be out of date within a release or two.

**Case against (1).** A review costs whatever the session costs, on every ship. A user on a
small model gets a small reviewer and may not realise it. And the result of the gate now
depends on which model the session happened to be using.

**Decision.** We chose (1). If the platform does not allow an agent to omit `model:`, the
written fallback is `model: sonnet`.
**Falsifiability.** We would reverse this — pin a model — if the `reviewer/missing-req` eval
passes on `sonnet` and fails on the session default in two of three runs, or if a single
`/shipkit:ship` review of a sprint-sized diff costs more than $2 at list price.

---

## Decision: The reviewer runs on `sonnet`   (→ REQ-2, REQ-6)

> **Superseded on 2026-12-09** by the record that follows, on the owner's word. Neither of its
> reversal conditions had fired. Kept as written, below, so the reasoning stays readable.

Supersedes "The reviewer uses the session's model".

**Context.** That record would pin a model if a single review cost more than $2 at list price.
The transcripts from 2026-10-05 to 2026-10-31 hold 89 reviews in real repositories, 55 of them on
Opus 5.5. 21 of the 55 cost more than $2, the highest $9.34. The 55 came to $112.34; the same
tokens at `sonnet` prices come to $65.29. Diff size was not measured, so how many of the 21 were
sprint-sized is not known. The owner reversed the record on 2026-10-31.

**Alternatives.**
1. Keep `model: inherit`.
2. Pin `model: sonnet`.
3. Pin `model: haiku`.

**Case for (2).** The evals already grade the reviewer on `sonnet`, so the model that runs becomes
the model that was measured: all four `reviewer` cases passed 3 of 3 on 2026-10-31
(`docs/design/eval-results-5.1.md` §2). The gate's result stops depending on which model the
session happened to be using, which was a case against the old record. Option 3 has no eval
behind it.

**Case against (2).** The old worry stands: a reviewer weaker than the implementer waves through
what it cannot follow. All 97 eval runs of the reviewer in those transcripts were on `sonnet`, so
nothing compares it with Opus, and the fixtures are small. A session on `haiku` now pays more for
a review than it did.

**Decision.** We chose (2).
**Falsifiability.** We would reverse this if a `/shipkit:escape` trace names a `MET` from a
`sonnet` reviewer as the link that broke, or if a `reviewer` case passes on Opus and fails on
`sonnet` in two of three runs.

---

## Decision: The reviewer runs on `opus` at `xhigh` effort   (→ REQ-2, REQ-6)

Supersedes "The reviewer runs on `sonnet`".

**Context.** On 2026-12-09 the owner said Opus 5.5 is the model for most work, at high to xhigh
effort, always. The implementer is Opus at xhigh, so a `sonnet` reviewer is the weaker reader the
first record worried about: one that waves through what it cannot follow. Claude Code's
subagent docs (`code.claude.com/docs/en/sub-agents`, read 2026-12-09) say an agent's `model`
field comes before `CLAUDE_CODE_SUBAGENT_MODEL` unless `CLAUDE_CODE_SUBAGENT_MODEL_FORCE` is set,
and that an `effort` field (`low` to `max`) sets the agent's effort; without one, an agent on a
model other than the session's does not take the session's level.

**Alternatives.**
1. Keep `model: sonnet`.
2. `model: opus`, effort left to the session.
3. `model: opus` and `effort: xhigh`.

**Case for (3).** The gate is read by a model as strong as the one that wrote the code, at the
effort the owner works at. Pinning the effort too keeps the result from depending on the session,
the reason the `sonnet` record gave for pinning a model: under (2) a session on `sonnet` would
start an Opus reviewer at Opus's default effort.

**Case against (3).** Cost. The 55 Opus reviews of October came to $112.34 at list price, against
$65.29 on `sonnet` for the same tokens, and xhigh thinks longer than they did. The evals graded
the reviewer on `sonnet` until now (`EVALS_MODEL` sets the session, and the agent's own field
outranks it), so no `reviewer` case has a result on Opus yet. The docs don't say whether a plugin
agent's `effort` field is honoured; they list the fields plugin agents ignore, and `effort` is not
among them.

**Decision.** We chose (3).
**Falsifiability.** We would reverse this if a `reviewer` case that passes on `sonnet` fails on
Opus at xhigh in two of three runs, or if the owner sets a cost ceiling per review that Opus
reviews pass.

---

## Decision: The gate is a skill, not a script   (→ REQ-10, REQ-11)

**Superseded** on 2026-11-18 by "The gate's command steps are run by a script" in
`.shipkit/specs/gate-as-software/design.md`, on the owner's word. Its reversal condition had not
fired. The record below is kept as it was written.

**Context.** Five of the gate's seven steps are mechanical (run a script, run the tests, grep
for unticked boxes, check `git status`). Two need judgement: the reviewer's verdict, and
whether each decision's reversal condition is concrete. Sprints 2 and 3 built scripts wherever
a script could do the job.

**Alternatives.**
1. A skill, `/shipkit:ship`, run inline, that calls the scripts for the mechanical steps.
2. A script, `ship.sh`, that does the mechanical steps and cannot do the other two.
3. A script for the five mechanical steps plus a skill that wraps it and adds the two.

**Case for (1).** Starting the reviewer is something only the main session can do. Finding the
project's test command, asking for it once, and asking before setting `Status: shipped` are
conversations. The mechanical steps are each one command; a wrapper script around five
commands would add a file without removing any judgement.

**Case against (1).** A skill's steps are instructions a model follows, not code: it can skip
one, or report `PASS` for a command it did not run. The scripts in Sprints 2 and 3 cannot do
that. The gate is the place that matters most and it is the least mechanically enforced.

**Decision.** We chose (1). The report must carry the evidence for every step — the command
and the tail of its output — so that a skipped or invented step is visible to a reader.
**Falsifiability.** We would reverse this — move the mechanical steps into a script, option
3 — if a gate report in this plan records `PASS` for a step whose evidence is missing or does
not match a re-run, even once.

---

## Decision: An earlier day's report is named, not removed   (→ REQ-14, REQ-20)

**Context.** The report's name carries the date the gate ran, so a re-run on a later day writes
a second file and leaves the first. At the 5.1.0 release, `fourth-project`'s re-run of
2026-11-05 wrote its READY report beside the first run's NOT READY report of 2026-11-04,
untracked, and nothing in the gate's reply said so. Step 7 already lets such a file stand.

**Alternatives.**
1. Name the earlier file in the reply as superseded, and leave it.
2. Remove it while writing the new report.
3. Drop the date from the name, so that a re-run overwrites.

**Case for (1).** REQ-14 says the gate changes no file but its report, and the Care rule asks
before deleting, which a headless gate cannot do. One line in the reply reaches the person who
commits the report. Under (3), committed reports would lose the date that people and scripts
read them by.

**Case against (1).** The file is still removed by hand, and a reply nobody reads changes
nothing: a NOT READY report can still be committed beside its READY one. Smoke check 83 reads
the skill's text, not a gate's reply; no gate has run with the sentence yet.

**Decision.** We chose (1).
**Falsifiability.** We would reverse this if a NOT READY report is committed to
`.shipkit/releases/`.
**Fired-if.** `git grep -q '^NOT READY$' -- .shipkit/releases/`

---

## Data / interface changes

- New agent `reviewer` (core goes from 5 to 6 agents) — REQ-1 to REQ-8.
- New skills `/shipkit:ship` and `/shipkit:escape` (core goes from 14 to 16 skills) — REQ-10
  to REQ-18.
- `spec-check.sh` gains `--as-shipped` — REQ-9.
- New files a project accumulates: `.shipkit/releases/<date>-<slug>.md` and
  `.shipkit/escapes/NNNN-<slug>.md` — REQ-11, REQ-18.
- New eval cases under `plugins/shipkit/evals/reviewer/` and `evals/escape/` — REQ-2, REQ-6,
  REQ-16, REQ-17.
