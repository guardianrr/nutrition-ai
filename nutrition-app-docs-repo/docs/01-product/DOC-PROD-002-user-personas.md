# DOC-PROD-002 — User Personas

**Version:** 1.0.0
**Status:** Approved
**Owner:** Founding team
**Depends on:** `DOC-PROD-001`
**Referenced by:** `DOC-PROD-003`, `DOC-PROD-005`, `DOC-BRAND-001`, `DOC-BRAND-003`, `DOC-UX-002`, `DOC-GROWTH-003`

---

## 1. Purpose

This document defines *who* we are building for, in enough behavioral and motivational detail that any downstream document — onboarding flow, tone of voice, feature prioritization — can make a concrete decision by asking "what would [persona] need here" instead of guessing at a generic user.

This document does not restate the thesis (`DOC-PROD-001`) or the Jobs-to-Be-Done these personas are hiring the product for (`DOC-PROD-003`) — it defines the people; JTBD defines what they're trying to accomplish.

---

## 2. Why we are not building for "everyone"

Precision here determines every downstream decision — onboarding tone, feature depth, visual design, monetization framing. A persona document that tries to describe a broad average user produces a product that resonates strongly with no one. Per `DOC-PROD-001` §4 (the core thesis), the product's differentiation depends on a compounding personalization loop — which requires a coherent enough initial user base that early personalization signal is meaningful, not diluted across incompatible use cases.

---

## 3. Primary Persona: "The Optimizer"

### 3.1 Snapshot

| Attribute | Detail |
|---|---|
| Age range | 25-42 |
| Prior behavior | Has tried two or more tracking apps before; currently either mid-churn from one or actively frustrated with it |
| Primary motivation | Body composition goals — fat loss, muscle gain, or athletic performance — not medical necessity |
| Relationship to food | Eats a semi-repetitive rotation: own cooking, a regular set of takeout spots, gym-oriented meal patterns |
| Willingness to pay | High — already pays for a gym membership, supplements, or a competing tracking app |
| Tech comfort | High — early adopter of AI tools, arrives with an expectation of conversational UX |

### 3.2 What "good" looks like for this persona

They can eat their normal week without feeling like logging is a second job. When they check the app, they get something they couldn't have calculated themselves — not just a mirror of what they already knew they ate.

### 3.3 What breaks trust for this persona

- An estimate that's confidently, obviously wrong (per `DOC-PROD-001` §3.3, this *will* happen sometimes — the failure mode isn't the wrong estimate, it's an app that doesn't make correcting it fast or doesn't seem to learn from the correction).
- Generic, one-size-fits-all targets that don't reflect their specific training load or goal phase.
- Friction reappearing after the "magic" of the first few sessions wears off — this persona has already churned from at least one app for exactly this reason, so their tolerance for regression to manual entry is close to zero.

### 3.4 Relationship to core thesis principles (`DOC-PROD-001` §5)

- **§5.1 (estimate then refine):** This persona is the most likely to actively use fast correction rather than just accepting estimates passively — they care enough about accuracy to engage with it, provided it's fast.
- **§5.2 (memory compounds):** This persona's food rotation is repetitive enough that Meal Memory should produce a rapid, visible improvement in speed/accuracy within the first 1-2 weeks — this is a designable, testable expectation, not just a hope.
- **§5.5 (conversation as feature):** High likelihood of using the Conversational Assistant for planning-adjacent questions ("what should I eat before training tomorrow") — this persona is comfortable treating an AI as a genuine interface already.

---

## 4. Secondary Persona: "The Driftless Improver"

### 4.1 Snapshot

| Attribute | Detail |
|---|---|
| Age range | 30-55 |
| Prior behavior | Generally health-conscious but not athletic; hasn't necessarily tried dedicated tracking apps before, or tried and found them too clinical |
| Primary motivation | Vague but real — more energy, weight stability, "not feeling guilty about eating" |
| Relationship to food | Less repetitive than The Optimizer; more varied home cooking and social eating |
| Willingness to pay | Moderate — needs to feel the value before committing to a subscription |
| Tech comfort | Moderate |

