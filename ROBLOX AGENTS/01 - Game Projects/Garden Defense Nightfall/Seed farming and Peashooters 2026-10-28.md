---
type: session
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, farming]
---
# Garden Defense Nightfall farming prototype

Date: 2026-10-28 (Asia/Manila). Verified Studio target remains Garden Defense: Nightfall, PlaceId 138821549351596 / GameId 10773424514.

## Implemented behavior

The preparation/defense loop now includes a Seed Pouch, a seed-selection/inventory panel, the hub seed stall, defense-tile planting and separate crop tiles. Select Peashooter or Carrot, equip Seed Pouch, move close to a matching tile and click it. A highlight identifies the hovered own-garden tile. Occupied tiles cannot consume another seed. During an active wave planting is blocked; recovery allows rebuilding.

Plants pass through Seed, Growing and Mature visuals. Mature Peashooters fire automatically at the nearest eligible enemy in their own garden's active wave. Server range and line-of-sight checks control hits; the visible pea is cosmetic. Only successful damage awards plant XP. The owner's Peashooter progression is shared across that plant type and retained after an individual plant is destroyed during this session; level is capped at10 and increases damage. Plants and crops have individual health. Nearby Walkers can wind up and damage their own garden's plants/crops before reaching the core. Other gardens' units are ineligible targets.

Mature carrots expose an E harvest prompt and can also be clicked with the Seed Pouch. A successful harvest removes the crop, pays coins and frees the tile for replanting. Each valid zombie defeat grants the owning garden coins exactly once through the existing defeat path. Seed purchases require a living owner near the hub stall; they validate funds and inventory capacity before spending. Buy buttons display prices and are disabled when distant, unaffordable or full. Server validation remains authoritative regardless of UI state.

All farm requests are rate limited. Whitelisted kinds and exact server-owned tile parents are validated; spoofed instances, foreign plots, wrong tile types, dead characters, distant actions, invalid tools, occupied cells, missing seeds and repeat harvests cannot mutate inventory. Distance comparisons also reject non-finite character-distance results rather than treating them as nearby.

## Prototype tuning and persistence boundary

FarmConfig is a shared read-only configuration. Current prototype values: starting100 coins and3 seeds of each kind, Peashooter seed20, carrot seed15, carrot harvest20, Walker defeat5, plant growth10s, crop growth15s, plant attack10 damage/1.2s/range32, plant health50, crop health25. Peashooter gains5XP per useful hit;100XP per level, max10, +2 damage per extra level. Seed cap99, coin integrity cap1billion. These are test values, not approved final balance.

There are16 defense tiles and4 crop tiles per garden. Geometry was added idempotently to the existing blockout; the map was not regenerated. Peashooter plants persist between waves during a session; they can be destroyed and replaced. Breach currently resets that garden's wave/core but retains surviving plant instances and plant-type XP; the final breach-loss policy is still unresolved. Disconnect releases the owner's plants and session farm state.

Coins, seeds, XP, planted units and Current Day are session-only. No DataStore save/load, persistent Highest Day, Tab leaderboard, pets, automatic day/night cycle, offline crop growth, materials, Thornbush, Frost Bloom or Sunflower is supplied by this increment. Whole-MVP acceptance is not complete. Persisting permanent progression remains required and will use the user's confirmed cleared-day/rejoin policy.

## Files changed and Studio locations

- src/FarmConfig.luau → ReplicatedStorage.FarmConfig.
- src/FarmService.luau → ServerScriptService.FarmService.
- src/FarmHUD.client.luau → StarterPlayer.StarterPlayerScripts.FarmHUD.
- src/SeedClient.client.luau → StarterPack.SeedPouch.SeedClient.
- src/WorldBuilder.luau → ServerStorage.NightfallWorldBuilder; additive AddFarmMarkers adds crop tiles, TileKind attributes and SeedStall without replacing existing map objects.
- src/CombatService.luau → existing module, now calls the farm defeat reward and validates nearby same-garden plant targets during enemy windup.
- src/NightfallServer.server.luau → existing bootstrap, now wires farm requests, ticking, joins and cleanup.
- Created ReplicatedStorage.NightfallFarmAction and StarterPack.SeedPouch; preserved prior BatClient, CombatHUD and PlotRegistry.
- Added tests/farm-integration.luau, tests/farm-natural.server.luau and tests/farm-results.json.

