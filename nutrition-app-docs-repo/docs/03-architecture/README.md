# 03-architecture

## Purpose
Defines the technical shape of the system — components, technology choices, scalability approach, offline behavior, and observability.

## Scope
System-level architecture and infrastructure decisions. Not literal code, not database schema (conceptual data model lives in `04-data`), not API contracts (`05-api`).

## What belongs here
System architecture overview, technology stack decision (with trade-off analysis), scalability/performance budgets, offline/sync strategy, observability strategy, mobile platform strategy (native vs. cross-platform).

## What does not belong here
- Conceptual data entities (`04-data`).
- API endpoint contracts (`05-api`).
- AI model selection specifically — that's `06-ai`, even though it's technically an architecture decision, because it has its own dedicated domain given its centrality to the product thesis.

## Related documents
`DOC-ARCH-001` is the root of this domain.

## Primary AI agent usage
Backend/infra-focused agents (Claude Code, Devin). This is one of the highest-risk folders for silent drift across parallel agents — check Work Claims in `/tasks` before starting any architecture-level change.
