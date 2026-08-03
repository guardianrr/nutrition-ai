# AI Nutrition Companion — Documentation Repository

This repository is the **Single Source of Truth** for the AI Nutrition Companion project. It contains every product, design, technical, and operational decision that governs what gets built, in a form that both humans and AI coding agents can navigate without ambiguity.

**If you are an AI agent about to write code in this project, stop and read `AI_ONBOARDING.md` next — not this file's folder listing, that one.** This README explains the repository's philosophy; `AI_ONBOARDING.md` is the operational checklist for actually getting to work.

---

## What this repository is

This is not a wiki, not a set of loose notes, and not a single sprawling spec. It is a **governed, versioned documentation system** where:

- Every document has a permanent ID, a single owner, and exactly one place it's allowed to live.
- Every concept is defined exactly once and referenced everywhere else it's needed.
- Every document has an explicit approval lifecycle — nothing is treated as authoritative until a human has signed off on it.
- Multiple AI coding agents (Claude, Devin, and others in the future) can work here in parallel without silently contradicting each other, because the coordination mechanism is the documentation itself.

The reasoning for all of this: at this project's intended scale — a product built by multiple AI agents in parallel, expected to eventually support millions of users — ambiguity is not a minor inconvenience. Two agents independently making "reasonable" but different assumptions about an undefined detail is how you end up with silently incompatible implementations. This repository exists to make that failure mode structurally difficult.

---

## Documentation philosophy

1. **One concept, one owning document.** If you're about to describe something that's already defined elsewhere, you reference it, you don't restate it. See `docs/00-governance/DOC-GOV-001` §7 and §10.
2. **Documents before code.** Every feature, every architectural choice, every AI behavior is specified and approved before it's implemented. This is slower than "figure it out while coding" and that's the point.
3. **Ambiguity is a stop condition, not a creative license.** If a document doesn't answer a question an implementer needs answered, the correct move is to flag the gap, not to infer a plausible answer and proceed.
4. **Approval is a human checkpoint, always.** No document — including one written entirely by an AI agent acting as founding CTO — becomes authoritative without explicit founder sign-off. See `docs/00-governance/DOC-GOV-001` §12.2.
5. **History is preserved, not overwritten.** Superseded documents and decisions stay in the repository, marked as such, rather than being deleted. Understanding *why* something changed matters as much as knowing the current answer.

---

## Folder structure

```
/
├── README.md                    ← you are here
├── AI_ONBOARDING.md              ← start here if you're an AI agent about to work
├── docs/
│   ├── 00-governance/            ← the rules that govern every other document
│   ├── 01-product/               ← what we're building and why
│   ├── 02-brand-design/          ← how it looks, sounds, and flows
│   ├── 03-architecture/          ← the technical shape of the system
│   ├── 04-data/                  ← conceptual data model and data policy
│   ├── 05-api/                   ← service contracts
│   ├── 06-ai/                    ← AI/ML strategy and methodology
│   ├── 07-platform/              ← iOS/Android implementation specs
│   ├── 08-security/              ← security architecture + trust & safety constraints
│   ├── 09-growth/                ← monetization and acquisition strategy
│   ├── 10-operations/            ← support and incident response
│   ├── 11-legal-compliance/      ← regulatory positioning and privacy compliance
│   └── 99-decisions/             ← Architecture/Product Decision Records (ADRs)
├── prompts/
│   ├── claude/                   ← Claude-specific agent prompts
│   ├── devin/                    ← Devin-specific agent prompts
│   └── system/                   ← tool-agnostic shared instructions
├── templates/                    ← starting-point templates for every document type
├── tasks/                        ← active Work Claims (agent coordination, ephemeral)
└── scripts/                      ← repository tooling (reserved — none written yet)
```

Every folder has its own `README.md` explaining its specific purpose, scope, and boundaries in more detail than fits here.

**A note on this structure's history:** the folder layout above went through two rounds of revision as the project's needs became clearer (platform folders were split then merged; the ADR home moved and was moved back; a legal/compliance folder was added outside the original template because two approved documents needed a home). This is normal and expected — what matters is that `docs/00-governance/DOC-000` always reflects the current, authoritative state, not that the structure was right on the first try.

---

## Document lifecycle

Every document moves through a fixed set of states, defined in full in `docs/00-governance/DOC-GOV-001` §6:

```
Not Started → Drafting → Pending Approval → Approved
                  ↑______________|
                                  ↓
                             Superseded
```

**The rule that matters most:** only `Approved` documents may be depended upon by other documents or implemented against by any agent. A `Pending Approval` draft — no matter how complete it looks — is not yet real.

---

## Approval workflow

1. A document is drafted (by a human or an AI agent).
2. It's marked `Pending Approval`.
3. The founder reviews it — approves, or sends it back to `Drafting` with requested changes.
4. Once `Approved`, it becomes citable and implementable.
5. **Any future edit — even a one-word fix — reopens it to at least `Drafting` and requires re-approval before it's treated as authoritative again.** This is stricter than most engineering organizations run their documentation, and it's deliberate: the cost of a silently-wrong "approved" document being implemented in parallel by multiple AI agents is higher than the friction of re-approving small changes.

Only the founder can move a document to `Approved`. No AI agent, regardless of how much of the document it authored, self-approves.

---

## Repository rules (summary)

The full rules live in `docs/00-governance/DOC-GOV-001`. The ones most likely to matter on a daily basis:

- Naming: `DOC-[DOMAIN]-[NNN]-[kebab-slug].md`. The `DOC-[DOMAIN]-[NNN]` portion is permanent and never reassigned, even after a document is superseded.
- Versioning: semantic (`MAJOR.MINOR.PATCH`). A `MAJOR` bump requires the author to sweep every document that references it and confirm continued consistency.
- No duplicated definitions, ever. Check `docs/00-governance/DOC-GOV-002` (the Glossary) before introducing a new term.
- Every document with a process, flow, or system relationship should include a Mermaid diagram, not just prose.
- ADRs (`docs/99-decisions`) are permanent once `Accepted` and are never edited — a changed decision gets a new ADR that supersedes the old one.

---

## How AI agents should use this repository

Short version: **read `AI_ONBOARDING.md` before doing anything else.** It is written specifically for an agent with zero prior context on this project and walks through exactly what to read, in what order, before writing any code.

The longer-form rules governing multi-agent collaboration specifically — Work Claims, escalation protocol, what an agent is never allowed to do — live in `docs/00-governance/DOC-GOV-003`.
