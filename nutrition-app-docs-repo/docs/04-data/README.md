# 04-data

## Purpose
Defines the conceptual shape of the product's data — entities, relationships, and data governance — independent of any specific database technology.

## Scope
Conceptual data modeling and data policy only. No SQL, no ORM code, no literal schema/DDL.

## What belongs here
Core entity definitions (User, Meal Log, Correction, Insight, etc.) and their relationships; data retention windows and usage policy (what's used for global model training vs. kept per-user).

## What does not belong here
- Literal database schema (a future, not-yet-indexed document — see `DOC-GOV-002` §10 Missing Terms — "Schema").
- API-level request/response shapes (`05-api`).

## Related documents
`DOC-DATA-001` depends on `DOC-AI-003` (Meal Memory) since personalization requirements shape what the data model needs to support.

## Primary AI agent usage
Backend/data-focused agents. Any agent implementing a database schema must treat `DOC-DATA-001` as the conceptual source of truth and should flag (not silently resolve) any place the concept doesn't map cleanly to a concrete schema decision.
