---
type: decision
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, decision]
---
# Built in Tab leaderboard only

## Decision
Accepted direct user instruction on 2026-10-28: do not create a GUI for the leaderboard; use Roblox's built-in Tab leaderboard.

## Implementation and consequences
Only the engine CoreGui PlayerList is enabled. Server leaderstats exposes current Coins and persistent Highest Day, with Highest Day marked IsPrimary. Roblox provides the player-name display, Tab interaction and native ordering. There is no custom leaderboard ScreenGui, custom Tab binding, custom sorting module, or global/Friends leaderboard registration. The earlier custom implementation was removed from local source and saved Studio objects, and final client checks verified absence.

The GDD's suggested Highest Day/Coins tie-break is handled by Roblox's native player list behavior rather than custom GUI sorting. This explicit UI constraint governs future leaderboard work. Other gameplay HUDs/menus are outside the scope of this instruction.

## Related accepted requirements
Highest Day records successful clears and survives defeat/rejoin; reconnect starts a fresh Day 1 run. These rules remain unchanged. Studio test profiles are kept separate from live-game profiles.

## Links and supersession
Supersedes the intermediate custom leaderboard approach from this development session; that intermediate GUI was never published. Original GDD is preserved. [[01 - Game Projects/Garden Defense Nightfall/Permanent profiles and native Tab 2026-10-28]] · [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Cleared Highest Day and fresh rejoin run]] · [[01 - Game Projects/Garden Defense Nightfall/Project Overview]]
