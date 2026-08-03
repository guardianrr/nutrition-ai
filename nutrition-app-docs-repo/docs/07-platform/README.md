# 07-platform

## Purpose
Platform-specific implementation specifications, once the platform strategy (native vs. cross-platform) is decided.

## Scope
iOS and Android implementation detail. Not the strategy decision itself (`03-architecture/DOC-ARCH-006`).

## What belongs here
`DOC-IOS-001` and `DOC-AND-001` — concrete, platform-specific implementation specs, populated once `DOC-ARCH-006` is approved.

## What does not belong here
- The native-vs-cross-platform decision itself — that's an architecture decision (`03-architecture/DOC-ARCH-006`), not a platform-implementation detail.
- Shared UX flows — those live in `02-brand-design` and are referenced, not duplicated, here.

## Related documents
Both documents in this folder depend on `DOC-ARCH-006`, `DOC-UX-001`, and `DOC-API-002` — none of which are written yet, which is why both files here are currently placeholders.

## Primary AI agent usage
Platform-specific coding agents (Claude Code with Xcode/Android Studio context, Devin). Should not be assigned work here until `DOC-ARCH-006` is `Approved`.
