# DOC-000 — Documentation Index

**Version:** 1.0.0
**Status:** Draft — pending approval
**Owner:** Founding team
**Purpose:** Master table of contents for the entire documentation repository. This is the single source of truth for what documents exist, what depends on what, and what order they get built in. Every future document must be registered here before or immediately after it's written.

**How to read this document:**
- **Dependencies** = documents that must exist (at least in approved draft form) before this one can be written without guessing.
- **Priority** = P0 (blocks everything downstream) → P3 (can slip without stalling the team).
- **Phase** = the sequencing wave it belongs to, not a calendar date. Phases can overlap once dependencies are satisfied.
- **Status** = `Not Started` / `Drafting` / `Pending Approval` / `Approved` / `Superseded`.

Nothing below this line is implementation. This is the map, not the territory.

---

## Phase 0 — Governance (foundation for everything else)

| Filename | Purpose | Dependencies | Priority | Est. Length | Phase | Status |
|---|---|---|---|---|---|---|
| `DOC-000-documentation-index.md` | This document. Master index of all docs. | None | P0 | 5-8 pp | 0 | Drafting |
| `DOC-GOV-001-documentation-governance.md` | Naming, versioning, folder structure, cross-referencing rules, ADR process. | None | P0 | 10-15 pp | 0 | **Approved** |
| `DOC-GOV-002-glossary.md` | Canonical definitions of every domain term (e.g. "confidence score," "meal memory," "correction event") used across all docs, so no two documents define the same concept differently. | `DOC-GOV-001` | P0 | 5-10 pp, grows over time | 0 | **Approved** |
| `DOC-GOV-003-ai-agent-collaboration-guide.md` | How multiple AI coding agents (Claude Code, Codex, Devin, Cursor, Windsurf) should read this repo, claim work, avoid conflicting implementations, and what to do when a spec is ambiguous or missing. | `DOC-GOV-001`, `DOC-GOV-002` | P1 | 8-12 pp | 0 | **Approved** |

---

## Phase 1 — Product Definition

| Filename | Purpose | Dependencies | Priority | Est. Length | Phase | Status |
|---|---|---|---|---|---|---|
| `DOC-PROD-001-product-thesis.md` | Vision, problem statement, core thesis, product philosophy/principles, positioning ("what we are / are not"). Narrower than the original informal draft — personas, JTBD, roadmap, non-goals, and metrics now live in their own dedicated documents (PROD-002/003/005/006/007) rather than duplicated here. | `DOC-GOV-001`, `DOC-GOV-002` | P0 | 12-16 pp | 1 | **Approved** |
| `DOC-PROD-002-user-personas.md` | Deep, research-grounded personas (starting with "The Optimizer" per §3.3 decision) — goals, behaviors, food patterns, trust triggers, churn triggers. | `DOC-PROD-001` | P0 | 8-12 pp | 1 | **Approved** |
| `DOC-PROD-003-jobs-to-be-done.md` | Expanded JTBD framework with supporting evidence/quotes, mapped explicitly to features in the roadmap. | `DOC-PROD-001`, `DOC-PROD-002` | P1 | 6-10 pp | 1 | Not Started |
| `DOC-PROD-004-competitive-analysis.md` | Deep-dive competitive teardown (MyFitnessPal, Cronometer, Noom, Cal AI-style photo apps) — feature-by-feature, retention benchmarks where public, pricing, positioning gaps. | `DOC-PROD-001` | P1 | 10-15 pp | 1 | Not Started |
| `DOC-PROD-005-feature-roadmap.md` | Canonical, living feature list with MVP/V2/Future tags, each feature given a stable ID for cross-referencing from architecture/API docs. | `DOC-PROD-001`, `DOC-PROD-002` | P0 | 10-20 pp, grows over time | 1 | Not Started |
| `DOC-PROD-006-non-goals.md` | Standalone, authoritative "what we will never build" list — pulled out of the main spec so it can be checked independently before any new feature is approved. | `DOC-PROD-001` | P2 | 2-4 pp | 1 | Not Started |
| `DOC-PROD-007-success-metrics.md` | North Star metric definition, supporting metrics, target values, measurement methodology. | `DOC-PROD-001` | P1 | 5-8 pp | 1 | Not Started |

---

## Phase 2 — Brand, Design & UX

