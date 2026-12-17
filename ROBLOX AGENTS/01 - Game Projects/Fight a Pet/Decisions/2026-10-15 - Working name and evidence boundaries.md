---
type: decision
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# 2026-10-15 - Working name and evidence boundaries

## Status and authority
**Accepted** — explicit user instructions in this conversation on 2026-10-15.

## Context
The original GDD and local specifications use Fight For Pet. The local directory is fight a pet; a separate neighboring fight for pet development directory exists. The user selected Fight a Pet as the working name and identified it as an existing game published for testing.

## Decision
Use **Fight a Pet** as the vault project identity. Preserve original titles, filenames and the experience name. Do not merge the neighboring project's knowledge without separate authorization.

Maintain three evidence categories: Documented Design Intent, Locally Observed Implementation, and Runtime or Published-Build Verification. Verified requires direct test evidence within its actual scope. Saved results are historical artifacts, not fresh verification by this ingestion.

## Rationale and consequences
These boundaries preserve lineage and prevent design, local code and published behavior from being conflated. The vault does not automatically synchronize Roblox. No game files, live settings or production data were changed.

## Affected documentation
[[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Game Design Document|Game Design Document]] · [[01 - Game Projects/Fight a Pet/Current Development State|Current Development State]] · [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]] · [[01 - Game Projects/Fight a Pet/Technical Decisions|Technical Decisions]].

No existing decision is superseded. Balancing and mechanics conflicts remain unresolved.
