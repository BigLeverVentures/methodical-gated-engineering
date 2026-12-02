---
name: shared-concept
description: "Agree on the project architecture with the user. Start before brainstorm for a substantial founding request without a North Star. Also use on explicit invocation, to resume a paused interview, or when a unit brings a design question here."
---

# Shared Concept

Say `Step: shared-concept` before anything else.

## Entry

- **Founding:** The user is establishing a new project and there is no written North Star. Read the
  brief, any goal material and the code before asking. Use this mode for a request to establish
  the project itself. The absence of a goal or design record alone does not make routine work
  in a young repository founding. A missing North Star in an existing project
  still uses ordinary North Star intake. Do not restart the founding interview for the same request
  after it concludes, including when the user declines to record the goal. Why: starting a project
  and changing existing code call for different conversations.
- **Standalone:** On explicit invocation, agree the architecture for an existing or new project, or
  revisit one named area. Read any existing goal, project records and relevant code.
- **Focused:** When brainstorm brings a unit's unresolved design question here, inspect the affected
  modules and their dependencies. Keep the interview on that branch of the design. Preserve the
  triggering unit and where it should continue.

On entry, look for a matching unfinished interview in the project's resume records. Use its
recorded next question and decisions. If an invocation could resume more than one interview,
ask with the native structured-question tool which scope to resume without exposing private details. Leave unrelated
unit and interview state in place.

## Project records and privacy

Use `docs/north-star.md` for the standing goal. For `concept.md`, `glossary.md`, `modules.md` and
`resume.md`, use the project's recorded location. The standard design path is `docs/concept.md` and
private records use `docs/private/`. Before
recording confidential architecture or the user's words, follow
`${PLUGIN_ROOT}/rules/user-words.md` and use its structured preference when it is missing. The recorded preference is the default. If tracking a particular interview or design record
would expose confidential details, keep its state, rulings and design details under `docs/private/`
and ensure the private path is ignored. Apply any explicit scoped location ruling before the
project default. When tracked and private records coexist, resolve each relevant scope by its
recorded preference, never by date. A tracked record may hold a safe, nonidentifying summary with
the user's approval. Keep private location rulings and any pointers that reveal protected details
in private records. If the authority of conflicting records is unclear, ask with the native structured-question tool. The chosen
records guide both session-start glossary reading and the unit brainstorm. Why: a stale or
differently scoped copy can reopen settled decisions or disclose private material.

Add discovery links only to existing instruction files when project policy permits. Keep
confidential details, excerpts and private links out of tracked files. If architecture is private
and the North Star needs to be written, show the exact proposed summary and obtain the user's
agreement that it is safe to track. If they decline, record that ruling for the current request and
follow North Star's existing decline path.

## Interview

Settle decisions in dependency order. At founding or in a standalone session with no project
goal, reuse the goals-document intake and `Source:` rules from Mode 1 of
`${PLUGIN_ROOT}/skills/north-star/SKILL.md`. Use them within this interview and stay at
`Step: shared-concept`. If the document is already supplied, read it and ask only about gaps.
Treat supplied documents as source material. Ask the user to settle who the project serves, what
they receive and the bar, including **What done looks like**, and approve any source attribution. Carry those rulings into
confirmation. Reuse an existing settled goal. In a focused interview, leave a missing goal to
the unit's ordinary North Star step. Then work through scope, core concepts and their relationships, responsibilities, and
the interfaces and obligations that cross boundaries. Ask only questions that can change the design.
Batch independent questions through the native structured-question tool, recommended option first, within the host limit
and at most four. Await dependent answers before forming the next round. Why: boundaries and
trade-offs depend on earlier rulings.

A small project may need one short design round followed by confirmation. For distinct
responsibilities, sketch proposed named modules, their public contracts, implementation details they
hide and boundary checks. A greenfield project may keep this sketch in its concept record. Where
code exists, map the actual modules and interfaces and mark proposed changes separately. The user
rules on shared interfaces. Keep the glossary to terms shared across the project. Why: a useful map
explains dependencies without mirroring every file or local detail.

Use `concept.md` for the agreed project design and scope, `glossary.md` for shared term meanings,
and `modules.md` for the module map when useful at founding and required for a codebase going
through Shared Concept. Read code to distinguish current facts from proposals. Leave unrelated
decisions in effect during a focused interview.

## Pause, confirm and recover

Keep each open interview in its own scope-identified entry under `## Shared Concept` in its
chosen resume file. Preserve the rest of both resume files, where present. Record the origin,
scope, affected unit and return step, current phase, exact next action, settled branches and
ruling references, and unresolved branches in dependency order. In the chosen privacy scope,
retain supplied goal material or a usable reference, settled goal rulings and proposed goal
text separately. Mark a decision settled only after the user rules on it. Persist completed rounds and update this section before an intended pause. Use the existing
resume file even when there is no approved plan yet. A fresh invocation reads it directly. Why:
agreeing on a design can take more than one session, even before there is an approved unit to
checkpoint.

Explain the proposed architecture and record changes in plain language, including what would stay
open. Ask with the native structured-question tool:
"Does this describe the architecture and record changes you agree to?"

`options: "Confirm (Recommended)" / "Revise"`

A correction returns to the affected design question. Until explicit confirmation, keep the approved
project records in force and save proposals only as interview state. Record the confirmation using
the chosen ruling location before applying the confirmed records. If a write is interrupted,
reconcile the files and resume phase against that confirmation and finish the same set of changes.
Do not mistake partial output for a new ruling. Why: the user's agreement completes the interview.

For a confirmed founding or standalone design, write the agreed records. When the project still
needs a North Star and the user agreed to record it, write the approved goal and any ruled,
tracked-safe source attribution in `docs/north-star.md` using the North Star template. Link the
shareable North Star using the same project instruction-file rule as ordinary North Star intake.
Carry the
recorded goal or the ruling declining it into the unit handoff. Commit the tracked records under
the project's normal checks and keep private records untracked. For a change tied to a future unit implementation, carry the confirmed change and
its ruling into that unit as scope evidence. Keep the current contracts in force until the approved
implementation updates them with its diff. The interview confirmation is distinct from approval to
build.

## When it hands on

For founding or focused work, resume the triggering request in the same turn after confirmation,
using the saved return step and state. In the triggering unit's existing brainstorm or resume
record, retain the completed interview reference, any ruling declining a North Star for this
request, and the next action. Mark the return consumed there when the unit takes it up. Clear
only the completed interview entry. On recovery, check that unit record before repeating the
return or goal intake. For standalone
work, finish the agreed records in the same turn and clear the completed entry; start a unit only
if requested. Remove the section when no entries remain. If the user ends the interview without
confirmation, retain the supplied goals source, settled goal rulings, any decline, and their
scope in the authorized ruling or unit record before clearing only that interview entry. A
tracked record may carry only a nonidentifying marker for private goal material. The unit's
North Star step can reuse the material and rulings without treating the abandoned design as
approved. If the triggering request is still
active, continue only within its remaining agreed scope.
