# DOC-GOV-001 — Documentation Governance

**Version:** 1.0.0
**Status:** Approved
**Owner:** Founding team
**Depends on:** None (root-level document alongside `DOC-000`)
**Referenced by:** Every document in the repository

---

## 1. Purpose

This document is the constitution for the documentation repository. It does not describe the product — it describes the *rules that produce* the documents that describe the product. Every human or AI agent writing, editing, or reading a document in this repo is bound by what's defined here.

If a future document conflicts with this one on a structural matter (naming, versioning, status, cross-referencing), **this document wins**, and the conflicting document must be corrected — not the other way around.

---

## 2. Repository structure

```
/docs
  /00-governance
  /01-product
  /02-brand-design
  /03-architecture
  /04-data
  /05-api
  /06-ai-ml
  /07-platform-ios
  /07-platform-android
  /08-security-privacy
  /09-growth-monetization
  /10-operations
  /11-legal-compliance
  /99-decisions
```

### 2.1 Folder rules

- One document lives in exactly one folder. If a document seems to belong in two, it's a sign the document is doing two jobs and should be split (see §10).
- Folder numbers are fixed. Do not renumber folders to "make room" — insert new domains at the next free two-digit number instead (e.g., a future `12-` domain), and update `DOC-000` accordingly.
- `07-platform-*` is deliberately split by platform rather than nested (`07-platform/ios/`) so that platform-specific agents can be pointed at a single flat folder without traversing shared parents.
- `99-decisions` is intentionally at the end and holds only ADRs (§9) — never product or technical specs.

---

## 3. File naming convention

**Format:**
```
DOC-[DOMAIN]-[NNN]-[kebab-case-slug].md
```

| Component | Rule |
|---|---|
| `DOC` | Literal prefix, always present. |
| `DOMAIN` | Short uppercase code matching the folder's domain (see table below). `000` and `GOV` are reserved for root-level governance docs that sit outside numbered domains. |
| `NNN` | Three-digit, zero-padded, sequential **within that domain**. Never reused, even if a document is deprecated — deprecated numbers stay retired (see §7.4). |
| `kebab-case-slug` | Short, descriptive, lowercase, hyphenated. Must not restate the domain (`DOC-AI-001-ai-model-selection.md` is wrong; `DOC-AI-001-model-selection.md` is right). |

**Domain codes:**

| Folder | Domain code |
|---|---|
| `01-product` | `PROD` |
| `02-brand-design` | `BRAND` (design/UX-flow docs use `UX`) |
| `03-architecture` | `ARCH` |
| `04-data` | `DATA` |
| `05-api` | `API` |
| `06-ai-ml` | `AI` |
| `07-platform-ios` | `IOS` |
| `07-platform-android` | `AND` |
| `08-security-privacy` | `SECURITY` (safety-specific docs use `SAFETY`) |
| `09-growth-monetization` | `GROWTH` |
| `10-operations` | `OPS` |
| `11-legal-compliance` | `LEGAL` |
| `99-decisions` | `DEC` |

### 3.1 The Document ID is permanent

The `DOC-[DOMAIN]-[NNN]` portion (e.g., `DOC-AI-003`) is the document's **permanent identity**. It is what other documents cite. The slug may be edited if the document's scope shifts slightly; the ID never changes and is never reassigned to a different document, even after deprecation.

---

## 4. Document template

Every document — no exceptions — opens with this header block before any content:

```markdown
# [DOC-ID] — [Human-Readable Title]

**Version:** [semver, see §5]
**Status:** [lifecycle state, see §6]
**Owner:** [team or role responsible for approving changes]
**Depends on:** [comma-separated list of DOC-IDs this document assumes are approved, or "None"]
**Referenced by:** [comma-separated list of DOC-IDs that cite this one — kept up to date manually or via the linting rule in §11.3]

---

## 1. Purpose
[One paragraph: why this document exists, what question it answers.]

## [Body sections, numbered]

## N. Change Log
| Version | Date | Change | Author |
|---|---|---|---|
```

