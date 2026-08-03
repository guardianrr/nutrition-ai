# /prompts

## Purpose
Agent-specific prompt libraries — system prompts, task templates, and standing instructions tuned for each AI tool this project uses.

## Scope
Prompts and agent configuration only. Never product or technical decisions themselves — a prompt should *point to* the relevant `/docs` documents, not restate their content (same duplication rule as `DOC-GOV-001` §10, applied to prompts).

## What belongs here
Per-agent subfolders, each holding that tool's system prompt(s) and any standing task templates specific to how that tool should operate in this repo.

## What does not belong here
- Product/technical content of any kind.
- One-off task instructions for a single piece of work — those belong in `/tasks` as a Work Claim, not as a permanent prompt file.

## Subfolders
- `/claude` — prompts for Claude-based agents (Claude Code, Cowork).
- `/devin` — prompts/configuration for Devin sessions.
- `/system` — shared, tool-agnostic system-level instructions (e.g., the core "read `AI_ONBOARDING.md` first" directive) that every agent-specific prompt should inherit from rather than restate.
