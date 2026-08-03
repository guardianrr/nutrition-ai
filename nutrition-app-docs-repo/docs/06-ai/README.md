# 06-ai

## Purpose
Defines the AI/ML core of the product — model selection, confidence scoring, personalization (Meal Memory), conversational assistant behavior, adaptive targets, and evaluation methodology.

## Scope
AI strategy and methodology. Not prompt-by-prompt implementation, not model training code.

## What belongs here
Model selection and vendor evaluation, confidence scoring methodology, Meal Memory/personalization design, conversation design and guardrails, the adaptive-targets algorithm, and evaluation/quality benchmarks.

## What does not belong here
- How confidence is *displayed* to the user (`02-brand-design/DOC-UX-003`) — this folder owns the scoring logic, UX owns the presentation.
- Safety constraints on adaptive targets (Target Floor/Ceiling) are *referenced* from `08-security/DOC-SAFETY-001`, not redefined here.

## Related documents
`DOC-AI-001` is the root of this domain and the single highest-risk document in the whole repository — it resolves open questions that block `03-architecture`, `04-data`, and `09-growth`.

## Primary AI agent usage
AI/ML-focused agents. Given the accuracy-ceiling constraint established in `DOC-PROD-001` §3.3, any agent working here should treat overconfident precision claims as a thesis violation, not a quality improvement.
