# DOC-GOV-003 — AI Agent Collaboration Guide

**Version:** 1.0.0
**Status:** Approved
**Owner:** Founding team
**Depends on:** `DOC-GOV-001`, `DOC-GOV-002`
**Referenced by:** All implementation-phase documents (`DOC-ARCH-*`, `DOC-API-*`, `DOC-PLAT-*`)

---

## 1. Purpose

`DOC-GOV-001` defines how documents behave. This document defines how **agents** behave when multiple AI coding tools — Claude Code, Codex, Devin, Cursor, Windsurf, Gemini CLI, or any future agent — operate against this repository, potentially at the same time, potentially on overlapping code.

The core risk this document exists to prevent: **two agents independently "solving" the same ambiguity in two different ways**, producing code that individually looks correct and passes review, but that silently contradicts a sibling implementation. This is the parallel-agent equivalent of the documentation-drift problem `DOC-GOV-001` solves for prose — same root cause (ambiguity + independent judgment), different surface (code instead of markdown).

This document assumes readers have already internalized `DOC-GOV-001` §13 ("How AI agents should modify existing documentation"). That section is about editing docs; this document is about writing code and claiming work against them.

---

## 2. Foundational principle: documents are the only shared source of truth between agents

Agents do not have visibility into each other's context, chat history, or reasoning. The **only** channel through which Agent A can communicate intent, decisions, or constraints to Agent B is:

1. The documentation repository itself (`/docs`), and
2. A shared **work claim** mechanism (§4).

No agent may assume another agent "already knows" something because it was discussed in a different session. If it matters to shared work, **it must be written down** — in the owning document, in an ADR, or in a work claim. This is the single most important rule in this document; everything else is an elaboration of it.

---

## 3. Roles and jurisdiction, not agent identity

This guide deliberately does **not** assign fixed roles by tool ("Claude Code always does X, Devin always does Y"). Tool choice is a human/orchestration decision made per-task, outside this document's scope. Instead, every task is scoped to a **domain** (per `DOC-GOV-001` §2), and:

- An agent working within a domain may only implement against documents owned by that domain (plus explicitly declared dependencies).
- An agent must never modify a Service, schema, or contract owned by a domain it wasn't assigned, even if it seems like a trivial fix — it flags the issue instead (§6).

This keeps the system tool-agnostic: swapping Cursor for Windsurf on a given task changes nothing about how collaboration is governed.

---

## 4. The Work Claim mechanism

Before an agent begins implementation on a non-trivial unit of work (a feature, a Service, a schema change — not a one-line fix), it registers a **Work Claim**.

### 4.1 Work Claim format

Work Claims live in `/docs/99-decisions/work-claims/` as small, disposable files (not part of the permanent `DOC-DEC` ADR series — these are ephemeral coordination artifacts, deleted once the work merges):

```markdown
# WORK-CLAIM: [short description]

**Agent:** [tool name/instance]
**Started:** [timestamp]
**Scope:** [DOC-IDs this work implements against]
**Files/Services touched:** [best-known list, may be incomplete at claim time]
**Status:** Active | Completed | Abandoned
```

### 4.2 Rules

1. **Check before claiming.** Before creating a Work Claim, an agent scans existing Active claims for scope overlap. If found, it does not proceed silently — it surfaces the conflict for human resolution (§6) rather than guessing whether the overlap is safe.
2. **Claims are scoped to documents, not files.** Two agents touching different files that both implement the same `DOC-ID` still overlap, and must be flagged — file-level non-overlap is not sufficient evidence of safety, since two files can jointly implement one contract inconsistently.
3. **Stale claims expire.** A claim with no activity for a defined window (set by the orchestration tooling, not this document) should be treated as abandoned and safe to override — but the overriding agent notes this in its own claim rather than deleting the stale one silently.
4. **Claims are cheap; skipping them is not.** The cost of registering a claim is one small file. The cost of two agents independently implementing the same `DOC-API-002` contract with diverging assumptions is a merge conflict at best and a silent production bug at worst. When in doubt, claim.

---

## 5. Implementation authority hierarchy

When an agent needs to make a decision during implementation, it consults sources in this strict order and **stops at the first one that resolves the question**:

```mermaid
flowchart TD
    A[Question arises during implementation] --> B{Is it answered in the owning\nApproved document?}
    B -->|Yes| Z[Follow the document. Done.]
    B -->|No| C{Is it answered in DOC-GOV-002\nGlossary or a related Approved doc?}
    C -->|Yes| Z
    C -->|No| D{Is there a relevant ADR\nin 99-decisions?}
    D -->|Yes| Z
    D -->|No| E[STOP. This is a genuine gap.\nDo not infer an answer.]
    E --> F[Flag per Section 6.\nDo not proceed on this piece.]
```

**The critical failure mode this prevents:** an agent reaching step E and, instead of stopping, applying "reasonable engineering judgment" to fill the gap. Reasonable judgment is exactly what produces two different reasonable-but-incompatible answers from two different agents. Judgment calls at the "gap" level are reserved for humans, or for a single agent explicitly instructed by a human to make a proposal (which then goes through normal document review, not silent implementation).

---

## 6. Escalation protocol (what "flag it" actually means)

When an agent hits a genuine gap (§5, step E) or a Work Claim conflict (§4.2):

