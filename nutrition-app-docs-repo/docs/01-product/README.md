# 01-product

## Purpose
Defines *what* the product is and *why* it exists — vision, thesis, target users, jobs-to-be-done, competitive positioning, feature scope, non-goals, and success metrics.

## Scope
Product definition only. No visual design, no technical architecture, no code.

## What belongs here
Thesis, personas, JTBD, competitive analysis, the feature roadmap, non-goals, success metrics.

## What does not belong here
- Visual identity or tone of voice (`02-brand-design`).
- Anything technical — architecture, data models, AI methodology (`03-architecture`, `04-data`, `06-ai`).
- Pricing mechanics beyond the monetization *direction* stated in the thesis (`09-growth`).

## Related documents
`DOC-PROD-001` is the root of this domain — every other document here should trace back to it. See `DOC-000` for the full dependency graph.

## Primary AI agent usage
Product/UX-focused agents (e.g., Claude Design work, feature-scoping tasks). Any agent building a new feature should read `DOC-PROD-005` (feature roadmap) before writing a line of implementation.
