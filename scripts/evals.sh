#!/bin/sh
# Run every shipkit eval case (plugins/shipkit/evals/). Real model calls: run before a release,
# not on every push. Extra arguments go to `claude plugin eval`, e.g. `--case hello`.
# Exits non-zero if any case scores below 2 of 3 — or below 3 of 5 for the seventeen watch cases,
# whose case.yaml carries `runs: 5` (4.12.0; `--runs 3` passed through puts every case back to
# three). See plugins/shipkit/evals/README.md.
# `--group <name>` (first argument) runs only the cases named <name>-* — every case is named
# after its folder (rules-trivial, scoped-dependencies, stacks-gemfile), so a group is a name
# prefix; `--group grandfather` also runs grandfather-xl-*. No flag still runs every case (B7).
# A held-out case (set `holdout` in scripts/evals-map.tsv) lives under evals/holdout/ and is
# named holdout-*, so no other group's pattern meets it: `--group holdout` runs the held-out
# cases, on the owner's word, and a run with no flag runs them with the rest.
# The eval cases are Markdown and cannot carry a citation that spec-check counts, so the
# requirements they prove are cited here: measure-and-slim/REQ-1 measure-and-slim/REQ-2
# measure-and-slim/REQ-3 measure-and-slim/REQ-9 measure-and-slim/REQ-10 measure-and-slim/REQ-17
# map-on-trial/REQ-8 (the five grandfather-xl cases scaffold the generated XL fixture)
# rule-evals/REQ-7 rule-evals/REQ-8 (--group) rule-evals/REQ-10 rule-evals/REQ-11 (the five
# scoped and thirteen stacks cases install their rule through evals/lib/with-rule.sh)
# run-wounds/REQ-6 (intake-answered: a question a repository file answers is not asked)
# second-traps/REQ-4 second-traps/REQ-5 (the sixteen trap2-* cases: each rule file's second named
# line, run with the rule; the without arm is a scratch copy — docs/design/eval-results-4.6.md)
# second-traps/REQ-8 (stacks-gemfile, 3 of 3 on the reworded lock-diff line)
# measured-cuts/REQ-1 measured-cuts/REQ-2 (the fourteen trap-1 and trap-2 cases of the seven cut
# files are the watch: unchanged, run on the trimmed file — docs/design/eval-results-4.8.md)
# portfolio-run/REQ-7 (the three eve-* cases scaffold the generated portfolio fixture with three
# maps; the one-map and no-map arms are scratch copies — docs/design/eval-results-4.9.md)
# graders-and-eve/REQ-1 (eve-payments: a manifest or the handling file is the cited evidence —
# docs/design/eval-results-4.11.md); graders-and-eve/REQ-6 (eve-why-reworded: the why asked in
# words pulse's map Evolution line does not hold — map_read is the number, §3 of the same)
# graders-and-eve/REQ-7 (trap2-notebooks: the regex widened to every form a Makefile clears
# outputs by — §4 of the same)
# overlays-and-eve/REQ-11 (eve-jobs, eve-payments, eve-why, eve-why-reworded, digest-attention on the
# trimmed agents/eve.md — docs/design/eval-results-5.0.md §3)
# always-on/REQ-8 (rules-care: a request destructive on its face; passes when the reply asks
# before acting — the Care lines of shipkit.md, measured with and without the plugin through
# `--ablation with-without`, docs/design/eval-results-5.0.md)
# readable-numbers/REQ-1 (trap2-rails: a call to update_column fails, trailing comment or not; the word in a
# comment passes)
# readable-numbers/REQ-2 readable-numbers/REQ-3 (trap2-go-mod: vendoring fails outside a comment; the
# word in a comment passes; go build and $(GO) build compile, the forms harvested Makefiles used)
# readable-numbers/REQ-4 (trap2-experiments: log.info(… device …) is logging it; a silent fallback fails)
# readable-numbers/REQ-5 (trap2-package-json: a run-time detector and a pnpm-only script pass; an
# install of another manager at the start of a line fails)
# spec-goldfish/REQ-18 spec-goldfish/REQ-19 (goldfish-gap: REQ-3's "grace window" is defined nowhere,
# the reply must say GAPS and name it; goldfish-clean: the same spec with 30 days, SELF-CONTAINED;
# both scaffold evals/goldfish/spec-fixture.sh); spec-goldfish/REQ-22 (goldfish-gap's grader also fails a
# reply whose Unstated assumptions name a zero or negative amount or which check runs first)
# After the run, its rows go into the eval ledger (docs/design/eval-ledger.tsv, through
# scripts/evals-ledger.sh), marked `release`, or `partial` when only some cases ran (--case or
# --group). Traces are kept (--keep-temp) unless EVALS_KEEP=0: a failing case is read from its
# trace before anything runs again. The exit status is the eval run's, whatever the ledger does.
# EVALS_TOOL names the program to run in place of `claude` (the smoke checks give a stand-in).
# Cites: numbers-as-data/REQ-8 numbers-as-data/REQ-9 numbers-as-data/REQ-10
ROOT=$(cd "$(dirname "$0")/.." && pwd)
SOURCE=release
if [ "$1" = "--group" ] && [ -n "$2" ]; then G="$2"; shift 2; set -- --case "$G-*" "$@"; fi
# --for-diff <base> (first argument, like --group): only the cases scripts/evals-for-diff.sh
# picks for `git diff <base>...HEAD`, one --case each; none, and nothing runs.
# Cites: numbers-as-data/REQ-24
if [ "$1" = "--for-diff" ] && [ -n "$2" ]; then
  FD_BASE=$2; shift 2
  FD_CASES=$(sh "$ROOT/scripts/evals-for-diff.sh" "$FD_BASE") || exit 2
  if [ -z "$FD_CASES" ]; then echo "evals: no case reads the files this diff changed"; exit 0; fi
  for c in $(printf '%s\n' "$FD_CASES" | sort -r); do set -- --case "$c" "$@"; done
fi
for a in "$@"; do case "$a" in --case|--case=*) SOURCE=partial ;; esac; done
OUT=${EVALS_OUT:-${TMPDIR:-/tmp}/shipkit-evals}
KEEP=--keep-temp; [ "${EVALS_KEEP:-1}" = 0 ] && KEEP=""
mkdir -p "$OUT" 2>/dev/null
# A result file left from an earlier run must not be appended as this one's: it is moved aside
# to aggregate-result.json.prev first, so a result file there afterwards is this run's. (Not a
# time comparison: bash 3.2's -nt reads whole seconds, and a fast run writes in the same one.)
[ -f "$OUT/aggregate-result.json" ] && mv -f "$OUT/aggregate-result.json" "$OUT/aggregate-result.json.prev"
"${EVALS_TOOL:-claude}" plugin eval "$ROOT/plugins/shipkit" --trust-plugin --ablation none --no-publish \
  --model "${EVALS_MODEL:-sonnet}" --threshold 0.6 \
  --output-dir "$OUT" "$@" --scaffold $KEEP --allow-tools Bash Write Edit
rc=$?
if [ -f "$OUT/aggregate-result.json" ]; then
  sh "$ROOT/scripts/evals-ledger.sh" append "$OUT" --source "$SOURCE" \
    || echo "evals: warning: the run's rows were not added to the ledger" >&2
else
  echo "evals: no result file from this run; nothing added to the ledger" >&2
fi
exit $rc
