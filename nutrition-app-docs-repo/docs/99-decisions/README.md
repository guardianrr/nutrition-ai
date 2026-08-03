# 99-decisions

## Purpose
Home for Architecture/Product Decision Records (ADRs) — the permanent record of hard-to-reverse or non-obvious decisions, per `DOC-GOV-001` §11.

## Scope
Decision records only. Never product specs, technical specs, or anything a feature/architecture document should own instead.

## What belongs here
One file per significant decision, named `DOC-DEC-[NNN]-[slug].md`, following the ADR template in `/templates/adr-template.md`. Never edited after `Accepted` — superseding decisions get a new file.

## What does not belong here
- Ongoing implementation coordination between agents — that's a Work Claim, which lives in `/tasks`, not here.
- Anything reversible or obvious enough not to need a permanent record (per `DOC-GOV-001` §11.1).

## Related documents
Every ADR should reference the document(s) whose scope it decided something within.

## Primary AI agent usage
Any agent facing a hard-to-reverse or non-obvious implementation decision should propose an ADR here (as `Proposed` status) rather than deciding silently and moving on. Only a human moves an ADR to `Accepted`.
