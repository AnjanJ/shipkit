---
description: "Write a spec for a non-trivial feature: the three questions as .shipkit/specs/ files, requirements in EARS, design as decision records. TRIGGER when: the user asks to spec, plan or design a feature or multi-file change. DO NOT TRIGGER when: the change is trivial, or they want a map or an explainer."
user-invocable: true
argument-hint: "<feature-slug> [requirements|design|tasks]"
---

<!-- Runs INLINE (no context: fork) on purpose: it interviews the user through the three
     questions and needs AskUserQuestion for the Q1→Q2→Q3 approval gates, which forked
     skills cannot use. It delegates heavy codebase research to the built-in `Explore` agent so the
     interview stays cheap; native Plan Mode is the review gate before tasks. -->

# /shipkit:spec — Spec a Non-Trivial Feature

Turn a feature idea into a durable, verified spec before building it: the **three questions**,
written to `.shipkit/specs/<feature-slug>/`. This is the forward-looking half of shipkit's
knowledge layer — `PROJECT_MAP.md` says what exists; a spec says what you're about to build.

Governed by the `spec-driven` rule (the three questions, EARS) and the `decisions` rule (the
five-part decision format). Both are in your context — injected by the shipkit session hook, or
installed at `.claude/rules/shipkit/` by `/shipkit:setup`; if neither, read them from
`<plugin root>/rules/`. This skill runs the interview that produces the artifacts those rules
describe, and @reference.md carries every template you need.

**Spec non-trivial work only.** A typo or one-liner does not get a spec — if the request is
trivial, say so and just do it. See `rules/spec-driven.md` for the trivial-vs-non-trivial split.

## Arguments

`$ARGUMENTS` — `<feature-slug> [phase]`

- `<feature-slug>` — kebab-case name; the spec lives at `.shipkit/specs/<feature-slug>/`.
- *(no phase)* — run all three questions end-to-end (default).
- `requirements` — regenerate `spec.md` only (Q1).
- `design` — regenerate `design.md` only (Q2).
- `tasks` — regenerate `tasks.md` only (from an accepted `spec.md` + `design.md`).

If `.shipkit/specs/<feature-slug>/` already exists, read it and refine rather than overwrite.

## The interview — three questions, three gates

Delegate any heavy "how does the current code work?" reading to the built-in **`Explore`** agent
agent so the main context stays thin. Ask the user only what the code cannot tell you.

### Q1 — What are we building? → `spec.md`

0. **Intake first.** If `.shipkit/specs/<feature-slug>/intake.md` does not exist, run
   `/shipkit:intake` on the request before anything else: it checks the request against the
   product's non-goals, open specs and past decisions, and asks the few questions that change
   what gets built. If it says the request is trivial, stop — a trivial change gets no spec.
   If `intake.md` exists, read it: its answers, assumptions and out-of-scope list feed the
   requirements, and you do not ask those questions again.
1. Ask the user for the feature's purpose and the user-facing behavior, if not already given.
2. Write requirements in **EARS** (see @reference.md for the five patterns and worked examples),
   numbered `REQ-1`, `REQ-2`, … One testable behavior per requirement. Drop to a user story +
   acceptance bullets only where EARS is genuinely awkward, and say why.
3. Write `spec.md` now, with `> Status: draft` under a `> Spec not yet accepted.` line. Mark a
   requirement that is prose only with `[untested: <reason>]`.
4. **Gate:** show the requirements and get approval (AskUserQuestion) before designing. Wrong
   requirements make everything downstream wrong — this gate is the cheapest place to fix them.
5. **On approval:** replace the first line with the stamp
   `> Spec accepted at commit <sha> on <branch>.`, set `> Status: open`, and ask which files or
   folders the feature will live in; write them as `> Paths: a/, b/` (comma-separated). If the
   user does not know yet, propose paths from the codebase research and confirm them. Ask where
   the feature's tests live as well, and write the answer as `> Tests: a/, b/`: a citation
   counts only in a file there. If the user does not know yet, propose the project's test
   folder from the codebase research and confirm it.

### Q2 — How should it work? → `design.md`

1. Have the `Explore` agent surface the relevant existing code, boundaries, and constraints.
2. Write the approach as **decision records** — every real choice (with ≥2 alternatives) gets the
   five parts: Context, Alternatives, Case-for, Case-against, Decision + a **concrete
   falsifiability clause**. See @reference.md and `rules/decisions.md`. A vague clause is a bug.
3. Each design decision references the requirement(s) it serves (`→ REQ-2`).
4. **The goldfish reads it cold.** Start the `goldfish` agent (`shipkit:goldfish`) from the main
   session and give it only the slug, for example "Read the spec `refunds`." Do not tell it what
   the feature is for or what you meant, because the implementer will not hear that either. When
   the reply arrives, run `printf '%s\n' "${TMPDIR:-/tmp}/shipkit-spec-goldfish.out"`, `Write` the
   reply to the path it printed, whole and unchanged, and paste it to the owner from that file. If
   the reply has no `VERDICT:` line, start the goldfish once more with the same slug. If the second
   reply has none either, tell the owner the read failed and go on to the gate.
   If the owner has said "no goldfish", skip this step and step 5, and write
   `Goldfish: skipped on the owner's word (<date>)` under `## Goldfish` in `spec.md`.
