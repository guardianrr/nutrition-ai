# /tasks

## Purpose
Home for Work Claims — the coordination mechanism defined in `DOC-GOV-003` §4 that lets multiple AI agents avoid claiming overlapping implementation work without needing to communicate directly.

## What belongs here
One file per active unit of implementation work, following the Work Claim format in `DOC-GOV-003` §4.1. Ephemeral by design — deleted once the work merges, not archived.

## What does not belong here
- Permanent decisions (those are ADRs, in `docs/99-decisions`).
- Product/technical specifications of any kind.

## Rule
Before starting non-trivial implementation work, an agent checks this folder for scope overlap with existing Active claims before creating its own, per `DOC-GOV-003` §4.2.

## Status
Not yet populated — reserved for when implementation begins.
