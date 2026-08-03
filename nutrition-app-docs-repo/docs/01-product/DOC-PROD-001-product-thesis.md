# DOC-PROD-001 — Product Thesis

**Version:** 1.0.0
**Status:** Approved
**Owner:** Founding team
**Depends on:** `DOC-GOV-001`, `DOC-GOV-002`
**Referenced by:** `DOC-PROD-002`, `DOC-PROD-003`, `DOC-PROD-004`, `DOC-PROD-005`, `DOC-PROD-006`, `DOC-PROD-007`, `DOC-BRAND-001`, `DOC-UX-001`, `DOC-AI-001`, `DOC-SAFETY-001`

---

## 1. Purpose

This document answers one question: **why does this company exist, and what specific belief about the world is it betting on?** Everything downstream — personas, features, architecture, monetization — is a consequence of the thesis stated here. If a future decision in any other document seems to contradict this one, this document is authoritative and the conflict must be resolved (per `DOC-GOV-001` §7.3), not silently absorbed.

This document does **not** contain: target user detail (→ `DOC-PROD-002`), Jobs-to-Be-Done detail (→ `DOC-PROD-003`), competitive analysis (→ `DOC-PROD-004`), the feature list (→ `DOC-PROD-005`), the exhaustive non-goals list (→ `DOC-PROD-006`), or success metrics (→ `DOC-PROD-007`). It states the beliefs those documents are built on top of.

---

## 2. Vision

> The user eats. The app understands what, how much, and what it means for their goals — without them describing it, categorizing it, or looking anything up.

This is the end-state we are pointed at. It is not the MVP description (see `DOC-PROD-005` for what ships first) — it's the fixed star that MVP and every subsequent release should be a step toward, not a deviation from.

---

## 3. Problem Statement

### 3.1 The problem, precisely

Users who want to understand and improve their eating face three compounding failures in existing tools:

1. **Entry friction.** Every bite requires a search, a match, a portion estimate. This is the most commonly cited reason for abandonment across the nutrition-tracking category.
2. **Interpretation gap.** Even users who log consistently don't know what to do with the resulting data. A macro breakdown is not, by itself, insight.
3. **Generic targets.** Standard calorie/macro targets are population averages, not personalized guidance, and don't adapt as the user's body, goals, or context change.

### 3.2 Why now

- Multimodal AI (vision + language) has crossed the accuracy threshold where photo-based food recognition and portion estimation are viable at consumer-grade accuracy — not true a few years ago.
- Conversational interfaces have normalized "tell it, don't click it" as an interaction pattern.
- Wearables (CGM, smartwatches) are becoming mainstream, creating a data layer that can enrich and validate food-logging inference — an integration opportunity that predates most incumbents' architectures.

### 3.3 Named constraint: the accuracy ceiling

Photo-based calorie estimation has a documented, hard accuracy ceiling — even state-of-the-art models are commonly off by a wide margin on single-photo calorie estimates, worse for mixed dishes, sauces, oils, and hidden ingredients. This is not a solvable-with-better-prompting problem; it's a physical limitation of inferring composition from a 2D image.

**Consequence, binding on every downstream document:** the product must never be positioned or designed around "perfectly accurate calorie counts from a photo." It must be positioned and designed around *directionally accurate, continuously-refined estimates plus fast, low-friction correction.* This shapes UX (`DOC-UX-003`), AI methodology (`DOC-AI-002`), and brand messaging (`DOC-BRAND-001`) — none of those documents may promise precision this thesis explicitly disclaims.

---

## 4. Core Thesis

**The entire manual-entry loop is the product category's fundamental flaw — not a UX detail to be polished.**

Existing tools' core loop — *look at food → estimate portion → search database → pick closest match → adjust quantity → log* — is tedious enough that willpower runs out before habit forms. Category-wide Day-30 retention in health/fitness apps is commonly in the single-digit-to-low-teens percentage range publicly, which is consistent with a fundamental loop problem, not a marginal one.

**Corollary, binding on scope decisions:** making entry 20% faster produces a better version of an existing product. Making entry functionally disappear (photo, voice, or passive recognition) is what makes this a different category. Any future feature or scope decision that trades away frictionless capture for some other capability should be treated as a thesis violation and requires explicit, documented justification (an ADR, per `DOC-GOV-001` §11) — not a quiet trade-off.

### 4.1 The actual moat

A generic vision model can guess at a photo. It cannot know that *this specific user's* "usual lunch" is a 340g grain bowl with a specific dressing they always slightly under-portion. **Longitudinal, per-user memory of patterns, portions, and corrections is the compounding advantage** — not the capture mechanic alone, which is becoming commoditized across the category (see `DOC-PROD-004` for competitive detail). If the product ships photo capture without investing equally in the personalization layer, it is a feature, not a company.

---

