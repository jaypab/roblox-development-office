---
type: decision
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, decision]
---
# Two equipped pets for prototype

## Context and options
GDD section8 proposed2–3 equipped pets for testing without a final value. During the2026-10-28 chat, the user was asked to select2 or3 for the first pet prototype, with a configurable balancing limit.

## Decision
Accepted directly by the user on2026-10-28:2 equipped pets for the first prototype. Keep the limit configurable. This does not claim final release balance or determine pet storage, duplicate handling or egg probabilities.

## Consequences and implementation
Server equip validation and pet AI must enforce the configured two-pet limit. UI should show occupied/available slots. Pet ownership/targets must remain garden-specific. No pets are implemented at the time of this decision; following implementation and tests are required.

## Supersession and links
Resolves the prototype choice from the GDD candidate range; does not supersede a prior accepted limit. Original GDD DOCX is retained.
[[01 - Game Projects/Garden Defense Nightfall/Project Overview]] · [[01 - Game Projects/Garden Defense Nightfall/Seed farming and Peashooters 2026-10-28]]
