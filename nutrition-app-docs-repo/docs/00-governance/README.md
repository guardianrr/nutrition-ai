# 00-governance

## Purpose
The constitution of the documentation repository. Defines how every other document in this repo is structured, named, versioned, approved, and cross-referenced.

## Scope
Meta-documentation only — rules *about* documents, never product, technical, or business content itself.

## What belongs here
- `DOC-000` — the master documentation index (roadmap of every document in the repo).
- `DOC-GOV-*` — governance documents: naming/versioning/template rules, the glossary, the AI agent collaboration protocol.

## What does not belong here
- Any document describing the product, architecture, or business (those live in their own numbered domain folder).
- Decisions about a specific feature or technical choice (those are ADRs — `docs/99-decisions`).

## Related documents
`DOC-000`, `DOC-GOV-001`, `DOC-GOV-002`, `DOC-GOV-003` — all mutually referencing; this is the only folder where every file references every other file in the same folder.

## Primary AI agent usage
**Every agent, every session, first.** Per `AI_ONBOARDING.md`, no agent should read a second document before reading `DOC-GOV-001` and `DOC-GOV-002` from this folder.
