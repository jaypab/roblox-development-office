---
type: decision
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# Larger arena and faster animated running

## Context and problem
During authorized prototype development, the user requested a larger arena like a real stadium and faster running with animation. Source is the user's message in this chat on 30 October 2026.

## Decision
Accepted by the user: enlarge the arena, increase running speed and provide a run animation. Preserve the existing soccer rules and chosen-style presentation.

## Rationale and limits
The user wants a more convincing arena scale and faster movement. Exact pitch dimensions, running speed and animation cadence were not specified. The implemented 300 x 176 stud pitch and 32-stud/second run are adjustable prototype choices, not final balance approval.

## Consequences
Build 0.1.1 adds four covered six-row stands, audience, floodlights and scoreboards. The current avatar's installed run animation is reused with speed-adjusted playback. Multiplayer balance and device performance still need testing.

## Affected documentation
[[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]] · [[01 - Game Projects/ANIME SOCCER/MAP CONCEPT]] · [[01 - Game Projects/ANIME SOCCER/GAMEPLAY MECHANICS]] · [[01 - Game Projects/ANIME SOCCER/PROTOTYPE IMPLEMENTATION]] · [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-30 - Playable prototype larger stadium and animated running]].

## Supersession
This refines the earlier functional blockout direction; it does not supersede four-minute regulation, the confirmed controls, cosmetic sword fairness or the core-first milestone.
