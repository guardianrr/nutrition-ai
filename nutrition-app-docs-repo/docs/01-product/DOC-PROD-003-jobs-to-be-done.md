# DOC-PROD-003 — Jobs to Be Done

**Version:** 1.0.0
**Status:** Pending Approval
**Owner:** Founding team
**Depends on:** `DOC-PROD-001`, `DOC-PROD-002`
**Referenced by:** `DOC-PROD-004`, `DOC-PROD-005`, `DOC-UX-001`

---

## 1. Purpose

Personas (`DOC-PROD-002`) describe *who*. This document describes *what job they are hiring the product to do* — the JTBD framing forces every feature decision in `DOC-PROD-005` to trace back to a specific, real job rather than a feature that merely sounds good. A feature with no corresponding job here is a candidate for cutting, not a gap in this document.

---

## 2. Framing convention

Each job below follows the standard JTBD structure: **when** [situation], **the user wants to** [motivation], **so they can** [expected outcome]. Each job also states its current alternative and why that alternative fails — this is what makes a job actionable rather than just descriptive.

---

## 3. Jobs, ranked by primacy

Primacy is ranked by how directly the job connects to `DOC-PROD-001`'s core thesis (§4) — Job 1 is the thesis itself in JTBD form; lower-ranked jobs matter but are not the reason the company exists.

### Job 1 — Log without the work

**When** I've just eaten something, **I want to** have it understood and recorded **so I can** move on with my day without stopping to describe or search for what I ate.

- **Current alternative:** Manual search-and-log in existing apps.
- **Why it fails:** Too slow, breaks the habit within days for most users (per `DOC-PROD-001` §4). This is the primary churn driver across the category.
- **Persona relevance:** Both personas, but especially The Optimizer (`DOC-PROD-002` §3), who has already churned from at least one app on exactly this friction.
- **Owning downstream feature area:** Capture (`DOC-GOV-002` glossary term) — detailed in `DOC-PROD-005`.

### Job 2 — Know where I stand, in the moment

**When** I'm deciding what to eat next or how my day is going, **I want to** understand where I currently stand against my targets **so I can** make a real-time decision, not a retrospective one.

- **Current alternative:** End-of-day summary screens.
- **Why it fails:** By the time the summary appears, the decision it would have informed has already been made. This is a timing failure, not an information failure.
- **Persona relevance:** The Optimizer more acutely (real-time decisions around training/meal timing); The Driftless Improver less urgently but still present as a "how am I doing" check-in need.

### Job 3 — Tell me what to actually change

**When** I've been logging for a while, **I want to** receive specific, actionable guidance **so I can** act on my data instead of just looking at it.

- **Current alternative:** Generic macro/calorie targets set once at signup.
- **Why it fails:** Not personalized, doesn't account for the user's actual patterns or progress, and gives no concrete next action.
- **Persona relevance:** The Optimizer wants performance-specific guidance; The Driftless Improver wants gentler, lower-stakes guidance — per `DOC-PROD-002` §5, v1 design should resolve this in The Optimizer's favor.
- **Owning downstream feature area:** Adaptive Target, Insight (`DOC-GOV-002`).

### Job 4 — Remember so I don't have to re-explain

**When** I eat something I've eaten before, **I want to** have it recognized **so I can** skip re-describing it from scratch every time.

- **Current alternative:** Nothing in the category does this well — even apps with "recent foods" lists require active search/selection, not recognition.
- **Why it fails:** Every entry effectively starts from zero, which compounds Job 1's friction over time rather than reducing it.
- **Persona relevance:** The Optimizer especially, given their more repetitive food rotation (`DOC-PROD-002` §3.1) — this job is most satisfiable for this persona specifically, which is a supporting argument for the v1 focus decision in `DOC-PROD-002` §5.
- **Owning downstream feature area:** Meal Memory, Pattern Match (`DOC-GOV-002`).

### Job 5 — Reassure me I'm not failing

**When** I look at my data, **I want to** feel supported rather than judged **so I can** keep engaging with the app instead of avoiding it out of guilt.

- **Current alternative:** Nothing — most competitors induce guilt via red/over-target visual states, which is closer to an anti-alternative than a working one.
- **Why it fails:** Guilt-driven UX correlates with disengagement and, at the extreme, reinforcement of unhealthy patterns (per `DOC-PROD-001` §5.4 and `DOC-SAFETY-001`).
- **Persona relevance:** The Driftless Improver most acutely (`DOC-PROD-002` §4.3), but this is treated as binding for both personas — it is a constraint, not a persona-specific nice-to-have.
- **Note:** This job is easy to under-invest in because it doesn't map cleanly to a discrete "feature" — it's a retention and safety mechanism that shapes visual design and copy tone throughout, not a screen you can point to.

---

## 4. Job-to-thesis-principle mapping

| Job | Primary thesis principle it validates (`DOC-PROD-001` §5) |
|---|---|
| Job 1 — Log without the work | §5.1 (estimate, then refine) |
| Job 2 — Know where I stand, in the moment | §5.3 (confidence shown, not hidden) — real-time trust requires honest uncertainty |
| Job 3 — Tell me what to actually change | §5.2 (memory compounds) + adaptive targets |
| Job 4 — Remember so I don't have to re-explain | §5.2 (memory compounds) directly |
| Job 5 — Reassure me I'm not failing | §5.4 (no guilt-coded UI) |

If a future feature proposal in `DOC-PROD-005` cannot be traced to at least one job in this table, it should be treated as scope creep and questioned before inclusion.

---

## 5. Jobs explicitly not being served (for now)

Consistent with `DOC-PROD-001` §6 and the excluded personas in `DOC-PROD-002` §6:

- **"Help me understand micronutrient-level detail"** — not served; out of scope per thesis positioning.
- **"Help me follow a structured coaching program"** — not served; a Noom-style coaching job is explicitly a different product per `DOC-PROD-001` §1.3-equivalent non-goals.
- **"Give me clinically precise nutrition guidance for a medical condition"** — not served; excluded per `DOC-PROD-002` §6 and the accuracy-ceiling constraint in `DOC-PROD-001` §3.3.

---

## 6. Open Questions

1. These jobs are currently derived from founder reasoning and general category knowledge, not direct user interviews (same open question as `DOC-PROD-002` §7.1) — should be validated before `DOC-PROD-005` locks the MVP feature list against them.
2. Job 5 ("reassure me I'm not failing") is the hardest to measure — `DOC-PROD-007` (success metrics, not yet written) will need to define a proxy metric for this job, since it doesn't have a natural usage-based signal the way Jobs 1-4 do.

---

## 7. Change Log

| Version | Date | Change | Author |
|---|---|---|---|
| 1.0.0 | Initial draft | First formal JTBD document — five ranked jobs, current-alternative/failure analysis for each, mapping to thesis principles and personas, explicitly unserved jobs. | Claude (acting as founding CTO) |
