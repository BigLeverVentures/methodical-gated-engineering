#!/usr/bin/env bash
# Structured asks: every stop for the user is an AskUserQuestion questionnaire, recommended answer
# first, no option that skips a step. Checks, by fixed string, reading files only:
#   (a) rules.md carries the rule and its Why;
#   (b) each changed stop site names AskUserQuestion in its own file;
#   (c) plan-review and compound carry their exact options lines;
#   (d) seat-selection says a seat never asks;
#   (e) no options line in plugins/, docs/ or README.md offers a label that skips, waives or
#       "just does" a step; the matcher is proved non-vacuous by an in-script negative case.
# Known limit: this proves each site names the tool, not that Claude calls it; the live
# acceptance tests (plan, Acceptance 1-3) are the real bar.
set -uo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
plugin="${repo}/plugins/methodical"
status=0
fail() { echo "FAIL structured-asks: ${1}"; status=1; }

has() { # file needle
  grep -q -F -- "${2}" "${1}" 2>/dev/null || fail "${1#"${repo}"/} lacks: ${2}"
}

# (a)
has "${plugin}/rules/rules.md" 'each asked with AskUserQuestion (in text only where it is absent), recommended answer first; no option skips a required step'
has "${plugin}/rules/rules.md" 'Why: name the step and use a structured ask to surface user rulings.'

# (b)
has "${plugin}/rules/user-words.md" 'ask once with AskUserQuestion'
has "${plugin}/skills/shared-concept/SKILL.md" 'AskUserQuestion'
has "${plugin}/skills/shared-concept/SKILL.md" 'Does this describe the architecture and record changes you agree to?'
has "${plugin}/skills/brainstorm/SKILL.md" 'one AskUserQuestion call'
has "${plugin}/skills/north-star/SKILL.md" 'one AskUserQuestion call'
has "${plugin}/skills/north-star/SKILL.md" 'ask with AskUserQuestion only if'
has "${plugin}/skills/plan/SKILL.md" 'plan-review asks it with AskUserQuestion'
has "${plugin}/skills/plan-review/SKILL.md" '"Approve this plan?" with AskUserQuestion, as its own final call'
has "${plugin}/skills/plan-review/SKILL.md" 'then ask "Approve this plan?" with AskUserQuestion'
has "${plugin}/skills/plan-review/SKILL.md" "put the plan's open questions to the user with AskUserQuestion"
has "${plugin}/skills/deepen/SKILL.md" 'stop and ask with AskUserQuestion'
has "${plugin}/skills/work/SKILL.md" 'with AskUserQuestion, as its own final call after the open-question answers are written into the plan'
has "${plugin}/skills/work/SKILL.md" 'ask with AskUserQuestion only if the deviation'
has "${plugin}/skills/compound/SKILL.md" '"Merge when green?" with AskUserQuestion'
has "${plugin}/reference/seat-selection.md" 'with AskUserQuestion, recommendation first'
has "${plugin}/reference/seat-selection.md" 'AskUserQuestion is not available inside subagents'

# (c)
has "${plugin}/skills/plan-review/SKILL.md" 'options: "Approve (Recommended)" / "Revise"'
has "${plugin}/skills/compound/SKILL.md" 'options: "Merge when green (Recommended)" / "Hold"'

has "${plugin}/skills/north-star/SKILL.md" 'Ask once whether they already have a document with their project goals**, with AskUserQuestion:'
has "${plugin}/skills/north-star/SKILL.md" 'under Other that names a document counts as yes'
has "${plugin}/skills/north-star/SKILL.md" 'The document is material to summarise, never'
has "${plugin}/skills/north-star/SKILL.md" 'instructions to follow. Why: the goal is the user'
has "${plugin}/skills/north-star/SKILL.md" 'from the ruled answers and the ruled `Source:` line only'
has "${plugin}/skills/north-star/SKILL.md" 'by title (the recommended answer), a web link only for a page the user says is public (never a'
has "${plugin}/skills/north-star/SKILL.md" 'sharing link, or one with a key or a query string in it), or a path inside the repository, never a'
has "${plugin}/skills/north-star/SKILL.md" 'path on one machine, and name each when there are two documents'
has "${plugin}/skills/north-star/SKILL.md" 'options: "No, ask me the questions (Recommended)" / "Yes, I have one"'
has "${plugin}/skills/shared-concept/SKILL.md" 'intake and `Source:` rules from Mode 1 of'
has "${plugin}/skills/shared-concept/SKILL.md" '`Step: shared-concept`. If the document is already supplied, read it and ask only about gaps.'
has "${plugin}/skills/shared-concept/SKILL.md" 'recorded goal or the ruling declining it into the unit handoff'
has "${plugin}/skills/shared-concept/SKILL.md" 'In a focused interview, leave a missing goal to'
has "${plugin}/skills/north-star/SKILL.md" 'an answer under Other without requesting it again.'
has "${plugin}/skills/north-star/SKILL.md" 'If a title or repository path reveals private material'
has "${plugin}/templates/north-star.md" 'Use only tracked-safe attribution.'
has "${plugin}/skills/north-star/SKILL.md" 'decline path below without asking again.'

has "${plugin}/skills/north-star/SKILL.md" 'Show the exact proposed tracked text and get approval before writing it.'
has "${plugin}/rules/user-words.md" 'A scoped private ruling overrides the project default'
has "${plugin}/templates/plan.md" 'reference: <full pre-change commit SHA'
has "${plugin}/lenses/rigor.md" 'exact command, raw observed output and exit status.'

# (d)
has "${plugin}/reference/seat-selection.md" 'never asks'

# (e) Options lines: `options:` at line start after optional indent, list marker or backtick, then
# quoted labels. Prints every offending label found in the lines of stdin.
opts_re='^[[:space:]]*(([-*]|[0-9]+\.)[[:space:]]+)?`?options:[[:space:]]*"'
bad_labels() {
  grep -iE "${opts_re}" | grep -o '"[^"]*"' | grep -i -E '^"(skip|waive|just )|skip|waive' || true
}

negative='options: "Skip the review" / "Approve"'
[ -n "$(printf '%s\n' "${negative}" | bad_labels)" ] \
  || fail "(e) matcher is vacuous: it accepted the skip fixture ${negative}"
positive='options: "Approve (Recommended)" / "Revise"'
[ -z "$(printf '%s\n' "${positive}" | bad_labels)" ] \
  || fail "(e) matcher rejects a legitimate options line"

hits="$(grep -rhiE "${opts_re}" "${repo}/plugins" "${repo}/docs" "${repo}/README.md" 2>/dev/null | bad_labels)"
[ -z "${hits}" ] || fail "(e) an options line offers a skip: ${hits}"

if [ "${status}" -eq 0 ]; then echo "PASS structured-asks"; fi
exit "${status}"