| Filename | Purpose | Dependencies | Priority | Est. Length | Phase | Status |
|---|---|---|---|---|---|---|
| `DOC-BRAND-001-brand-identity.md` | Name, positioning statement, tone of voice, brand pillars, what "premium/minimal/magical" concretely means in copy and visuals. | `DOC-PROD-001`, `DOC-PROD-002` | P1 | 8-12 pp | 2 | Not Started |
| `DOC-BRAND-002-design-system.md` | Visual design language — typography, color, spacing, iconography, motion principles. Not component-level specs (that's per-platform). | `DOC-BRAND-001` | P1 | 15-20 pp | 2 | Not Started |
| `DOC-BRAND-003-voice-and-tone-guide.md` | Copywriting rules for the app and the AI assistant's conversational voice specifically — critical given §5.4/§9.3 "no guilt UI" constraints. | `DOC-BRAND-001`, `DOC-PROD-001` | P1 | 6-10 pp | 2 | Not Started |
| `DOC-UX-001-core-user-flows.md` | End-to-end flow diagrams (Mermaid) for: onboarding, photo capture → log, voice capture → log, correction flow, viewing insights, conversational query. | `DOC-PROD-001`, `DOC-PROD-005` | P0 | 15-25 pp | 2 | Not Started |
| `DOC-UX-002-onboarding-specification.md` | Exact onboarding sequence, including the unresolved disordered-eating screening question (see DOC-PROD-001 §9.3 / open question #6). | `DOC-UX-001`, `DOC-SAFETY-001` | P1 | 10-15 pp | 2 | Not Started |
| `DOC-UX-003-confidence-and-correction-ux.md` | Exact UX spec for how confidence levels are displayed and how the single-tap correction flow works — the trust mechanism from Product Spec §5.3. | `DOC-UX-001`, `DOC-AI-002` | P0 | 8-12 pp | 2 | Not Started |
| `DOC-UX-004-notifications-and-nudges.md` | Frequency, tone, and trigger rules for proactive insights (Product Spec §6.3 risk flag) — governs when the app is allowed to interrupt the user. | `DOC-UX-001`, `DOC-BRAND-003` | P2 | 6-10 pp | 2 | Not Started |

---

## Phase 3 — Technical Architecture

| Filename | Purpose | Dependencies | Priority | Est. Length | Phase | Status |
|---|---|---|---|---|---|---|
| `DOC-ARCH-001-system-architecture-overview.md` | High-level system diagram, major components, how mobile/backend/AI layers interact. The "map of the technical world." | `DOC-PROD-001`, `DOC-PROD-005` | P0 | 15-20 pp | 3 | Not Started |
| `DOC-ARCH-002-technology-stack-decision.md` | Language/framework/infra choices with explicit trade-off analysis (native vs. cross-platform mobile, backend language, hosting). Written as a decision record, not a preference list. | `DOC-ARCH-001` | P0 | 10-15 pp | 3 | Not Started |
| `DOC-ARCH-003-scalability-and-performance.md` | Load assumptions, scaling strategy, caching strategy, performance budgets (capture-to-result latency target is critical given "instant" is a core promise). | `DOC-ARCH-001`, `DOC-ARCH-002` | P1 | 8-12 pp | 3 | Not Started |
| `DOC-ARCH-004-offline-and-sync-strategy.md` | Resolves open question #5 from Product Spec — offline capture behavior, conflict resolution, sync guarantees. | `DOC-ARCH-001` | P1 | 6-10 pp | 3 | Not Started |
| `DOC-ARCH-005-observability-and-monitoring.md` | Logging, tracing, alerting strategy — especially for AI inference quality drift, not just uptime. | `DOC-ARCH-001`, `DOC-AI-001` | P2 | 6-8 pp | 3 | Not Started |

---

## Phase 4 — AI / ML

| Filename | Purpose | Dependencies | Priority | Est. Length | Phase | Status |
|---|---|---|---|---|---|---|
| `DOC-AI-001-model-selection-and-strategy.md` | Which model(s) for vision (photo estimation), NLP (voice/text parsing), and conversational assistant — build vs. buy, vendor evaluation, resolves open question #2. | `DOC-PROD-001`, `DOC-ARCH-001` | P0 | 15-20 pp | 4 | Not Started |
| `DOC-AI-002-confidence-scoring-methodology.md` | How "confidence" (shown to users per UX-003) is actually computed — not a UI spec, the underlying logic/thresholds. | `DOC-AI-001` | P0 | 8-12 pp | 4 | Not Started |
| `DOC-AI-003-meal-memory-and-personalization.md` | Technical concept design for the "compounding moat" (Product Spec §5.2) — resolves open question #3: retrieval-based, embedding-based, or simple pattern matching. | `DOC-AI-001`, `DOC-DATA-001` | P0 | 10-15 pp | 4 | Not Started |
| `DOC-AI-004-prompting-and-conversation-design.md` | System prompts, conversation guardrails, and behavior spec for the conversational assistant — including tone constraints inherited from `DOC-BRAND-003` and safety constraints from `DOC-SAFETY-001`. | `DOC-AI-001`, `DOC-BRAND-003`, `DOC-SAFETY-001` | P1 | 10-15 pp | 4 | Not Started |
| `DOC-AI-005-adaptive-targets-algorithm.md` | Logic for how calorie/macro targets adapt over time (Product Spec §6.4) — inputs, guardrails, floor/ceiling limits tied to safety constraints. | `DOC-AI-001`, `DOC-SAFETY-001` | P1 | 8-12 pp | 4 | Not Started |
| `DOC-AI-006-evaluation-and-quality-benchmarks.md` | How we measure model accuracy pre- and post-launch, minimum acceptable bar before shipping, ongoing regression testing approach. | `DOC-AI-001`, `DOC-AI-002` | P1 | 6-10 pp | 4 | Not Started |

---

## Phase 5 — Data & API

| Filename | Purpose | Dependencies | Priority | Est. Length | Phase | Status |
|---|---|---|---|---|---|---|
| `DOC-DATA-001-data-model-concepts.md` | Conceptual (not DDL) data model — core entities (User, MealLog, Estimate, Correction, Insight, etc.) and their relationships. | `DOC-PROD-001`, `DOC-AI-003` | P0 | 10-15 pp | 5 | Not Started |
| `DOC-DATA-002-data-retention-and-usage-policy.md` | Resolves open question #7 — what data is used for global model improvement vs. kept strictly per-user, retention windows, deletion guarantees. | `DOC-DATA-001`, `DOC-SECURITY-001` | P0 | 6-10 pp | 5 | Not Started |
| `DOC-API-001-api-design-principles.md` | REST/GraphQL/RPC decision, versioning strategy, error handling conventions, auth pattern — principles only, not endpoint-by-endpoint. | `DOC-ARCH-001`, `DOC-DATA-001` | P1 | 8-10 pp | 5 | Not Started |
| `DOC-API-002-core-api-contracts.md` | Actual endpoint/service contracts for capture, logging, insights, conversation. | `DOC-API-001`, `DOC-DATA-001` | P1 | 20-30 pp, grows over time | 5 | Not Started |

---

## Phase 6 — Platform Implementation

| Filename | Purpose | Dependencies | Priority | Est. Length | Phase | Status |
|---|---|---|---|---|---|---|
| `DOC-ARCH-006-mobile-platform-strategy.md` | Native vs. cross-platform decision (resolves open question #4), platform priority/sequencing. Renamed from `DOC-PLAT-001` and relocated to `03-architecture` — this is an architecture decision, not a per-platform spec. | `DOC-ARCH-002`, `DOC-UX-001` | P0 | 6-10 pp | 3 | Not Started |
| `DOC-IOS-001-ios-implementation-spec.md` | iOS-specific implementation details once platform strategy is set. Renamed from `DOC-PLAT-002`; lives in `07-platform`. | `DOC-ARCH-006`, `DOC-UX-001`, `DOC-API-002` | P2 | 20+ pp | 6 | Not Started |
| `DOC-AND-001-android-implementation-spec.md` | Android-specific implementation details, if applicable per platform strategy. Renamed from `DOC-PLAT-003`; lives in `07-platform`. | `DOC-ARCH-006`, `DOC-UX-001`, `DOC-API-002` | P2 | 20+ pp | 6 | Not Started |

---

## Phase 7 — Security, Privacy & Legal

| Filename | Purpose | Dependencies | Priority | Est. Length | Phase | Status |
|---|---|---|---|---|---|---|
| `DOC-SECURITY-001-security-architecture.md` | Authentication, authorization, encryption, threat model, incident response basics. | `DOC-ARCH-001`, `DOC-DATA-001` | P0 | 10-15 pp | 7 | Not Started |
| `DOC-SAFETY-001-trust-and-safety-constraints.md` | Standalone, binding spec of Product Spec §9 constraints — disordered eating safeguards, guilt-UI prohibitions, regulatory boundary (wellness vs. medical device). Every AI/UX doc that touches targets, notifications, or onboarding must comply with this. | `DOC-PROD-001` | P0 | 8-12 pp | 7 | Not Started |
| `DOC-LEGAL-001-regulatory-positioning.md` | Legal review outcome on wellness-vs-medical-device classification (resolves open question #8), disclaimer requirements, marketing language constraints. | `DOC-SAFETY-001` | P0 | 5-8 pp | 7 | Not Started (blocked on external legal counsel) |
| `DOC-LEGAL-002-privacy-policy-and-compliance.md` | GDPR/CCPA/health-data-adjacent compliance requirements, translated into product/engineering constraints. | `DOC-DATA-002`, `DOC-LEGAL-001` | P1 | 8-12 pp | 7 | Not Started |

---

## Phase 8 — Growth & Monetization

| Filename | Purpose | Dependencies | Priority | Est. Length | Phase | Status |
|---|---|---|---|---|---|---|
| `DOC-GROWTH-001-monetization-model.md` | Finalized pricing tiers, free-tier limiting mechanism (resolves open question #9), regional pricing (open question #10). | `DOC-PROD-001`, `DOC-AI-006` (cost data) | P1 | 8-12 pp | 8 | Not Started |
| `DOC-GROWTH-002-acquisition-and-virality-strategy.md` | Growth loops, the shareable-insight mechanic flagged in Product Spec §10.3, referral design. | `DOC-GROWTH-001`, `DOC-PROD-002` | P2 | 8-12 pp | 8 | Not Started |
| `DOC-GROWTH-003-launch-market-strategy.md` | Resolves open question #12 — target launch geography, language support, cuisine-coverage implications for AI-001. | `DOC-PROD-002`, `DOC-AI-001` | P2 | 5-8 pp | 8 | Not Started |

---

## Phase 9 — Operations & Ongoing Governance

| Filename | Purpose | Dependencies | Priority | Est. Length | Phase | Status |
|---|---|---|---|---|---|---|
| `DOC-OPS-001-support-and-incident-response.md` | Customer support workflows, incident severity levels, escalation paths. | `DOC-ARCH-005`, `DOC-SECURITY-001` | P3 | 6-10 pp | 9 | Not Started |
| `DOC-DEC-XXX-*.md` (series) | Architecture/Product Decision Records — one file per significant irreversible-ish decision (e.g. `DOC-DEC-001-mobile-cross-platform-vs-native.md`), created as decisions are made rather than pre-planned. Governed by the ADR process defined in `DOC-GOV-001`. | `DOC-GOV-001` | Ongoing | 1-3 pp each | 9 | Not Started (series, opened on demand) |

---

## Sequencing logic (why this order)

```mermaid
flowchart TD
    GOV[Phase 0: Governance] --> PROD[Phase 1: Product]
    PROD --> BRAND[Phase 2: Brand & UX]
    PROD --> ARCH[Phase 3: Architecture]
    ARCH --> AI[Phase 4: AI/ML]
    BRAND --> AI
    AI --> DATA[Phase 5: Data & API]
    ARCH --> DATA
    DATA --> PLAT[Phase 6: Platform]
    BRAND --> PLAT
    PROD --> SAFETY[Phase 7: Security/Safety/Legal]
    SAFETY -.gates.-> AI
    SAFETY -.gates.-> BRAND
    AI --> GROWTH[Phase 8: Growth]
    PLAT --> OPS[Phase 9: Operations]
```

Two things worth naming explicitly:

1. **`DOC-SAFETY-001` gates AI and UX work, not just legal.** It's placed in Phase 7 organizationally, but its *dependency arrows* reach back into Phase 2 and Phase 4 — no onboarding flow, notification system, or adaptive-target algorithm should be finalized before it exists, even in draft form. I'd flag this as a candidate to pull earlier in sequencing, not just in folder numbering — worth deciding when we get there.
2. **Phase 4 (AI/ML) is the highest-risk phase**, since `DOC-AI-001` (model selection) and `DOC-AI-002` (confidence scoring) directly resolve open questions #1-3 from the Product Spec — the ones I flagged as blocking before real architecture work starts. Everything in Phase 5 and 6 is downstream of getting Phase 4 right.

## What's explicitly not in this index yet

- Anything under `DOC-IOS-*`/`DOC-AND-*` beyond the strategy doc — premature until `DOC-ARCH-006` resolves native vs. cross-platform.
- A dedicated testing/QA strategy document — deferred until architecture stack is chosen (test tooling depends on it).
- Team/hiring/org-structure docs — out of scope for a product-and-engineering documentation repo; would live elsewhere if needed.

---

**Total documents currently indexed:** 43 (excluding the open-ended `DOC-DEC-*` series) — recount as of the repository reorganization; folder structure and file paths now match the physical `/docs` layout exactly (see repository root `README.md`).
**P0 documents (blocking):** 13
**Documents drafted so far:** 1 (`DOC-PROD-001`, informal draft, not yet retrofitted to template or approved)

Nothing further gets written until you approve this index or tell me what to restructure.
