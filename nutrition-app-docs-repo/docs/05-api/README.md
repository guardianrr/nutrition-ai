# 05-api

## Purpose
Defines the contracts between services and clients — how the mobile app, backend services, and AI layer talk to each other.

## Scope
API design principles and concrete endpoint/service contracts. Not implementation code.

## What belongs here
Protocol/versioning/error-handling/auth principles; the actual request/response contracts for capture, logging, insights, and conversation endpoints.

## What does not belong here
- Service implementation logic (that's code, lives outside `/docs` entirely once written).
- Data entity definitions (`04-data` — API contracts reference these, not redefine them).

## Related documents
`DOC-API-001` (principles) must be approved before `DOC-API-002` (contracts) is written, per its stated dependency.

## Primary AI agent usage
Any agent implementing a Service (`DOC-GOV-002` glossary term) must treat `DOC-API-002` as the binding contract — changing a contract without a version bump here is a breaking change and must be flagged, not silently made.