5. **Every finding gets a disposition** before the gate, exactly one of:
   - `fixed`: you edited `spec.md` or `design.md` so the files answer it. Name at the gate any
     accepted requirement you edited.
   - `contested`: cite the `path:line` the goldfish could have read that answers it.
   - `escalated`: put it to the owner.
   A finding that only knowledge outside the files can answer is never `contested`. That knowledge
   goes into the spec, because the implementer is a goldfish too. If the owner accepts an escalated
   finding without a fix, write it under `## Goldfish` in `spec.md`, one line per gap:
   `Goldfish: GAPS accepted by owner — <REQ-N or term>`. If any finding was `fixed`, start the
   goldfish a second time, the same way. There are never more than two reads for one gate.
   `GAPS` does not stop the spec: once every finding has a disposition, go to the gate.
6. **Gate:** use **native Plan Mode** to present the design for approval before breaking it into
   tasks, together with the goldfish's reply and each finding's disposition. This is the review
   gate — don't write `tasks.md` until the design is accepted.

### Q3 — How will we know it's done? → tests + `tasks.md`

1. For each requirement, state the acceptance test that proves it (behavior-focused / BDD-style
   for user-facing behavior). The definition of done is a failing test, not a checkbox.
2. Write `tasks.md` in the format in @reference.md: ordered tasks, each citing the requirement
   it satisfies (`→ REQ-3`) and carrying four sub-lines — `Files` (the only files it may
   change), `Test` (the test that fails first), `After` (tasks that must be finished first, or
   `none`) and `Done when` (the command and what it must show). If two tasks list the same
   file, the later one comes after the earlier one: name it in `After`, or name a task that
   already comes after it. Name only the nearest predecessor — do not list every earlier task.
   Prefer test-before-implementation per `rules/shipkit.md`. Traceability runs
   requirement → task → code → test, and the test cites its requirement as
   `<feature-slug>/REQ-N`. The command in each `Done when` is the one
   `sh "<plugin root>/scripts/test-command.sh" .` prints. If it exits 1, ask the user for the
   test command once, and write that.
3. **Run the check and fix what it reports:**
   `sh "<plugin root>/scripts/spec-check.sh" . <feature-slug> --as-open` (the root is in the
   `shipkit: plugin root is …` context line; `--as-open` reads the draft as if accepted — never
   change the `Status` line to get a check). Any `MISSING-TASK`, `MISSING-FIELD`, `BAD-AFTER`,
   `CONFLICT`, `CYCLE` or `STRAY-STATUS` line is a defect in the spec you just wrote — correct
   `tasks.md`, or delete the `Status:` line outside `spec.md`, and run it again until it exits 0. Do not hand the spec over with findings open. Then run
   `sh "<plugin root>/scripts/decision-check.sh" . --run`: a `FIRED` or `ERROR` line on a record
   you just wrote is a defect too — the condition fires, or cannot run, on a tree where the
   code does not exist yet (a line count on a file not yet written). Rewrite that clause.

## After the interview

1. Check the three files are under `.shipkit/specs/<feature-slug>/` and that `spec.md` carries
   the stamp, `> Status: open` and `> Paths:` lines (so drift is measured on the right files).
   When the work is finished and every requirement has a citing test, the status becomes
   `shipped`; set it only when the user says the feature is done.
2. If a decision is **project-wide** (not tied to this feature), also record it standalone at
   `.shipkit/decisions/NNNN-<slug>.md`, not just inline in `design.md`.
3. Tell the user the spec is ready and that implementation can begin task by task — the default
   workflow (`rules/shipkit.md`) takes over from here.

## Handing a task to an agent

The always-on rule says it in one line; this is the whole of it. `brief.sh` and
`brief-verify.sh` are in `<plugin root>/scripts/` (the root is in the
`shipkit: plugin root is …` context line).

1. **The brief is the script's output, unchanged.** Before starting an agent on a spec task,
   note the commit you are on (`git rev-parse HEAD`), then run
   `sh "<plugin root>/scripts/brief.sh" . <feature-slug> <task-id>` and give the agent exactly
   what it prints. Context the agent also needs goes **below** the brief, never in place of
   any part of it — the requirement must reach the agent word for word.
2. **The agent's report is a claim, not proof.** When it reports back, run
   `sh "<plugin root>/scripts/brief-verify.sh" . <feature-slug> <task-id> <that commit>`, and
   run the task's `Done when` command **yourself**. An `OUTSIDE` line, or a `Done when` that
   does not show what it should, means the task is not done, whatever the report says.
3. **Tasks that do not depend on each other may run at the same time,** each in its own git
   worktree: a task whose `After` is `none`, or whose predecessors (see "Already done" in its
   brief) are all finished. Two tasks that share a file are never in that position — the
   sharing rule orders them.
4. **Match the team to the work.** Trivial change: no agent. One task: at most one
   implementing agent. A research question: the elders (`/shipkit:ask`). Do not start agents
   "in case" — each costs tokens before it has shown it was needed.

No agent starts another agent: every agent is started by the main session.

See @reference.md for the EARS quick-reference, the decision-record template, and the file
templates for `spec.md` / `design.md` / `tasks.md`.
