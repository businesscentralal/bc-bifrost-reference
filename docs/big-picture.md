# Bifröst reference implementation: big picture for story writers

> Draft 05.12.2026. Read with the portfolio page kept in the private support repository. Lines marked
> `UNVERIFIED (from architect memory, <date>)` were not found in this repo's `AGENTS.md` or `README.md` on 05.12.2026.
> This repo has no `.claude/CLAUDE.md`.

## Purpose
Teaching repository for partners: Business Central extensions that show how to build on Bifrost Foundation
(boilerplate, a reference app, playbooks, legacy app adaptation). "Message types are your app's public API" (README).

## In scope
- Examples of the message-type pattern (enum value + one codeunit, contract chapters, isolated writes), tests,
  playbook examples, partner guides (`ADAPTING.md`, `BUILDING.md`, `INTEGRATING.md`).

## Out of scope
- Product features, customer or internal implementation code.
- Anything that only works with unpublished Foundation behaviour.

## Neighbours and ownership
- Follows Foundation's public surface; README pins the Foundation version it teaches (28.0.2 at the time of writing).
- Public: never name unpublished apps or internal mechanism (help/IP boundary). UNVERIFIED (from architect memory, 16.09.2026).

## Standing design rules
| Rule | Date | Source |
|---|---|---|
| Freeze lifted; normal work allowed (PR #5 stays manual-only for Gunnar) | 23.10.2026 | UNVERIFIED (memory no-agent-work-unreleased-apps) |
| Examples follow the three-part name rule (reference#4 renames) | 16.10.2026 | UNVERIFIED (memory) |
| Examples show only public Foundation objects | – | README (verified in spirit: "headless inside, message types outside") |

## Current direction and sequencing
- Keep the taught Foundation version current when Foundation adds public extension points used in the examples.

## A story here must always state
1. Which pattern the example teaches and the Foundation version it requires.
2. That it uses only public Foundation objects.
3. Which guide text changes with it.
