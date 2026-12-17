---
type: session
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, combat]
---
# Garden Defense Nightfall combat prototype

Date: 2026-10-28 (Asia/Manila). Target: Garden Defense: Nightfall, PlaceId 138821549351596 / GameId 10773424514.

## Implemented increment

Phase 2 adds a manually started, session-only Walker defense prototype to the existing eight-garden blockout. Hold E at the owned garden core to start a test night. Equip NightfallBat and click/tap to swing. The temporary HUD displays the player's garden, current day, phase, core integrity and enemy count.

Every enemy belongs to a plot, owner and wave generation. Each garden owns its own enemy list, session day, phase, integrity and recovery. Clearing a garden's enemies advances only its day. Core failure destroys only its own wave, resets that garden to Day 1, restores its test integrity and provides eight seconds of prototype recovery. Disconnect cleans that player's enemies before releasing the plot. This is not the final repair/economy design; no resource loss or account transaction occurs.

Melee requests contain no target, damage or reward values. The server checks a living character, equipped server-provided weapon, plot ownership, active wave, lane bounds, cooldown, range, facing and unobstructed line of sight, then selects one eligible enemy. The core prompt also validates ownership, living state and distance on the server. No player-versus-player damage exists.

Walkers use server-driven kinematic movement with PathfindingService waypoints checked against their assigned garden bounds. Collidable obstacles block motion and cause replanning. Player characters are excluded from movement obstruction so idle players cannot permanently body-block the wave. Walkers currently attack the core, not players, plants or pets. A red torso and Attacking attribute provide a 0.7-second attack warning.

Prototype parameters, not final balancing: 2 initial Walkers, cap 6 per garden, 40 base health, 20 melee damage, 8-stud melee range, 0.65-second cooldown, speed 6, core damage 5, 1.5-second attack interval after the windup, eight-second recovery. Day-based scaling is bounded. AI ticks at roughly 10Hz; at most two path jobs are pending per service instance, with four-second per-enemy retry intervals. This has not been load-profiled with eight connected clients.

## Files and Studio locations

- src/CombatService.luau → ServerScriptService.CombatService.
- src/NightfallServer.server.luau → ServerScriptService.NightfallServer, now wires combat, owner prompts, remote swings and cleanup into the existing registry.
- src/BatClient.client.luau → StarterPack.NightfallBat.BatClient.
- src/CombatHUD.client.luau → StarterPlayer.StarterPlayerScripts.CombatHUD.
- ReplicatedStorage.NightfallSwing and StarterPack.NightfallBat were created. PlotRegistry and the baked world remain preserved.
- tests/combat-isolation.luau and tests/walker-navigation.server.luau are reproducible temporary Studio fixtures, not production startup scripts.

## Verification and limits

70 assertions passed using the installed production combat module with detached cloned gardens, disposable enemy models and simulated attacker records. Scope includes Day31/Day18/Day12 concurrent state, B reset to Day1 without changing A/C enemies/health/wave IDs, per-day stats and caps, ownership tags, recovery gating, clear progression, stale/duplicate defeat rejection, range/facing/wall/cooldown/equipment/dead-attacker rejection. These are actual combat-state checks, not eight real connected clients or backend persistence tests.

Final natural navigation fixture used a collidable 8×7×2 barrier in the assigned approach and a real player positioned farther along the route. It observed successful path computation, lateral avoidance exceeding 3 studs, continuous assigned-garden bounds, attack windup and natural core damage within 18 seconds. Exact timing and crossing samples are retained in tests/combat-results.json. Temporary world fixture objects were destroyed when the fixture finished.

The HUD was initially found to read GardenCore before replication completed. It now waits for the required hierarchy. Fresh Play rendered Ready/Active text with TextFits=true. Native E started a two-Walker wave. An earlier actual mouse click after engine-equipping the bat reduced server health from 40 to 20. A subsequent moving-target trial missed after multi-call setup delay; this is not a claim that out-of-range hits should land. Final scoped native-input evidence is recorded with the results.

The final native E/click pass succeeded on the final installed production source: after the Walkers naturally reached their core, the server positioned the test character four studs from the target and the actual mouse click reduced health from 40 to 20. Weapon equip was set up with Humanoid:EquipTool; hotbar keyboard selection is not certified by this test. Another intervening trial was too late and found the test wave already over; it was not counted as a pass.

An initial navigation test mistakenly placed its obstacle in Plot01 while the cloned registry inherited the real player's occupied plot and assigned Plot02. The fixture now resets only cloned ownership and verifies crossing coordinates. Failed diagnostic results were not counted as passes. Runtime HUD errors and agent-generated assertion traces from these earlier runs are distinct from the final fresh run.

No coins, rewards, XP, pets, farming, automatic day/night lighting, Runner/Brute, persistent Highest Day, save/load or full HUD/menu implementation is included. This increment does not satisfy the entire MVP. Mobile/controller input, all-garden natural routing, repeated reconnect/death behavior, eight-player load and backend failures remain unverified. No publishing occurred; saved rbxl/cloud-save state is unverified.

Final Edit cleanup/parity: all six installed Lua sources match local files after newline normalization; all eight plots are unclaimed. Runtime enemy containers, navigation/isolation fixtures, test script and transient evidence folder are absent from Edit.

## Confirmed subsequent design decisions

On 2026-10-28 the user explicitly selected:

1. Persistent Highest Day records the highest day successfully cleared, not merely reached.
2. Rejoining restarts the current survival run at Day 1 while retaining permanent collections and Highest Day.

These resolve the corresponding open points in GDD sections 15 and 19. They are accepted requirements for the persistence increment, not a claim that persistence is already implemented. The original GDD remains unchanged, with this dated decision reference alongside it.

## Next development work

Implement grid seed placement/growth and a basic defensive plant so the player can test a combined preparation/defense loop. Add crops and harvest income incrementally. Then connect configured economy/rewards and persistence to the confirmed cleared-day/rejoin policy. Keep final penalties, Sunflower role and pet capacity unresolved until explicitly decided or prototyped.

## Official API references checked

Accessed 2026-10-28 through Studio documentation tooling:
- https://create.roblox.com/docs/reference/engine/classes/Tool
- https://create.roblox.com/docs/reference/engine/classes/PathfindingService
- https://create.roblox.com/docs/reference/engine/classes/Path
- https://create.roblox.com/docs/scripting/security/client-server-boundary

Read vault AI Instructions, Home, Master Index, recent Development Log and Nightfall Project Overview before this increment; also read the Decision Record Template for the confirmed choices. Prior GDD and image review is documented in DEVELOPMENT_STATUS.md.

Related: [[01 - Game Projects/Garden Defense Nightfall/Project Overview]] · [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Cleared Highest Day and fresh rejoin run]]
