# 08-security

## Purpose
Defines the security architecture and the trust/safety constraints that bound every other domain's design choices.

## Scope
Security engineering and ethical/safety product constraints. Legal interpretation of these constraints lives in `11-legal-compliance`.

## What belongs here
Authentication/authorization/encryption/threat model (`DOC-SECURITY-001`); the binding trust-and-safety constraints — disordered-eating safeguards, no-guilt-UI enforcement, wellness-not-medical-device product boundary (`DOC-SAFETY-001`).

## What does not belong here
- The legal/regulatory *classification* itself (`11-legal-compliance/DOC-LEGAL-001`) — this folder states the product constraint; legal confirms its regulatory standing.
- Data retention specifics (owned by `04-data/DOC-DATA-002`, though it depends on `DOC-SECURITY-001`).

## Related documents
`DOC-SAFETY-001` gates work in `02-brand-design`, `06-ai`, and `09-growth` — per `DOC-GOV-001`'s sequencing note, treat it as effectively higher-priority than its folder position suggests.

## Primary AI agent usage
Every agent touching onboarding, adaptive targets, or notifications must read `DOC-SAFETY-001` first, regardless of which domain folder their primary task lives in.