## Verified results

48 farm assertions passed on installed production modules with detached cloned garden state, disposable enemies and fake server player records. Scope: type/ownership/distance/tool/phase validation, matching tiles, one-seed consumption, occupancy, three-stage growth, no inactive XP, harvest/replant/duplicate rejection, full coin balance retaining crop, shop funds/capacity, attack interval, solid-cover rejection, useful-hit XP, target isolation, single defeat reward, individual plant damage/destruction, recovery rebuilding, release isolation and request throttling.

All70 existing combat isolation assertions passed after the farm hooks were added, including independent Day31/Day18/Day12 state and one garden's Day1 reset preserving other waves. These simulations are not eight connected clients or backend persistence tests.

The final natural fixture used three newly planted Peashooters and one carrot. Without directly advancing growth timers or dealing test damage, Walkers navigated, Peashooters matured and attacked, the wave cleared to Day2, XP reached40, coins increased100→110, and the crop matured at approximately15 seconds. The final generated harvest prompt is configured to remain visible when its own foliage occludes its base. Exact evidence is in tests/farm-results.json. The first version of this fixture ended on the early wave clear before crop maturity; its wait condition was corrected and that premature failure was not counted as a pass.

Actual live interactions also verified: the seed shop button spent120→100 coins and added0→1 Peashooter seed; native seed selection/crop click planted one carrot and changed seeds3→2; native E harvested the mature carrot, cleared its tile and changed coins100→120. Tool equip and character/camera positions were set up through engine APIs; hotbar keyboard and physical-device touch selection are not certified. A Peashooter click observed placement, but an exact inventory assertion in the concurrent live session failed after further seeds were used; exact per-transaction consumption is supported by the isolated assertions instead.

Live harvest initially failed because default prompt line-of-sight could hide the interactable behind the carrot itself. RequiresLineOfSight is now false on harvest prompts, while ownership/living/distance checks remain server-side. Native E then passed. Desktop screenshots and text-fitting checks were inspected. Plant nameplate widths were reduced after adjacent labels overlapped. Full phone/controller layout, all-garden pathing, eight-player load, long-run economy balance and reconnect/save-failure behavior remain unverified.

No publishing, real backend profile writes, API-key changes or normal-account persistence tests occurred. The original GDD and unrelated project assets remain preserved. Saved rbxl/cloud-save status is unverified.

Final Edit verification: all10 installed Lua sources match local files after newline normalization; eight plots are unclaimed,32 crop tiles exist, the world has456 descendants and runtime farm/combat fixtures are absent. Starter tools and farm configuration are installed for the next Play session.

## Confirmed next-phase requirement

The user selected2 equipped pets for the first pet prototype on2026-10-28, with the limit kept configurable for balancing. Pet behavior/storage/egg odds still require implementation; this is not evidence that pets exist yet.

## Sources and next step

Read current local implementation/status, vault AI Instructions, Home, Master Index, recent Development Log and Nightfall Project Overview before development. Prior GDD/reference review is documented in DEVELOPMENT_STATUS.md. Official documentation checked2026-10-28:
- https://create.roblox.com/docs/scripting/security/client-server-boundary
- https://create.roblox.com/docs/reference/engine/classes/Camera

Next: implement the first server-validated pet egg/inventory/equip loop with the confirmed two-pet limit, while preserving farm/combat ownership. Then add permanent-profile persistence and Tab Highest Day using the accepted successful-clear and fresh-Day1 reconnect rules. Final losses, Sunflower role and release balance remain open.

[[01 - Game Projects/Garden Defense Nightfall/Project Overview]] · [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Two equipped pets for prototype]]