### 4.1 Mandatory closing section: Change Log

Every document ends with a Change Log table. This is not optional and is not the same as version-control history — it's a human-readable summary of *what changed and why* at each version bump, so a reader (human or agent) doesn't have to diff raw files to understand a document's evolution.

---

## 5. Versioning strategy

Documents use **semantic versioning**: `MAJOR.MINOR.PATCH`.

| Bump | When to use | Example |
|---|---|---|
| **MAJOR** | A change that invalidates or contradicts a prior decision — anything downstream that depended on the old version must be re-reviewed. | Switching the model-selection decision in `DOC-AI-001` from "cloud-only" to "on-device" — every doc depending on it needs re-validation. |
| **MINOR** | New content added that doesn't contradict existing content — new sections, new sub-decisions, expanded scope. | Adding a new persona to `DOC-PROD-002`. |
| **PATCH** | Clarification, typo fix, formatting, non-substantive wording change. No downstream re-review needed. | Fixing a broken cross-reference link. |

### 5.1 Rule: MAJOR bumps require a downstream sweep

Whenever a document takes a MAJOR version bump, the author (human or agent) must:
1. Check that document's `Referenced by` list.
2. Open each referencing document and confirm whether it's still consistent.
3. If inconsistent, either fix it immediately or open a tracked follow-up (flagged in that document's Change Log as `⚠ needs review due to [DOC-ID] vX.0.0`).

This is the mechanism that prevents silent drift across 500 pages. A MAJOR bump that doesn't trigger this sweep is an incomplete edit, not a finished one.

---

## 6. Status lifecycle

Every document is always in exactly one of these states, declared in its header:

```mermaid
stateDiagram-v2
    [*] --> NotStarted
    NotStarted --> Drafting
    Drafting --> PendingApproval
    PendingApproval --> Approved
    PendingApproval --> Drafting: changes requested
    Approved --> Drafting: revision needed
    Approved --> Superseded
    Superseded --> [*]
```

| Status | Meaning | Can other docs depend on it? |
|---|---|---|
| `Not Started` | Registered in `DOC-000` only; no content written. | No |
| `Drafting` | Actively being written or revised. | No — treat as unstable |
| `Pending Approval` | Complete draft, awaiting explicit founder sign-off. | No |
| `Approved` | Signed off. This is the only state where other documents may cite it as a dependency and where implementation may proceed from it. | Yes |
| `Superseded` | Replaced by a newer document or made obsolete by a MAJOR change elsewhere. Left in the repo for historical reference, never deleted. | No — must be re-pointed to its replacement |

**Rule:** an AI coding agent must never implement a feature based on a document whose status is not `Approved`. If a dependency is not yet `Approved`, the correct action is to stop and flag it, not to proceed on the assumption the draft is "probably final."

---

## 7. Cross-reference rules

### 7.1 Reference by ID, not by content

When one document needs information owned by another, it **references the ID**, never copies the content:

✅ *"Confidence thresholds are defined in `DOC-AI-002`."*
❌ *"Confidence thresholds are: high = 90%+, medium = 70-90%, low = <70%"* (restated inline in a document that doesn't own this concept).

If restating even a short definition feels necessary for readability, it must be marked as a **non-authoritative summary** with an explicit pointer:

> *Summary only — `DOC-AI-002` is authoritative and may change independently of this document.*

### 7.2 Every domain concept has exactly one owning document

Before introducing a new concept (a term, a threshold, an algorithm, a data entity), check `DOC-GOV-002` (Glossary). If the concept already has an owning document, reference it. If it doesn't, either:
- it belongs in the document you're writing (then it becomes the owning document, and gets added to the glossary), or
- it belongs in a different, more specific document that doesn't exist yet (then flag it as a gap rather than defining it in the wrong place).

### 7.3 Circular dependencies are not allowed

If `DOC-A` depends on `DOC-B` and `DOC-B` depends on `DOC-A`, the concept boundary between them is wrong. Resolve by extracting the shared concept into a third document that both depend on, rather than letting the cycle stand.

### 7.4 Deprecated documents stay linkable

A `Superseded` document keeps its ID and file forever (moved into an `/archive` subfolder within its domain, not deleted), so that old references and version-control history remain resolvable. Its header gets a `Superseded by: [DOC-ID]` line added.

---

## 8. Markdown standards

- Headers use `#`/`##`/`###` hierarchically — never skip a level (no `#` straight to `###`).
- Tables are used for any structured comparison, decision matrix, or field list — not bullet lists pretending to be tables.
- Code/config values use inline backticks; multi-line examples use fenced blocks with a language tag.
- No bare "TODO" text — open items are tracked either as a numbered "Open Questions" section or as a `DOC-DEC` placeholder (§9), so they're structurally findable, not buried in prose.
- Line length is not constrained (this is prose documentation, not code), but paragraphs longer than ~6 lines should generally be broken up or converted to a table/list if the content is enumerable.
- American English, consistent terminology per `DOC-GOV-002` — no synonyms for the same defined concept across documents (don't alternate "estimate" and "prediction" for the same thing).

---

## 9. Mermaid diagram standards

- Every document with a process, flow, state machine, or system-relationship concept should include at least one Mermaid diagram rather than describing it purely in prose — diagrams are cheap to produce and remove ambiguity that prose introduces.
- Diagram types by use case:

| Use case | Diagram type |
|---|---|
| User flows, process sequences | `flowchart TD` or `flowchart LR` |
| Status/lifecycle definitions | `stateDiagram-v2` |
| System/service relationships | `flowchart TD` (or `C4Context`-style if complexity warrants it later) |
| Timing/sequence between actors (user, app, AI, backend) | `sequenceDiagram` |
| Data relationships | `erDiagram` (used in `04-data` documents only — conceptual, not literal DDL) |

- Diagrams are supplements to prose, not replacements — every diagram needs at least one sentence of surrounding explanation of what it shows and why it matters.
- Keep diagrams scoped to one concept. A diagram trying to show the entire system end-to-end belongs in `DOC-ARCH-001` at low resolution; detailed sub-flows belong in their owning document.

---

## 10. Rules for preventing duplicated information

1. **One concept, one owning document** (§7.2). This is the primary defense.
2. **Definitions live in the Glossary (`DOC-GOV-002`), not scattered.** Any document introducing a new term adds it to the glossary in the same edit — this is not a separate follow-up task.
3. **Before writing a new section, search first.** Any author (human or AI agent) must check `DOC-000` and `DOC-GOV-002` for an existing owner of the concept before writing new content about it.
4. **When duplication is found, the fix is deletion + reference, not reconciliation of two copies.** Don't try to keep two descriptions "in sync" — delete one and point it at the other.
5. **Splitting signal:** if a document is describing a concept in more depth than its own domain needs (e.g., a UX document going deep into confidence-score math), that's a signal the content belongs in the owning document (`DOC-AI-002`) and should be extracted, not duplicated.

---

## 11. Architecture Decision Records (ADRs)

### 11.1 When to write one

An ADR (`DOC-DEC-NNN`) is created for any decision that is:
- **Hard to reverse** (e.g., choice of mobile framework, choice of primary AI vendor, data retention policy), or
- **Non-obvious** — a reasonable person could have gone the other way, and future team members/agents will wonder why we didn't.

Decisions that are straightforward implementations of an already-approved spec do **not** need an ADR — the spec is sufficient.

### 11.2 ADR template

```markdown
# DOC-DEC-[NNN] — [Decision Title]

**Version:** 1.0.0
**Status:** Proposed | Accepted | Superseded
**Date:** [date]
**Deciders:** [who]

## Context
[What situation/problem forced this decision.]

## Options Considered
| Option | Pros | Cons |
|---|---|---|

## Decision
[What was chosen, stated plainly.]

## Consequences
[What this makes easier, what it makes harder, what it forecloses.]

## Superseded by
[DOC-ID, if applicable — left blank until superseded.]
```

### 11.3 ADR rules

- ADRs are never edited after `Accepted` — a changed decision gets a **new** ADR that marks the old one `Superseded` and links to it. This preserves an honest history of *why* the team believed what it believed at the time, which matters as much as the current answer.
- Every ADR must state at least two options considered, even if one was quickly dismissed — a decision with no visible alternative isn't a documented decision, it's an assertion.

---

## 12. How documents are updated

### 12.1 Standard update flow

1. Identify the owning document (§7.2) — never edit a concept from a different document.
2. Determine the version bump size (§5).
3. Make the edit.
4. Update the Change Log (§4.1).
5. If MAJOR: perform the downstream sweep (§5.1).
6. Set status to `Pending Approval` if it was `Approved` (any edit to an approved doc reopens review — see §14).

### 12.2 Who can move a document to `Approved`

Only the founder (human) can move a document from `Pending Approval` to `Approved`. No AI agent — including Claude acting in the co-founder role — self-approves a document. This is a hard rule, not a courtesy.

---

## 13. How AI agents should modify existing documentation

This section governs behavior for any AI coding/implementation agent (Claude Code, Codex, Devin, Cursor, Windsurf, or Claude itself operating outside this chat) that encounters this repository.

1. **Read before write.** Before implementing a feature, an agent must read the owning document(s) for every concept it touches, not just the most obviously-named one — cross-references in §7 exist specifically so agents don't implement from a partial picture.
2. **Never implement from a non-`Approved` document** (§6).
3. **An agent may propose a documentation edit, but may not self-approve it.** If implementation reveals that a spec is wrong, ambiguous, or incomplete, the agent's job is to: (a) stop implementation on the affected piece, (b) draft the correction as a diff or new `Pending Approval` version, (c) surface it for human review — not silently code around the gap or silently "fix" the doc and proceed.
4. **Ambiguity is a stop condition, not a creative license.** If two documents conflict, or a needed document doesn't exist, the agent flags the gap against `DOC-000` rather than inventing an interpretation and shipping code based on it.
5. **Agents must not duplicate content across documents** to "be helpful" (e.g., copying a data schema into a platform doc for convenience) — this violates §10 and is exactly the failure mode this governance structure exists to prevent.
6. **Agents update `Referenced by` lists** when they add a new cross-reference into a document, so the dependency graph in `DOC-000` stays accurate without requiring a separate manual audit pass.

---

## 14. Review and approval workflow

```mermaid
flowchart LR
    A[Author drafts document] --> B[Status: Drafting]
    B --> C[Author marks Pending Approval]
    C --> D{Founder reviews}
    D -->|Changes requested| B
    D -->|Approved| E[Status: Approved]
    E --> F{Later edit needed?}
    F -->|Yes| B
    F -->|No| E
```

**Rules embedded in this workflow, stated explicitly:**

- One document is reviewed at a time (per your standing instruction) — a document does not move to `Pending Approval` while a previous one is still awaiting review, to avoid reviewing against a moving target.
- There is no "auto-approve on silence" — a document sits at `Pending Approval` indefinitely until an explicit decision is made. This is intentional friction: it's the single checkpoint preventing an AI-authored repository from drifting on its own judgment.
- Any edit to an `Approved` document — even a PATCH-level typo fix — moves it back to at least `Drafting` and requires re-approval before agents may treat it as authoritative again. This is stricter than most engineering orgs run, and deliberately so: at this stage, the cost of a silently-wrong "approved" document being implemented by a parallel AI agent is higher than the friction of re-approving a typo fix.

---

## 15. Change Log

| Version | Date | Change | Author |
|---|---|---|---|
| 1.0.0 | Initial draft | First complete version of documentation governance, covering structure, naming, versioning, ADR process, and AI-agent editing rules. | Claude (acting as founding CTO) |
| 1.0.0 | Approved | Founder sign-off. Status moved from Pending Approval to Approved; no content changes. | Founder |
