# 0009 — The release run stays whole; $35 is the line

> Status: **decided on 2026-11-27, on the owner's yes** (Sprint 35, `sixth-run` T-REL).
> Supersedes three records, each marked and kept: "The release run accepts a fifty-ninth case"
> (`.shipkit/specs/graders-and-eve/design.md`), "The release run grows to 58 cases, every case
> every release" (`.shipkit/specs/portfolio-run/design.md`) and "`--group` exists; the release run
> still runs everything" (`.shipkit/specs/rule-evals/design.md`).

## Context

Three records written when the release run had 58 to 65 cases each said they would change course
if a release run passed $25; the first also at more than 80 cases. The 5.4.0 release run, 78 cases
and 268 runs, cost $26.12 by the ledger (`sh scripts/evals-ledger.sh --runs --last 1` →
`2026-11-26 3bd6a25 78 260/268 26.12`), so all three fired, and step 8 of the first release gate
failed on them, as it would at every gate.

The verifier plan budgeted this run at $27 to $31 (`docs/plans/verifier-sprint-plan.md` §4), for
the cases it added: eleven from real misses, two of them held out, which only a whole run reads,
once. On the owner's plan the run's dollars are usage, not a charge; the limit it meets is the
plan's 5-hour window, which stopped this run once (`docs/design/eval-history.md`, "Release run
5.4.0, part one").

## Alternatives

1. **Keep the whole release run every release**, and move the line to a cost and a size this
   plan did not budget for.
2. The three records' second course: at a release, run only the groups the diff changed
   (`scripts/evals.sh --for-diff`, `--group`), the whole run on request.
3. Leave the three records as they are, fired and not acted on.

## Case for (1)

The flake rule reads release runs only (`evals-ledger.sh --below-full`), and a run of some groups
is not one. `trap2-testing` was found below full in two release runs running only because every
case ran at both; under (2) neither run would have held it, since its files did not change. The
held-out pair runs once, at a release, and (2) would leave it out whenever its files stay the
same. The plan expected this cost.

## Case against (1)

The cost grows with each case: $21.25 at 5.2.0, $26.12 now, and the run now nearly fills a usage
window, so it may need two, as this one did. (2) would have run a fraction of the cases at this
release, since most groups' files did not change. (3) costs nothing to write and leaves three
fired clauses that bind nothing, which is what `decision-check` exists to catch.

## Decision

We chose (1). Every release runs every case, `bash scripts/evals.sh -j 4`.

**Falsifiability.** We would move to (2) if a release run costs more than $35 in the ledger, or
holds more than 100 cases.
**Fired-if.** `o=$(sh scripts/evals-ledger.sh --runs --last 1) || exit 2; printf '%s\n' "$o" | awk '($5 != "-" && $5 + 0 > 35) || $3 + 0 > 100 { f = 1 } END { exit !f }'` <!-- covers: the last release run above $35 or above 100 cases -->
