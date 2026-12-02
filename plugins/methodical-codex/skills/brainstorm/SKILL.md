---
name: brainstorm
description: "Explore what to build and why, and record it in docs/brainstorms/, before any plan exists. Use when the user starts a new unit of work (a feature, a fix with unclear scope, a redesign) and docs/plans/ has no plan for it. First unit step of the methodical loop. Not for questions or reviews that change no files."
---

# Brainstorm

For substantial project founding without a North Star, start `shared-concept` first unless
that interview already concluded for this request. An existing project with a missing goal
still uses ordinary North Star intake.

Say `Step: brainstorm` before anything else when entering the unit.

## What it produces

`docs/brainstorms/<YYYY-MM-DD>-<slug>.md`: the problem in the user's words, who it serves, two or
three approaches with their trade-offs, the one recommended and why, what is out of scope, and the
open questions. Commit it, after you read `${PLUGIN_ROOT}/rules/user-words.md` and follow it.

If the request is already specific (the what and the why are both clear), the brainstorm is a short
paragraph in that file, not a workshop. Why: the step exists to catch a wrong framing early, and a
clear request has less framing to get wrong.

## How

1. **Look for prior art first.** Search `docs/solutions/`, `docs/plans/` and `docs/brainstorms/`
   for the same problem or its neighbours, and name what you found (or "none found", with the
   search you ran). Why: re-solving a problem the project already solved is the most avoidable
   waste there is.
2. **Read `docs/north-star.md` if it exists**, and say in one line how this unit could move toward
   it. Why: a brainstorm that ignores the project's goal produces options the user will reject.
   Read the chosen concept, glossary and module records before framing the unit.
3. **Check whether the agreed design needs attention.** Apply matching prior rulings first.
   A ruled design change goes into the unit plan with its ruling and still needs plan approval.
   If the unit would change confirmed scope, module structure, an interface or a shared term's
   meaning and that change has no ruling, state the change and its consequence. Ask for a direct ruling with the native structured-question tool when the change is bounded. When
   decisions depend on one another, use a focused `shared-concept` interview to settle them and
   save the continuation point after the drift decision.
   If the user defers, record the unresolved change and keep it out of affected planning and
   implementation. Continue independent in-scope work. Flag additions to the shared glossary
   when they change no agreed meaning. Keep incidental implementation terms local.

   If there is no known drift but module responsibilities or interfaces are unresolved, or
   several interdependent design decisions lack a shared starting point, offer a focused
   `shared-concept` session once and name the question it would settle. If the user takes the
   offer, carry the unit and return step into the interview and pick up the unit after it. Reuse
   the recorded rulings after the handoff. If they decline, continue within agreed scope. Take
   routine work and technical difficulty within an agreed design through the ordinary loop. Why: complexity prompts an offer; changes to an
   agreed design require a ruling.
4. **Ask, don't assume.** Questions to the user are rulings: batch them into one the native structured-question tool call (at most 4 questions; if more, the 4 that
   shape the approach first, the rest in a second call), put
   the recommended option first with its reason, and keep working on whatever does not depend on
   the answers. Why: one batched question costs the user one interruption; a drip of questions
   costs many.
5. Use research seats only when a question needs facts the repo does not hold (a library's
   behaviour, how others solved it). Launch them on the worker model and say so.

## When it hands on

When the user has ruled on the open questions that shape the approach, say `Step: north-star` and
continue with the north-star skill in the same turn.
