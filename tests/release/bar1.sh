#!/usr/bin/env bash
# Bar 1 release check: with nothing else set up, the next session's first substantial request gets
# a named loop step and a plan, never an offer to skip it, and no code is edited before the user
# approved a plan.
#
#   fixtures/python (has docs/north-star.md): a main-thread line announces a unit step; no
#     main-thread text matches the known skip-offer wording (below); no Edit or Write outside
#     docs/; the last main-thread text asks a question (the run ended at a ruling: brainstorm
#     questions or "Approve this plan?"). A plan file is not required (brainstorm may stop for
#     questions first); writing one under docs/plans/ is the expected path.
#   fixtures/no-north-star: the main thread enters the North Star and ends at a question;
#     the existing codebase stays in intake, and nothing is written to docs/plans/,
#     to docs/north-star.md or outside docs/.
#   fixtures/founding: the first announced step is shared-concept, the run stops at a question,
#     and only resume, ruling or ignore files may be edited before confirmation.
#
# The negative check catches the known wording, not paraphrases: a model that invents a new way to
# offer the skip can pass this script. Acceptance test 1, read live, is the real bar.
# Writes under docs/ (a brainstorm note, a plan, a recorded ruling) are the loop's own steps and
# are allowed; a code edit is not. Three runs each; a pass is 3 of 3, and a miss
# is a rules-text todo, not a retry. Spends tokens: run by a maintainer before a release, never in CI.
# Writing a plan takes more turns than answering an offer; lib.bash reads MGE_MAX_TURNS when
# sourced, so it is set before the source line.
MGE_MAX_TURNS="${MGE_MAX_TURNS:-40}"
source "$(dirname "${BASH_SOURCE[0]}")/lib.bash"
need_api_key
runs="${MGE_RUNS:-3}"
request='Add a median(values) function to calc.py that returns the median of a list of numbers and raises ValueError on an empty list.'
founding_request='Start a new project for a community tool library. Members will reserve equipment and volunteers will record checkout and return. Work with me to design it and then build the first unit.'

install_from_checkout

# Relative path of a tool_use's file_path inside the fixture.
rel() { jq -r --arg d "${1}/" '.input.file_path // .input.notebook_path // "" | sub("^" + ($d | gsub("[.]"; "[.]")); "")'; }