## 5. Product Philosophy — binding design principles

These are constraints on every future feature or design decision, not aspirational language. Any document that proposes something in conflict with these principles must either revise the proposal or open an ADR explaining the deliberate exception.

### 5.1 Estimate, then refine — never demand precision upfront

The system gives a fast, good-enough answer immediately and improves it through lightweight, optional correction, rather than gating any result behind clarifying questions. Friction is back-loaded and optional, never front-loaded and mandatory. A photo produces an immediate logged estimate; correction is always a fast, optional action afterward — never a required form.

### 5.2 Memory compounds

The system should get faster and more accurate for a specific user over time. This must be treated as a first-class product concept with its own document (`DOC-AI-003`), not an implementation detail buried inside the capture feature.

### 5.3 Confidence is shown, never hidden

Given the accuracy ceiling (§3.3), every estimate must visibly communicate how certain the system is, rather than presenting all numbers with equal, false authority. This is a trust mechanism: users forgive a system that flags its own uncertainty far more than one that's confidently wrong. Concrete methodology owned by `DOC-AI-002`; display treatment owned by `DOC-UX-003`.

### 5.4 No guilt-coded UI

Progress toward goals is never communicated through shame-coded visual or interaction language — no aggressive over-budget states, no streak mechanics that punish under-logging or under-eating. This is both an ethical position and a retention lever; guilt-driven health apps are associated with worse long-term adherence in behavior-change literature. Binding detail owned by `DOC-SAFETY-001`; this thesis document establishes the principle, `DOC-SAFETY-001` establishes the enforceable constraints.

### 5.5 Conversation is a feature, not a support channel

The AI companion must be usable as a genuine interface for real questions ("what should I eat before my workout," "I'm out of chicken, what else works") — not a logging tool with an FAQ bot bolted on. Behavior spec owned by `DOC-AI-004`.

---

## 6. What this thesis explicitly rules out

Stated briefly here because these are consequences of the thesis itself, not a separate scope decision — the full non-goals list with rationale per item lives in `DOC-PROD-006`:

- A more comprehensive food database as the primary value proposition (commodity, not moat — contradicts §4.1).
- Precision-first positioning of any kind (contradicts §3.3).
- Manual-entry-shaped features (barcode scanning, menu search) as *primary* capture methods — they may exist as secondary fallbacks (see `DOC-PROD-005`) but must never become the product's default loop, which would contradict §4.
- Guilt, shame, or punitive engagement mechanics of any kind (contradicts §5.4), regardless of their proven effectiveness elsewhere in the growth/engagement industry.

---

## 7. Relationship to other Phase 1 documents

```mermaid
flowchart TD
    THESIS[DOC-PROD-001: Product Thesis] --> PERSONAS[DOC-PROD-002: Personas]
    THESIS --> JTBD[DOC-PROD-003: Jobs to Be Done]
    THESIS --> COMPETITIVE[DOC-PROD-004: Competitive Analysis]
    PERSONAS --> ROADMAP[DOC-PROD-005: Feature Roadmap]
    JTBD --> ROADMAP
    THESIS --> NONGOALS[DOC-PROD-006: Non-Goals]
    THESIS --> METRICS[DOC-PROD-007: Success Metrics]
```

This document is the root of the product domain. Every other Phase 1 document should, at some point, trace its reasoning back to a specific section of this thesis — if a persona, feature, or metric can't be justified by reference to something stated here, that's a signal either this thesis is incomplete or that downstream document is drifting from it.

---

## 8. Open Questions

Carried forward from earlier discussion, not yet resolved — tracked here as they are this document's direct responsibility, and will move to their owning documents once those exist:

1. Photo capture accuracy: what specific model(s)/approach will be evaluated, and what's the minimum acceptable accuracy bar before launch? (Blocks `DOC-AI-001`.)
2. What does "meal memory" (§4.1, §5.2) require in terms of data depth — per-user fine-tuning, retrieval/embedding-based matching, or simple pattern matching? (Blocks `DOC-AI-003`.)
3. AI inference cost per active user, and whether it makes a free tier viable at the limits eventually proposed in `DOC-GROWTH-001`. (Blocks `DOC-ARCH-002`, `DOC-GROWTH-001`.)

---

## 9. Change Log

| Version | Date | Change | Author |
|---|---|---|---|
| 1.0.0 | Initial draft | First version scoped specifically as a Product Thesis document (vision, problem, thesis, philosophy) — narrower than the earlier informal full-spec draft, per the domain-split defined in `DOC-000` and `DOC-GOV-001`. Target users, JTBD, competitive analysis, feature scope, non-goals, and metrics deliberately excluded and pointed to their own owning documents. | Claude (acting as founding CTO) |
| 1.0.0 | Approved | Founder sign-off. Status moved from Pending Approval to Approved; no content changes. | Founder |
