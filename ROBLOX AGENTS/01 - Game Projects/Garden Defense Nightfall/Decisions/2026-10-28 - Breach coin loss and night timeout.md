---
type: decision
scope: project
project: 'Garden Defense: Nightfall'
status: accepted
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, decision]
---
# Breach coin loss and night timeout

The user explicitly selected:
- Lose10% of current coins, rounded down, on a garden breach.
- If a wave remains uncleared after the provisional3-minute night, breach and reset that player's current run toDay1.

Pets, seeds, XP, unlocks and cleared HighestDay are retained. Other gardens continue independently. Apply the loss once per failed wave and request a save. Existing destroyed plants remain destroyed; surviving placements are retained.

Implemented/tested in [[01 - Game Projects/Garden Defense Nightfall/Personal timed survival and repairs 2026-10-28]]. Day/night/recovery lengths, role statistics and repair prices are configurable prototype tuning, not separate user-approved final balance.