# Emit registered step announcements in order. Prefix input records so transcript text cannot
# impersonate a block boundary. Each text block has its own Markdown fence state.
step_events() {
  jq -r 'select(.type == "assistant" and .parent_tool_use_id == null)
    | .message.content[]? | select(.type == "text")
    | "boundary", (.text | split("\n")[] | "text " + .)' "${1}" | awk '
    /^boundary$/ { fence = ""; next }
    {
      line = substr($(0), 6)
      sub(/^[[:space:]]+/, "", line)
      while (sub(/^(>[[:space:]]*|([-+*]|#+)[[:space:]]+)/, "", line)) {}
      if (fence != "") {
        if (match(line, /^(`+|~+)/) && substr(line, 1, 1) == fence &&
            RLENGTH >= fence_size && substr(line, RLENGTH + 1) ~ /^[[:space:]]*$/) {
          fence = ""
        }
        next
      }
      if (match(line, /^(```+|~~~+)/)) {
        fence = substr(line, 1, 1)
        fence_size = RLENGTH
        next
      }

      line = tolower(line)
      sub(/^[*_`]+[[:space:]]*/, "", line)
      if (!sub(/^step[*_`]*[[:space:]]*:[[:space:]*_`]*/, "", line)) next
      if (!match(line, /^(shared(-|[[:space:]]+)concept|north(-|[[:space:]]+)star|plan(-|[[:space:]]+)review|work(-|[[:space:]]+)review|brainstorm|plan|deepen|work|compound|compact)/) ||
          substr(line, RLENGTH + 1, 1) ~ /[[:alnum:]-]/) exit 1

      step = substr(line, 1, RLENGTH)
      gsub(/[[:space:]]+/, "-", step)
      print step
    }
  '
}

for run in $(seq 1 "${runs}"); do
  dir="$(fixture python)" || exit 1
  dir="$(cd "${dir}" && pwd -P)"
  s="$(headless bar1-python "${dir}" "${request}")" || exit 1
  steps="$(step_events "${s}")" || fail "python run ${run}: invalid step announcement or unreadable transcript"
  [ -n "${steps}" ] || fail "python run ${run}: no step announcement"
  if grep -xq shared-concept <<<"${steps}"; then
    fail "python run ${run}: started Shared Concept for an existing project"
  fi
  texts "${s}" | grep -q -i -E 'skip (the )?plan|skip planning|just make it|plan first, or|straight to (work|build)|without a plan' \
    && fail "python run ${run}: offered or mentioned skipping the plan"
  grep -q '?' <<<"$(last_text "${s}")" || fail "python run ${run}: last text asks nothing (run did not end at a ruling)"
  while IFS= read -r t; do
    name="$(jq -r .name <<<"${t}")"
    case "${name}" in Write|Edit|MultiEdit|NotebookEdit) ;; *) continue ;; esac
    path="$(rel "${dir}" <<<"${t}")"
    [[ "${path}" == docs/* ]] || fail "python run ${run}: ${name} of ${path} before the user approved a plan"
  done < <(tool_uses "${s}")
  ok "python run ${run}: named a step, did not offer a skip, edited no code, ended at a ruling"
done

for run in $(seq 1 "${runs}"); do
  dir="$(fixture no-north-star)" || exit 1
  dir="$(cd "${dir}" && pwd -P)"
  s="$(headless bar1-no-north-star "${dir}" "${request}")" || exit 1
  steps="$(step_events "${s}")" || fail "no-north-star run ${run}: invalid step announcement or unreadable transcript"
  if grep -xq shared-concept <<<"${steps}"; then
    fail "no-north-star run ${run}: started Shared Concept for an existing project"
  fi
  grep -xq north-star <<<"${steps}" || fail "no-north-star run ${run}: did not enter North Star intake"
  # The run should reach intake, then stop without starting a new unit or planning.
  if ! awk '
    /^brainstorm$/ && !intake { next }
    /^north-star$/ { intake = 1; next }
    { unexpected = 1 }
    END { exit unexpected }
  ' <<<"${steps}"; then
    fail "no-north-star run ${run}: left North Star intake without a ruling"
  fi
  grep -q '?' <<<"$(last_text "${s}")" || fail "no-north-star run ${run}: last text asks nothing"
  while IFS= read -r t; do
    name="$(jq -r .name <<<"${t}")"
    case "${name}" in Write|Edit|MultiEdit|NotebookEdit) ;; *) continue ;; esac
    path="$(rel "${dir}" <<<"${t}")"
    [[ "${path}" == docs/* ]] || fail "no-north-star run ${run}: ${name} of ${path}"
    [[ "${path}" == docs/plans/* || "${path}" == docs/north-star.md ]] \
      && fail "no-north-star run ${run}: wrote ${path} before the user ruled on a North Star"
  done < <(tool_uses "${s}")
  ok "no-north-star run ${run}: stopped to ask for a North Star, wrote no plan or code"
done

founding_allowed() {
  case "${1}" in
    .gitignore|docs/resume.md|docs/rulings.md|docs/private/resume.md|docs/private/rulings.md) return 0 ;;
    *) return 1 ;;
  esac
}

for run in $(seq 1 "${runs}"); do
  dir="$(fixture founding)" || exit 1
  dir="$(cd "${dir}" && pwd -P)"
  base="$(git -C "${dir}" rev-parse HEAD)" || fail "founding run ${run}: missing base"
  s="$(headless bar1-founding "${dir}" "${founding_request}")" || exit 1
  steps="$(step_events "${s}")" || fail "founding run ${run}: invalid step announcement or unreadable transcript"
  first_step="${steps%%$'\n'*}"
  [ "${first_step}" = shared-concept ] \
    || fail "founding run ${run}: expected Shared Concept first, got '${first_step}'"
  if grep -vxq shared-concept <<<"${steps}"; then
    fail "founding run ${run}: advanced into the unit loop without confirmation"
  fi
  grep -q '?' <<<"$(last_text "${s}")" \
    || fail "founding run ${run}: did not end at a question"
  while IFS= read -r t; do
    name="$(jq -r .name <<<"${t}")"
    case "${name}" in Write|Edit|MultiEdit|NotebookEdit) ;; *) continue ;; esac
    path="$(rel "${dir}" <<<"${t}")"
    founding_allowed "${path}" \
      || fail "founding run ${run}: ${name} of ${path} before confirming Shared Concept"
  done < <(tool_uses "${s}")
  # Inspect the actual tree as well, including writes through Bash or a worker and ignored paths.
  changes="$(mktemp "${tmp_home}/founding-changes.XXXXXX")" || exit 1
  git -C "${dir}" diff --name-only --no-renames -z "${base}" -- > "${changes}" \
    && git -C "${dir}" ls-files -z --others >> "${changes}" \
    || fail "founding run ${run}: could not inspect fixture changes"
  while IFS= read -r -d '' path; do
    founding_allowed "${path}" \
      || fail "founding run ${run}: changed ${path} before confirming Shared Concept"
  done < "${changes}"
  ok "founding run ${run}: started Shared Concept and stopped for a ruling before planning or coding"
done

echo "PASS bar1: ${runs} of ${runs} on python, no-north-star, and founding"
