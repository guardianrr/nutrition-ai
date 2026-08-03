# DOC-GOV-002 — Glossary

**Version:** 1.0.0
**Status:** Approved
**Owner:** Founding team
**Depends on:** `DOC-GOV-001`
**Referenced by:** All documents (every document that introduces or uses a defined term must reference this document rather than redefining it — see `DOC-GOV-001` §7 and §10)

---

## 1. Purpose

This is the single authoritative source of meaning for every load-bearing term used across the repository. Its job is to make sure that when `DOC-AI-002` says "confidence" and `DOC-UX-003` says "confidence," they mean the exact same thing — and that no future document silently invents a second word for a concept that already has a name.

**Rule, restated from `DOC-GOV-001` §10.2:** any document introducing a new term adds it to this glossary in the same edit that introduces it. This document is never "caught up later" — it grows in lockstep with the rest of the repo.

**Entry format:** every term below has exactly these six fields. No entry may skip a field — if "Related terms" or "Do not use instead" is genuinely empty, it's marked `None` rather than omitted, so a missing field always signals an incomplete entry, not an intentional gap.

---

## 2. Naming conventions (governing how terms are coined)

Before the entries themselves, the conventions that produced them:

1. **One noun phrase per concept, always used verbatim.** Not "the estimate," then later "the prediction," then later "the AI's guess" for the same thing. Pick one term at the moment a concept is first defined, and every document uses that exact phrase.
2. **Prefer domain-neutral, plain-English terms over cute product names**, at least in technical/spec documents. A marketing name (used in `DOC-BRAND-*` copy) is allowed to differ from the internal engineering term, but the mapping between them must be stated explicitly in this glossary, not left implicit.
3. **Verbs describe user actions; nouns describe system objects.** E.g., "Correction" (noun, a data object) vs. "to correct" (verb, the user action that produces it) — kept distinct so data-model docs and UX-flow docs can reference the right one.
4. **Avoid overloaded general-English words without qualification.** "Model" alone is ambiguous (ML model? data model? business model?) — always qualify: "AI Model," "Data Model," "Business Model."
5. **Abbreviations are spelled out on first use per document**, then may be abbreviated within that document, but the glossary entry itself always uses the full term as its canonical name.

---

## 3. Product Terminology

### Meal Log
- **Definition:** A single record of a user's eating event, created from a Capture and containing at minimum a timestamp, an Estimate, and its current Confidence Level.
- **Why it exists:** The atomic unit of the product's core loop — everything else (Insights, Adaptive Targets, Meal Memory) derives from a sequence of these.
- **Owner document:** `DOC-DATA-001`
- **Related terms:** Capture, Estimate, Correction
- **Do not use instead:** "Entry," "Log Entry," "Food Log" — all refer to the same object; use "Meal Log" only.

### Capture
- **Definition:** The user action of providing raw input (photo, voice, or text) that the system will turn into a Meal Log.
- **Why it exists:** Distinguishes the *input event* from the *resulting record* (the Meal Log) — necessary because one Capture can be corrected multiple times without a new Capture occurring.
- **Owner document:** `DOC-UX-001`
- **Related terms:** Meal Log, Capture Method
- **Do not use instead:** "Scan," "Snap" (marketing copy may use these; specs must not).

### Capture Method
- **Definition:** The specific input modality used for a Capture — one of: Photo, Voice, Text, or Pattern Match (see Meal Memory).
- **Why it exists:** Each method has distinct technical and UX handling; documents need a stable way to refer to "which kind."
- **Owner document:** `DOC-PROD-005`
- **Related terms:** Capture
- **Do not use instead:** None.

### Estimate
- **Definition:** The system's computed output for a Meal Log — the inferred food items, portions, and resulting nutritional values (calories, macros) — before or after user Correction.
- **Why it exists:** Separates "what the AI thinks" from "what's confirmed true," which matters because the product's trust mechanism (Confidence Level) depends on this distinction being explicit everywhere.
- **Owner document:** `DOC-AI-001`
- **Related terms:** Confidence Level, Correction
- **Do not use instead:** "Prediction," "Guess," "Reading" — "Estimate" is canonical in specs; "Guess" may appear only in user-facing copy per `DOC-BRAND-003`, never in technical documents.

