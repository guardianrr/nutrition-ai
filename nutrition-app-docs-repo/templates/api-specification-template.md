# [DOC-ID] — [Service/Contract Name] API Specification

**Version:** 0.1.0
**Status:** Drafting
**Owner:** [team or role]
**Depends on:** `DOC-API-001` (design principles must be Approved before a contract is written), `DOC-DATA-001`, [other relevant DOC-IDs]
**Referenced by:** [populated as implementing agents build against this]

---

## 1. Purpose

[What this Service or contract is responsible for, in one paragraph. State its boundary explicitly — what it does NOT own is as important as what it does.]

## 2. Conventions

[State only what's specific to this contract — protocol, auth pattern, versioning, and error-handling conventions are owned by `DOC-API-001` and should be referenced, not restated, per `DOC-GOV-001` §7.1.]

## 3. Data Entities Referenced

| Entity | Owning document |
|---|---|
| [Entity name] | `DOC-DATA-001` |

[Never redefine an entity's shape here — reference `DOC-DATA-001`. If this contract needs a field that entity doesn't have, that's a gap to flag in `DOC-DATA-001`, not a local addition.]

## 4. Endpoints / Operations

### [Operation name]

| Field | Detail |
|---|---|
| Purpose | |
| Request shape | |
| Response shape | |
| Error conditions | |
| Auth requirement | |

[Repeat per operation. Use a Mermaid `sequenceDiagram` for any operation involving multiple actors — e.g., client → this service → AI Model → response.]

## 5. Rate Limits / Performance Expectations

[Reference `DOC-ARCH-003` for general performance budgets; state only what's specific to this contract.]

## 6. Versioning and Breaking Changes

[How this specific contract signals a breaking change to consumers — should be consistent with, not a reinvention of, `DOC-API-001`'s versioning strategy.]

## 7. Open Questions

## 8. Change Log

| Version | Date | Change | Author |
|---|---|---|---|
| 0.1.0 | | Initial draft. | |
