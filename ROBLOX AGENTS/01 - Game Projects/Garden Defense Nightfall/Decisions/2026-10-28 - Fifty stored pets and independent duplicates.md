---
type: decision
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, decision]
---
# Fifty stored pets and independent duplicates

## Context and options
GDD section8 left storage and duplicate handling unresolved. The user was asked during the2026-10-28 chat to choose50 or100 stored pets with duplicates kept separately and individual XP.

## Decision
Accepted directly by the user on2026-10-28:50 stored pets; keep duplicate pets as separate records with their own XP. This complements the prior accepted two-equipped-pet prototype decision. Keep limits configurable for balancing.

## Consequences and verification
Every hatched pet needs a unique identity. Capacity must be checked before spending, and full storage must preserve coins. Two identical species/rarity records can coexist and level independently. The first session-only implementation enforces these rules;66 pet assertions include full storage/duplicate IDs/two-slot validation. Persistence is not yet implemented. Trading, breeding, fusion and deletion/selling are outside the current prototype.

## Supersession and links
Resolves previously open inventory semantics, without superseding a prior accepted storage rule. The proposed egg odds, stat tuning and release balance are not accepted final decisions by this note.
[[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Two equipped pets for prototype]] · [[01 - Game Projects/Garden Defense Nightfall/Pet eggs inventory and assistance 2026-10-28]] · [[01 - Game Projects/Garden Defense Nightfall/Project Overview]]
