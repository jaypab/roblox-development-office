---
type: system
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# Core Gameplay Loop

## Evidence classification
| Category | Baseline |
| --- | --- |
| Documented Design Intent | Planned — requirements below, not proof of completion |
| Locally Observed Implementation | Implemented — Unverified for the source-visible subset below |
| Runtime or Published-Build Verification | Pending; no fresh runtime or published session in this ingestion |

## Purpose and design rules
GDD P6–8: prepare a mount and Garden, push, collect, extract, then hatch/mutate/Index/rebirth. Push-your-luck loss applies to carried unhatched eggs.

## Locally observed behavior and scope
ServerMain connects hatch, equip, Garden, gate entry, stage progression, extraction and death handlers. RunSessionManager uses Loading, Fighting, Cleared, Extracting and Dead-related lifecycle checks. Mutation, Index, rebirth and retention are not part of this observed end-to-end loop.

## Source evidence and dependencies
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ServerMain.server.luau|src/ServerMain.server.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/RunSessionManager.luau|src/RunSessionManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ClientMain.client.luau|src/ClientMain.client.luau]]

Dependencies: [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment|Pet Inventory and Equipment]] · [[01 - Game Projects/Fight a Pet/Systems/Pet Riding and Combat|Pet Riding and Combat]] · [[01 - Game Projects/Fight a Pet/Systems/Dungeon Stages and Enemies|Dungeon Stages and Enemies]] · [[01 - Game Projects/Fight a Pet/Systems/Egg Collection and Extraction|Egg Collection and Extraction]] · [[01 - Game Projects/Fight a Pet/Systems/Safezone and Garden|Safezone and Garden]]

## Saved tests and limitations
Historical seven-stage automated traversal completed in 71.48 seconds with Epic Chupacabra (405 HP, 48 damage); the harness references the old X-axis model and does not verify current infinite traversal.
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/continuous-traversal-results.json|tests/continuous-traversal-results.json]]

These are historical local artifacts, not tests executed by this assistant in this task. Full procedures and provenance limits: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## Open questions and acceptance needs
Confirm authoritative local/published revision; re-test the current complete loop. A staged migration from older geometry is source-visible but not runtime-observed this session.

Back: [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] · [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]
