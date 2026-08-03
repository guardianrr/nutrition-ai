# /templates

## Purpose
Reusable starting-point templates so every new document in this repository is structurally consistent from the moment it's created, without an author needing to re-derive the format from `DOC-GOV-001` each time.

## What belongs here
One template per document type: a new generic document, an ADR, a feature specification, an API specification, an architecture specification. Templates encode structure only — never product-specific content.

## What does not belong here
Populated/real documents — once a template is used to start a real document, the result belongs in its owning `/docs` domain folder, not here.

## Rule
If `DOC-GOV-001`'s document template (§4) changes, these templates must be updated in the same edit — they are downstream of that document, not an independent source of truth.