### 4.2 What "good" looks like for this persona

The app feels calm and encouraging, not like a spreadsheet or a scoreboard. They don't want granular micronutrient detail (out of scope per `DOC-PROD-001` §6 in any case) — they want a general sense of "am I doing okay" without dread before opening the app.

### 4.3 What breaks trust for this persona

- Any hint of judgment or guilt-coded UI — this persona is *more* sensitive to `DOC-PROD-001` §5.4 violations than The Optimizer, since they're less intrinsically motivated by performance metrics and more easily discouraged by negative framing.
- Overwhelming detail or precision-flavored UI (long ingredient breakdowns, micronutrient charts) that reads as "not for me."

### 4.4 Relationship to core thesis principles

This persona is the strongest test of `DOC-PROD-001` §5.3 (confidence shown, not hidden) and §5.4 (no guilt UI) specifically — they're less forgiving of the accuracy ceiling if it's communicated with false confidence, and more sensitive to shame-coded design than The Optimizer.

---

## 5. V1 Focus Decision

**Decision: v1 is built entirely around The Optimizer. The Driftless Improver is an explicit v2 expansion, not a parallel v1 track.**

### 5.1 Rationale

| Factor | The Optimizer | The Driftless Improver |
|---|---|---|
| Tolerance for MVP rough edges | Higher — already used to imperfect tracking tools | Lower — more likely to churn on first bad experience |
| Likely to actively promote a working tool (referral value) | High | Moderate |
| Willingness to pay pre-trust | High | Needs to feel value first |
| Onboarding/tone needs | Compatible with a single, more direct tone | Needs distinctly gentler tone — building both tones well in v1 risks a mushy middle that serves neither |

### 5.2 Consequence for downstream documents

- `DOC-BRAND-003` (voice and tone guide) should be written primarily against The Optimizer for v1, with The Driftless Improver's gentler tone requirements noted as a v2 adaptation, not designed in parallel now.
- `DOC-UX-002` (onboarding) should default to The Optimizer's expectations (fast, direct, assumes some tracking-app familiarity) rather than hedging toward a gentler first-time-user flow that would underserve both personas.
- `DOC-PROD-005` (feature roadmap) should resolve any v1 feature-prioritization conflict between the two personas in The Optimizer's favor.

This decision was flagged as needing explicit founder sign-off in the original product discussion — recorded here as the resolved decision, binding on the documents listed above.

---

## 6. Explicitly Excluded Personas

Not personas we are designing for at this stage, and downstream documents should not silently accommodate them at the cost of the primary/secondary personas above:

| Excluded group | Why |
|---|---|
| Users with diagnosed eating disorders or a history of disordered eating | Requires clinical design safeguards beyond this product's current scope; not a growth segment the core loop should be designed around. Governed by `DOC-SAFETY-001`. |
| Users needing medical nutrition therapy (e.g., renal disease, clinical diabetes management) | Liability and accuracy-ceiling mismatch per `DOC-PROD-001` §3.3; also conflicts with the wellness-not-medical-device positioning owned by `DOC-LEGAL-001`. |
| Enterprise / B2B (corporate wellness, dietitian-facing tools) | Different sales motion and product entirely; not a current-stage distraction. |

---

## 7. Open Questions

1. Should persona research be validated against real user interviews before `DOC-UX-002` (onboarding) is finalized, or is this document sufficient as a founder-judgment starting point? (Affects confidence level of downstream UX decisions.)
2. At what usage/revenue milestone does The Driftless Improver's v2 expansion get formally scheduled? Not answered here — likely belongs in a future roadmap/planning document not yet indexed in `DOC-000`.

---

## 8. Change Log

| Version | Date | Change | Author |
|---|---|---|---|
| 1.0.0 | Initial draft | First formal persona document — primary (The Optimizer) and secondary (The Driftless Improver) personas, explicit v1 focus decision on The Optimizer, and excluded-persona list. | Claude (acting as founding CTO) |
| 1.0.0 | Approved | Founder sign-off. Status moved from Pending Approval to Approved; no content changes. | Founder |
