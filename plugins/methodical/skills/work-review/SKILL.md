---
name: work-review
description: "Review a finished build on its branch against its plan, with reviewer seats matched to the code's language, before it merges. Use when the work step's tests pass and the plan's approach is done, or when the user asks for a review of a branch's changes. Work-review step of the methodical loop. Not for reviewing a plan."
---

# Work review

Say `Step: work-review` before anything else, and name the plan and the branch under review.

Never skip it on your own. Why: the author is the one reader who cannot see their own gaps, however careful
the work, and this is the last look before the user's trunk. If the user skips it, commit and push the
branch, then go to compound.

## How

1. **Read `${CLAUDE_PLUGIN_ROOT}/reference/seat-selection.md`.** Why: it is not in context until
   read, and the seats, models, brief and round rules all come from it.
2. **Fix the range.** The base is the plan's `base:` if it resolves to a commit, otherwise
   `git merge-base main HEAD`. The diff range is `<base>..HEAD`. On a re-review, the base is the
   commit the last review saw, so the seats read only what changed since.
3. **Run all of the project's tests** first, whatever the repository's `narrow-check:` lines say. A red test is fixed
   before any seat launches. Why: a seat's time is wasted on a build that does not pass, and a narrowed run is never
   the one a review trusts.
4. **Run the round per seat-selection.md**, with the diff as the artifact and, in the brief, the
   plan's acceptance tests and rulings, or the user's request verbatim and "plan waived" when there
   is no plan. A trivial diff (seat-selection.md, Trivial diffs) gets one seat; after each fix run all of the project's tests, then commit; a fix commit in the review never narrows. Then print the seat
   lines. At `full`, the plan's `escalation:` line puts the code-grounded, rigor and correctness
   seats on the backstop's row (Escalation, in the same file).
5. **At `lean` or `full`, run the backstop review** once the round clears, its fixes are committed
   and the tests are green: the rigor lens on the backstop's row over `<plan base>..HEAD`, its seat
   line naming the candidate commit it saw. A material finding is fixed and committed, then the
   touched lenses and the backstop re-run on the new candidate, until none remains. The one
   push (below) follows the last pass. Why: the extra look is worth its price only on the commit that will merge.

## Brief delivery and completion evidence

Compare the candidate's actual effect with the inventory and rulings. When Shared Concept records
exist, compare them with the candidate using the chosen copies described in the shared-concept
skill. Flag an unexpected change to agreed scope, module structure, an interface or the meaning
of a shared term, and flag an approved change whose concept, glossary or module record is stale.
Compare private records locally and report only a safe reference in tracked findings. Resolve
unexpected variation through Work's existing deviation rule and the normal review of material
fixes before the affected commit or push. Why: a record update alone cannot authorize a different
implementation.

Apply the consequential-change definition in the plan template, including bug fixes that
restore an existing contract. If scope has no plan, record the classification in the unit
record. Ask the existing rigor seat to select one important claim and
inspect or reproduce a comparison or control that distinguishes the intended result from a
specific failure. The reviewer stays read-only. The coordinator runs any control that requires
writes on a disposable copy. Deliver the exact command, raw output and exit status to the
rigor seat for its verdict. Keep sensitive artifacts within the authorized review scope.
The coordinator can record the outcome but an author summary alone supplies no verdict.
If evidence arrives after the review round, return it to the rigor seat before clearing.
Use the same preserved or independently verified checker for
comparison runs and keep its verdict path outside candidate control. Reuse trustworthy evidence
on the exact candidate if it already covers the claim and the selected comparison or control.
When expectations changed, verify their source and report differences the user approved.
A test changed by the author is a checker only after an independent check against the agreed behavior.

Use the frozen full SHA in the plan's `reference:` or the equivalent scoped work record
throughout re-review. A later `base:` cannot replace it. When neither can supply a defensible
reference, the rigor reviewer must report the missing comparison. Use independently grounded
expectations and a wrong-result control where a version comparison does not apply.

- For a bug fix, apply the same fixed expectation to the pre-fix reference and current candidate.
  Confirm that the reference fails for the stated bug and the candidate passes.
- For a refactor, run the same fixed inputs on the pre-change reference and current candidate. Compare outputs,
  failures and any side effects the claim depends on.
- For new behavior without a meaningful reference implementation, use a predetermined expected
  result and show that the checker rejects a known-bad result or control candidate.

In the existing findings or review summary, record the claim, expected-result and checker sources,
reference and candidate identities, what ran, what it showed, and any material gap. Bind each
result to the full commit SHA and confirm the tree used. For an uncommitted control, also record
the frozen patch digest. If the
checker or verdict path cannot be verified independently, mark the claim partial or unverified
and use the existing handling for owed evidence. Label each execution with the candidate it ran
on. Mark evidence as carried from its original SHA only after verifying that the
behavior-relevant code, checker, inputs, expectations and environment match. Otherwise rerun the
affected candidate check before claiming support. When required, the existing backstop checks
the underlying evidence and limits on the exact candidate. Evidence missing for a required
claim remains open and cannot support a pass. Keep the affected completion decision open until the evidence is settled or the user rules on
proceeding with the gap.

## When it hands on

When the round has cleared (at `lean` or `full`, after the backstop review in step 5) and every test passes, commit, then `git push -u origin <branch>`:
every unit, the branch only, never `main`. Why: a reviewed branch that lives on one machine is
lost with it, and the merge ask then names something the user can see. A material finding is fixed and re-reviewed in the same turn. Then say `Step: compound` and continue with the
compound skill on this branch in the same turn; do not merge yet. Never merge to `main` or delete the branch without
the user's go — compound asks for it, or a standing merge grant (compound skill) gives it. Why: the write-up then merges with the unit it describes,
and the user is asked once.
