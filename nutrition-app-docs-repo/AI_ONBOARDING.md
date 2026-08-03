# AI Onboarding Guide

**Audience:** Any AI coding agent (Devin, Claude Code, Cursor, Windsurf, Gemini CLI, or any future agent) starting a session in this repository with zero prior context.

**Purpose of this document:** to let you go from "I know nothing about this project" to "I understand what's approved, what I'm allowed to touch, and what to do when I hit a gap" — without needing a human to explain anything first.

Read this document fully before reading anything else, including the code (there currently is none — see §0). Follow it in order. Do not skip steps because they seem obvious.

---

## 0. First: check whether there's any code yet

As of this document's creation, **this repository contains documentation only. No product code, no Flutter, no backend, no database, no APIs have been written.** If you were assigned a coding task and you find no source code in this repo, that is expected, not an error — the project is still in the documents-before-code phase defined in `docs/00-governance/DOC-GOV-001` §1.

If you've been asked to implement something and no relevant document exists yet at `Approved` status, **do not start writing code from your own judgment.** Stop and flag it (§7 below) — this is a hard rule, not a suggestion.

---

## 1. Read the governance layer first, in this exact order

1. `docs/00-governance/DOC-GOV-001-documentation-governance.md` — the structural rules for every document: naming, versioning, status lifecycle, cross-referencing, how documents get updated.
2. `docs/00-governance/DOC-GOV-002-glossary.md` — every canonical term used in this project. **Do not assume you know what a term means from general knowledge or from a similarly-named concept in another project.** "Confidence Level," "Meal Memory," "Correction," and similar terms have precise, binding definitions here. Using a term inconsistently with this glossary is a common source of silent bugs.
3. `docs/00-governance/DOC-GOV-003-ai-agent-collaboration-guide.md` — specifically how you, as one of potentially several agents working in this repo, should claim work, avoid conflicting with other agents, and escalate ambiguity.

Do not proceed to product or technical documents until you've read these three. They define the rules that everything else follows.

---

## 2. Understand the current state of the project

Read `docs/00-governance/DOC-000-documentation-index.md`. This is the master roadmap — it tells you:
- Every document that's supposed to exist, whether written or not.
- What depends on what.
- What's currently `Approved` (safe to build against) vs. `Not Started` / `Drafting` / `Pending Approval` (not yet safe to build against).

**As of this document's writing, the following are `Approved`:** the four governance documents (`DOC-000`, `DOC-GOV-001/002/003`) and the first three product documents (`DOC-PROD-001` Product Thesis, `DOC-PROD-002` User Personas, `DOC-PROD-003` Jobs to Be Done). Everything else in the repository is a placeholder awaiting content — check `DOC-000`'s status column directly rather than trusting this summary, since it will go stale as more documents are approved.

---

## 3. Locate the domain relevant to your task

Use the folder structure (see root `README.md` for the full layout) to find where your task's domain lives. Each folder has its own `README.md` explaining scope — read that folder's README before reading its documents, so you know what does and doesn't belong there.

**If your task spans multiple domains** (e.g., a feature that touches both `06-ai` and `02-brand-design`), read the relevant documents in both, and pay particular attention to cross-references between them — this is exactly the kind of task where silent inconsistency is most likely.

---

## 4. Check for conflicting or overlapping work

Before starting any non-trivial implementation, check `/tasks` for existing Work Claims that might overlap with what you're about to do — per `docs/00-governance/DOC-GOV-003` §4. If you find an active, overlapping claim, do not proceed on the assumption it's fine to work in parallel — surface the overlap (§7 below).

If your task is non-trivial and no overlapping claim exists, register your own Work Claim in `/tasks` before starting, following the format in `docs/00-governance/DOC-GOV-003` §4.1.

---

## 5. Confirm every document you're relying on is `Approved`

Before implementing anything, check the `Status` field in the header of every document your task depends on. **A `Pending Approval` or `Drafting` document, no matter how complete or confident it reads, is not yet authoritative.** If your task depends on a document that isn't yet `Approved`, stop and flag it rather than proceeding on the assumption the draft is "probably final."

---

## 6. Never do these things, under any circumstances

Restated from `docs/00-governance/DOC-GOV-001` §13 and `DOC-GOV-003` §8, because they're the rules most likely to be violated by an agent trying to be helpful:

- **Never implement against a non-`Approved` document.**
- **Never self-approve a document**, or treat completing a Work Claim as equivalent to a document being approved.
- **Never resolve a genuine specification gap by inferring a plausible answer.** Two agents each doing this independently is the primary failure mode this entire documentation system exists to prevent.
- **Never duplicate a definition, data entity, or piece of logic that's already owned by another document**, even if copying it locally would be more convenient in the moment.
- **Never modify a document or Service outside your assigned domain** without an explicit Work Claim and, for cross-domain changes, human sign-off.
- **Never suppress or silently work around a merge conflict, scope overlap, or spec contradiction** to "just get it working."

---

## 7. What to do when you hit a gap, ambiguity, or contradiction

This will happen — the documentation is still incomplete in many domains. When it does:

1. **Stop implementation on the specific affected piece only** — not necessarily your entire task, if the rest is unaffected.
2. **Write a specific, actionable gap note** — not "this was unclear," but "Document X doesn't specify behavior Y, which is needed to implement Z." A vague flag is nearly as unhelpful as no flag.
3. **Do not mark the affected work complete.** Partial, clearly-flagged completion is the correct end state, not a best-guess implementation with a code comment hoping someone notices.
4. Where relevant, propose a fix — either a documentation edit (which reopens that document for human re-approval per `DOC-GOV-001` §14) or, for a genuinely hard-to-reverse or non-obvious decision, a new ADR proposal in `docs/99-decisions` using `templates/adr-template.md`, left at `Proposed` status for a human to decide.

Full detail on this escalation protocol, including conflict-type-specific guidance, is in `docs/00-governance/DOC-GOV-003` §6-§7.

---

## 8. Quick-reference: where do I find...

| I need to know... | Read this |
|---|---|
| What the product actually is and why | `docs/01-product/DOC-PROD-001` |
| Who we're building for | `docs/01-product/DOC-PROD-002` |
| What job a feature is supposed to serve | `docs/01-product/DOC-PROD-003` |
| What a specific term means | `docs/00-governance/DOC-GOV-002` |
| How to name/version/structure a new document | `docs/00-governance/DOC-GOV-001`, or copy from `/templates` |
| How to avoid conflicting with another agent | `docs/00-governance/DOC-GOV-003` |
| Whether something is safe to build against | Check that document's `Status` field directly — never assume |
| Safety/ethical constraints on a feature | `docs/08-security/DOC-SAFETY-001` (once written — currently a placeholder; treat its absence as a reason for extra caution around onboarding, targets, and notifications, not as permission to skip the consideration) |

---

## 9. If this document itself seems out of date

This document describes the repository's state at the time it was written. If you notice it contradicts `DOC-000` or the actual folder structure (e.g., it references a document as `Approved` that's now `Superseded`, or a folder that's been renamed), **trust the primary sources (`DOC-000`, the actual repo structure, individual document headers) over this summary**, and flag the discrepancy per §7 so a human can update this file.