### Correction
- **Definition:** A user-initiated edit to an Estimate — a data object recording what changed, from what value, to what value, and via what interaction (see Correction Flow).
- **Why it exists:** Corrections are not just UI events — they're a first-class data object that trains Meal Memory and measures Estimate quality (`DOC-AI-006`).
- **Owner document:** `DOC-DATA-001`
- **Related terms:** Estimate, Correction Flow, Meal Memory
- **Do not use instead:** "Edit," "Fix," "Adjustment" — all describe the same object; use "Correction."

### Correction Flow
- **Definition:** The specific UX interaction pattern (single-tap/swipe, per Product Spec §5.1) through which a user performs a Correction.
- **Why it exists:** Distinguishes the *data object* (Correction) from the *interaction design* that produces it (Correction Flow) — the two are owned by different documents (data vs. UX) and must not be conflated.
- **Owner document:** `DOC-UX-003`
- **Related terms:** Correction
- **Do not use instead:** None.

### Confidence Level
- **Definition:** A system-computed, user-visible signal indicating how certain the system is about a given Estimate, displayed per the scheme owned by `DOC-AI-002` (e.g., High / Medium / Low, or an equivalent scheme — exact scheme is `DOC-AI-002`'s authority, not restated here).
- **Why it exists:** The core trust mechanism of the product (Product Spec §5.3) — must be referenced identically by every document that touches Estimates.
- **Owner document:** `DOC-AI-002`
- **Related terms:** Estimate, Confidence Scoring Methodology
- **Do not use instead:** "Accuracy Score," "Certainty Rating" — pick one canonical term; "Confidence Level" is it.

### Meal Memory
- **Definition:** The system's longitudinal, per-user model of recurring meals, portions, and correction patterns, used to improve future Estimates and enable Pattern Match capture.
- **Why it exists:** The product's core differentiation mechanic (Product Spec §5.2) — needs a single stable name since it's referenced across AI, data, and product documents.
- **Owner document:** `DOC-AI-003`
- **Related terms:** Pattern Match, Personalization
- **Do not use instead:** "User Model," "Food History," "Learning Layer."

### Insight
- **Definition:** A system-generated, user-facing observation about the user's eating patterns over time (e.g., a trend, a comparison, a proactive nudge), distinct from a single Meal Log's Estimate.
- **Why it exists:** Separates "one meal's data" from "synthesized understanding across meals" — the latter is what makes the product a "companion" rather than a "logger" (Product Spec §5.5, §6.3).
- **Owner document:** `DOC-PROD-005`
- **Related terms:** Adaptive Target, Proactive Nudge
- **Do not use instead:** "Tip," "Suggestion" (reserve those for the Conversational Assistant's free-form responses, not system-generated Insights).

### Proactive Nudge
- **Definition:** An Insight delivered to the user without them having opened the app to ask for it (e.g., a push notification).
- **Why it exists:** A subtype of Insight with distinct governance (frequency/tone rules, Product Spec §6.3 risk) — needs to be distinguishable from Insights the user actively requests.
- **Owner document:** `DOC-UX-004`
- **Related terms:** Insight, Notification
- **Do not use instead:** "Alert" (implies urgency/error, wrong connotation for this product's tone per `DOC-BRAND-003`).

### Adaptive Target
- **Definition:** A calorie/macro goal that changes over time based on observed outcomes, as opposed to a static goal set once at onboarding.
- **Why it exists:** Core differentiator (Product Spec §6.4) requiring its own algorithm spec (`DOC-AI-005`) and safety guardrails (`DOC-SAFETY-001`).
- **Owner document:** `DOC-AI-005`
- **Related terms:** Target Floor, Target Ceiling
- **Do not use instead:** "Goal" alone (too generic — "Target" is the canonical noun; "Goal" may be used in user-facing copy only).

### Target Floor / Target Ceiling
- **Definition:** The hard minimum/maximum bounds an Adaptive Target is never allowed to move beyond, regardless of computed suggestion — a safety constraint, not a UX preference.
- **Why it exists:** Directly implements the Product Spec §9.3 / `DOC-SAFETY-001` requirement that adaptive targets cannot drift into unsafe deficit ranges.
- **Owner document:** `DOC-SAFETY-001`
- **Related terms:** Adaptive Target
- **Do not use instead:** "Limit" (too vague — always specify Floor or Ceiling).

### Conversational Assistant
- **Definition:** The chat-based interface allowing free-form user queries and system responses about nutrition, meals, and targets — distinct from the passive logging surfaces.
- **Why it exists:** A named, scoped system component (Product Spec §5.5, §6) with its own behavior spec (`DOC-AI-004`).
- **Owner document:** `DOC-AI-004`
- **Related terms:** Insight
- **Do not use instead:** "Chatbot" (undersells the product positioning per `DOC-BRAND-001`), "AI Coach" (implies a coaching program, which is an explicit non-goal per Product Spec §1.3).

---

## 4. Nutrition Terminology

### Macro (Macronutrient)
- **Definition:** Protein, carbohydrate, or fat — the three nutrient categories the product tracks by default at launch.
- **Why it exists:** Standard nutrition-science term; defined here only to confirm scope (product explicitly excludes deep micronutrient tracking per Product Spec §13).
- **Owner document:** `DOC-PROD-001`
- **Related terms:** Micronutrient (explicitly out of scope)
- **Do not use instead:** None — this is standard terminology, not a coined term.

### Portion
- **Definition:** The quantity of a given food item within a Meal Log, expressed in a unit determined by `DOC-AI-001`'s Estimate methodology (weight, volume, or count-based, depending on food type).
- **Why it exists:** Distinguishes "what food" from "how much," since these are estimated with different techniques and have different Correction UX.
- **Owner document:** `DOC-AI-001`
- **Related terms:** Estimate
- **Do not use instead:** "Serving" (implies a standardized reference serving size, which is not what this term means here — a Portion is the specific estimated quantity, not a standard unit).

### Adherence
- **Definition:** The degree to which a user's actual logged intake matches their current Adaptive Target over a given period.
- **Why it exists:** Needed as a defined analytics concept because it's an input to both Insights and the Adaptive Target algorithm itself.
- **Owner document:** `DOC-AI-005`
- **Related terms:** Adaptive Target
- **Do not use instead:** "Compliance" (carries clinical/punitive connotation, conflicts with `DOC-SAFETY-001`'s no-guilt-UI constraint).

---

## 5. AI/ML Terminology

### AI Model
- **Definition:** A specific trained system (vision, language, or multimodal) used to perform inference — always qualified as "AI Model" in specs to distinguish from "Data Model" or "Business Model."
- **Why it exists:** Disambiguation per Naming Convention #4 above.
- **Owner document:** `DOC-AI-001`
- **Related terms:** Data Model
- **Do not use instead:** Bare "Model" in any cross-domain document.

### Inference
- **Definition:** The runtime process of an AI Model producing an output (an Estimate, a Conversational Assistant response, an Insight) from a given input.
- **Why it exists:** Standard ML term, defined here to anchor cost/performance discussions (`DOC-ARCH-003`, `DOC-GROWTH-001`) to a single word rather than "processing," "computing," "running the AI," etc.
- **Owner document:** `DOC-AI-001`
- **Related terms:** AI Model
- **Do not use instead:** "Processing" (too generic in technical docs).

### Confidence Scoring Methodology
- **Definition:** The underlying logic and thresholds that produce a Confidence Level for a given Estimate.
- **Why it exists:** Separates the *algorithm* (owned by AI/ML) from the *display of its output* (owned by UX) — see the Confidence Level entry.
- **Owner document:** `DOC-AI-002`
- **Related terms:** Confidence Level
- **Do not use instead:** None.

### Personalization
- **Definition:** Any system behavior that adapts specifically to an individual user's historical data, as opposed to population-level defaults.
- **Why it exists:** An umbrella term used across Meal Memory, Adaptive Targets, and Insights — defined here so it isn't redefined narrowly in just one of those documents.
- **Owner document:** `DOC-AI-003`
- **Related terms:** Meal Memory, Adaptive Target
- **Do not use instead:** None.

### Pattern Match
- **Definition:** A Capture Method where the system recognizes a new Capture as likely matching a previously logged Meal Log (via Meal Memory) and offers a one-tap re-log instead of running full Inference.
- **Why it exists:** A specific, named subtype of capture with distinct technical handling (retrieval, not fresh inference) and distinct UX (confirmation, not review).
- **Owner document:** `DOC-AI-003`
- **Related terms:** Capture Method, Meal Memory
- **Do not use instead:** "Repeat Meal," "Quick Log" (marketing/UI labels may use these; specs use "Pattern Match").

### Eval / Evaluation Benchmark
- **Definition:** A defined test set and scoring methodology used to measure AI Model output quality before and after deployment.
- **Why it exists:** Needed to distinguish from general-English "evaluation" and to anchor `DOC-AI-006`'s quality-gate process.
- **Owner document:** `DOC-AI-006`
- **Related terms:** Confidence Scoring Methodology
- **Do not use instead:** "Testing" (reserve for engineering QA of non-AI code, per Engineering Terminology below).

---

## 6. Engineering Terminology

### Service
- **Definition:** A deployable backend component with a defined responsibility boundary and API contract (per `DOC-API-001`), as opposed to a shared library or client-side module.
- **Why it exists:** Anchors architecture documents (`DOC-ARCH-*`) to a consistent unit of decomposition.
- **Owner document:** `DOC-ARCH-001`
- **Related terms:** API Contract
- **Do not use instead:** "Microservice" (do not presuppose the granularity of decomposition before `DOC-ARCH-002` decides it).

### API Contract
- **Definition:** The formal, versioned specification of a Service's inputs, outputs, and error behavior, as defined in `DOC-API-002`.
- **Why it exists:** Distinguishes the *agreed interface* from the *implementation* behind it — implementation may change without an API Contract change, and vice versa is not allowed without a version bump.
- **Owner document:** `DOC-API-001`
- **Related terms:** Service
- **Do not use instead:** "Endpoint" (a narrower term — one API Contract may define multiple endpoints).

### Testing
- **Definition:** Verification of non-AI code correctness (unit, integration, end-to-end) — kept distinct from Eval, which measures AI Model output quality, not code correctness.
- **Why it exists:** Prevents the common confusion of treating AI quality measurement and software testing as the same discipline with the same tooling.
- **Owner document:** *(Testing strategy document not yet indexed — see §7 Missing Terms)*
- **Related terms:** Eval / Evaluation Benchmark
- **Do not use instead:** "QA" alone without qualifying which kind.

---

## 7. Database / Data Terminology

### Data Model
- **Definition:** The conceptual definition of entities, attributes, and relationships (e.g., User, Meal Log, Correction) independent of any specific database technology or schema syntax.
- **Why it exists:** Disambiguation per Naming Convention #4; also enforces `DOC-000`'s explicit scoping rule that conceptual data modeling (`DOC-DATA-001`) is separate from literal database schema/DDL (not yet indexed as its own document — see §7 Missing Terms below... *not to be confused with this section 7*).
- **Owner document:** `DOC-DATA-001`
- **Related terms:** AI Model, Entity
- **Do not use instead:** Bare "Model," "Schema" (Schema implies a specific database technology's implementation, which `DOC-DATA-001` explicitly does not cover).

### Entity
- **Definition:** A single conceptual "thing" within the Data Model (e.g., User, Meal Log, Correction, Insight) with its own identity and attributes.
- **Why it exists:** Standard data-modeling term, defined here to confirm it refers to the conceptual layer, not a database table.
- **Owner document:** `DOC-DATA-001`
- **Related terms:** Data Model
- **Do not use instead:** "Table," "Record" (implementation-layer terms, out of scope for `DOC-DATA-001`).

### Retention Window
- **Definition:** The defined length of time a given category of user data is stored before deletion or anonymization, per `DOC-DATA-002`.
- **Why it exists:** A specific, auditable term needed for privacy/compliance documents (`DOC-LEGAL-002`) to reference precisely.
- **Owner document:** `DOC-DATA-002`
- **Related terms:** None
- **Do not use instead:** "Storage Period" (use "Retention Window" consistently).

---

## 8. UX Terminology

### Flow
- **Definition:** A defined, ordered sequence of screens/interactions accomplishing one user goal (e.g., "Photo Capture Flow," "Onboarding Flow").
- **Why it exists:** Standard UX term, anchored here so "Flow" is always used for a full sequence, not a single screen.
- **Owner document:** `DOC-UX-001`
- **Related terms:** Screen
- **Do not use instead:** "Journey" (reserve "Journey" for cross-session, longer-arc product narratives if that term is needed later — not yet defined; see §7 Missing Terms).

### Screen
- **Definition:** A single distinct view/state within a Flow.
- **Why it exists:** The atomic unit of Flow documentation.
- **Owner document:** `DOC-UX-001`
- **Related terms:** Flow
- **Do not use instead:** "Page" (implies web-document semantics not applicable to a mobile app).

### Empty State
- **Definition:** The screen/UX shown when a Flow or section has no data yet (e.g., a new user's Insight tab before any Meal Logs exist).
- **Why it exists:** Standard UX term; called out explicitly because the product's no-guilt-UI principle (`DOC-SAFETY-001`) applies to Empty States too (they must not read as "you haven't done anything yet" shaming).
- **Owner document:** `DOC-UX-001`
- **Related terms:** None
- **Do not use instead:** None.

---

## 9. Analytics Terminology

### North Star Metric
- **Definition:** The single primary metric the product optimizes for above all others, as defined in `DOC-PROD-007`.
- **Why it exists:** Needs to be a stable, singular reference — not redefined or restated differently across growth/product documents.
- **Owner document:** `DOC-PROD-007`
- **Related terms:** Retention, Activation
- **Do not use instead:** "Key Metric," "Primary KPI" — reserve "North Star Metric" for the one specific metric `DOC-PROD-007` names; other important metrics are "Supporting Metrics," not competing North Stars.

### Retention
- **Definition:** The percentage of users still actively using the product N days/weeks after a defined starting event (typically signup), per the specific measurement windows defined in `DOC-PROD-007`.
- **Why it exists:** Standard term, anchored here to prevent ambiguity about which starting event and which window a bare "retention" claim refers to in any given document.
- **Owner document:** `DOC-PROD-007`
- **Related terms:** North Star Metric, Activation
- **Do not use instead:** "Stickiness" (informal synonym — avoid in specs).

### Activation
- **Definition:** The point at which a new user has experienced the core product value for the first time (exact defining event TBD — see `DOC-PROD-007`), distinct from mere signup.
- **Why it exists:** Standard growth-analytics term; the exact triggering event is a Missing Term / open decision (see §10) but the word itself is reserved now to prevent competing definitions later.
- **Owner document:** `DOC-PROD-007`
- **Related terms:** Retention
- **Do not use instead:** "Onboarding Completion" (a narrower, UI-specific event that may or may not be the same as Activation — do not treat as synonymous until `DOC-PROD-007` confirms).

### Conversion
- **Definition:** A user moving from the Free tier to a paying subscription tier, per `DOC-GROWTH-001`.
- **Why it exists:** Standard monetization term, scoped explicitly to the free→paid transition (not to be conflated with Activation).
- **Owner document:** `DOC-GROWTH-001`
- **Related terms:** Activation
- **Do not use instead:** None.

---

## 10. Missing Terms

Terms that are clearly going to be needed but don't have an owning document yet, so they are **reserved here** (name locked) without a full definition, to prevent a future document from coining a competing synonym:

| Reserved term | Expected owner (once written) | Why it's not fully defined yet |
|---|---|---|
| Journey | Not yet indexed | Needs a decision on whether cross-session narrative arcs are a distinct concept from Flow, or the same thing at a different scale |
| Schema | Future `DOC-DATA-00X` (literal DB schema doc, not yet in `DOC-000`) | `DOC-DATA-001` is conceptual only per its scope; literal schema doc doesn't exist yet |
| Session | Future `DOC-DATA-001` revision or `DOC-PROD-007` | Needs a precise definition (time-boxed app usage window) before Analytics terms like Retention can be measured unambiguously |
| Streak | Intentionally unresolved | Product Spec §9.3 prohibits streak mechanics tied to under-eating, but does not resolve whether *any* streak concept (e.g., "days logged") is allowed at all — needs a `DOC-SAFETY-001` ruling before this term is either defined or formally banned |
| Household / Family Account | Future, if `DOC-PROD-006`-adjacent multi-user scope is ever approved | Currently a non-goal (Product Spec §7.4); term reserved but undefined until that scope decision changes |

## 11. Future Glossary Additions

Categories of terms not yet populated because their owning documents don't exist yet — flagged so future authors know to add here, not invent elsewhere:

- **Security/Privacy terms** (e.g., precise definitions of "Encryption at Rest," "Access Control," specific to this product's data sensitivity) — will populate alongside `DOC-SECURITY-001`.
- **Legal/Compliance terms** (e.g., precise scope of "Wellness Tool" as a regulatory category) — will populate alongside `DOC-LEGAL-001`.
- **Platform-specific terms** (iOS/Android-specific UI vocabulary) — will populate alongside `DOC-PLAT-002`/`DOC-PLAT-003`, and only if they need cross-document consistency; purely platform-internal jargon doesn't need a glossary entry.
- **API-specific terms** (e.g., precise definitions of request/response conventions) — will populate alongside `DOC-API-001`.

---

## 12. Change Log

| Version | Date | Change | Author |
|---|---|---|---|
| 1.0.0 | Initial draft | First complete glossary covering product, nutrition, AI/ML, engineering, database, UX, and analytics terminology, plus reserved-but-undefined terms. | Claude (acting as founding CTO) |
| 1.0.0 | Approved | Founder sign-off. Status moved from Pending Approval to Approved; no content changes. | Founder |