1. **Stop implementation on the specific affected piece** — not the entire task. If the gap only affects one function/endpoint, the rest of the work may continue.
2. **Write a gap note.** A short, structured note — either as a comment block in the relevant Work Claim, or as a new `Pending Approval` document/ADR proposal if the gap is substantial enough to warrant one (per `DOC-GOV-001` §13.3).
3. **Do not merge or mark complete work that depends on an unresolved gap.** Partial completion with a clearly flagged gap is the correct end state for that work session — not a best-guess implementation with a code comment that says "TODO: confirm this."
4. **Gap notes must be specific enough for a human to resolve without re-deriving the ambiguity.** "The spec doesn't say what happens when a Correction is made on an already-corrected Estimate" is useful. "This part was unclear" is not.

---

## 7. Conflict types and resolution

| Conflict type | Example | Resolution |
|---|---|---|
| **Scope overlap** — two agents claim overlapping work | Two agents both start implementing `DOC-API-002`'s meal-logging endpoint | First claim wins; second agent's claim is rejected at check-before-claim (§4.2); human decides whether to reassign |
| **Spec ambiguity** — the document doesn't resolve the question | Neither agent nor document specifies rounding behavior for macro totals | Escalate per §6; neither agent guesses |
| **Spec contradiction** — two Approved documents disagree | `DOC-UX-003` implies real-time correction sync; `DOC-ARCH-004` implies offline-first eventual sync | This is a documentation defect, not an implementation decision — escalate to a human immediately; likely needs an ADR (`DOC-GOV-001` §11) to resolve which document is wrong |
| **Stale dependency** — an agent implements against a document that gets a MAJOR version bump mid-implementation | `DOC-AI-001` changes model vendor while an agent is mid-implementation against the old version | The downstream sweep (`DOC-GOV-001` §5.1) should catch this if followed correctly; agent's Work Claim should be checked against current document versions before merge, not just at claim time |

---

## 8. What agents are never allowed to do, restated and extended

Carrying forward `DOC-GOV-001` §13's rules, with implementation-specific additions:

1. Never implement against a non-`Approved` document (`DOC-GOV-001` §6).
2. Never self-approve a document (`DOC-GOV-001` §12.2) — this includes never marking a Work Claim "Completed" in a way that implicitly signals spec approval; a Work Claim tracks implementation activity, it does not confer document authority.
3. Never resolve a genuine spec gap via inference during implementation (§5) — only via explicit escalation.
4. Never modify a Service or contract outside assigned domain jurisdiction (§3) without a Work Claim and, for cross-domain changes, explicit human sign-off.
5. Never duplicate logic that's already implemented by another Service to avoid coordination overhead — this is the code-level equivalent of the documentation-duplication rule in `DOC-GOV-001` §10, and the underlying reasoning is identical: duplication feels faster locally and creates drift globally.
6. Never suppress or paper over a merge/scope conflict to "just get it working" — a visible, blocked conflict is always preferable to a silently resolved one at this stage of the company.

---

## 9. Human-in-the-loop checkpoints

Regardless of how autonomous individual agents are permitted to be on a given task, these checkpoints always require a human:

- Approving any document transition to `Approved` (`DOC-GOV-001` §12.2).
- Resolving any Spec Contradiction (§7).
- Resolving any Scope Overlap that isn't cleanly won by claim precedence (§7).
- Approving any cross-domain change (§8.4).
- Deciding whether a stale Work Claim (§4.3) represents abandoned work safe to override, or work that should be checked on before override.

---

## 10. Multi-agent example walkthrough (illustrative, non-binding)

To make this concrete: suppose two agents are separately assigned tasks that both touch the Correction Flow.

1. **Agent 1** (implementing `DOC-UX-003`'s single-tap correction UI) creates a Work Claim scoped to `DOC-UX-003`, touching the mobile client's capture-review screen.
2. **Agent 2** (implementing `DOC-AI-003`'s Meal Memory update-on-correction logic) checks existing claims, sees Agent 1's claim, confirms scope does **not** overlap (different `DOC-ID`, different layer — UI vs. backend personalization), and proceeds with its own claim scoped to `DOC-AI-003`.
3. Midway through, Agent 2 discovers that `DOC-AI-003` doesn't specify whether a Correction on a Pattern-Matched Meal Log should immediately update Meal Memory or wait for a confidence threshold of repeated corrections. This is a Spec Ambiguity (§7).
4. Agent 2 stops on that specific piece, writes a gap note referencing `DOC-AI-003`, and continues other unaffected parts of its task.
5. A human resolves the gap, either by updating `DOC-AI-003` directly (PATCH/MINOR bump per severity) or by opening an ADR if the resolution involves a genuine trade-off worth recording permanently.
6. Agent 2 resumes once `DOC-AI-003` is back to `Approved` status at the new version.

Nothing in this sequence required Agent 1 and Agent 2 to communicate directly — coordination happened entirely through the documentation repo and the Work Claim mechanism, which is the point.

---

## 11. Change Log

| Version | Date | Change | Author |
|---|---|---|---|
| 1.0.0 | Initial draft | First complete AI agent collaboration protocol — Work Claim mechanism, implementation authority hierarchy, escalation protocol, conflict types, human-in-the-loop checkpoints. | Claude (acting as founding CTO) |
| 1.0.0 | Approved | Founder sign-off. Status moved from Pending Approval to Approved; no content changes. | Founder |
