# 09-growth

## Purpose
Defines how the product acquires users, converts them to paying customers, and grows sustainably.

## Scope
Monetization model, acquisition/virality strategy, launch market strategy. Not product feature scope (`01-product`) or brand tone (`02-brand-design`), though this domain depends on both.

## What belongs here
Pricing tiers and free-tier mechanics, growth loop design, launch geography/language decisions.

## What does not belong here
- Feature prioritization reasoning (`01-product/DOC-PROD-005`) — this folder consumes that roadmap, doesn't redefine it.
- AI inference cost modeling itself (`06-ai/DOC-AI-006`) — this folder's monetization model depends on that data rather than re-deriving it.

## Related documents
`DOC-GROWTH-001` depends on `DOC-AI-006` specifically because per-user AI cost must be known before free-tier limits can be responsibly set.

## Primary AI agent usage
Growth/business-logic agents. `DOC-GROWTH-001` is currently blocked on real cost data — an agent should not fabricate placeholder numbers to unblock it artificially.
