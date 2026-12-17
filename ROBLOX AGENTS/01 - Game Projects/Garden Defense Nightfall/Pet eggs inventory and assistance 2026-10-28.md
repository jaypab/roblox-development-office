---
type: session
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, pets]
---
# Garden Defense Nightfall pet prototype

Date: 2026-10-28 (Asia/Manila). Target: Garden Defense: Nightfall, PlaceId138821549351596 / GameId10773424514.

## Confirmed scope and behavior

The user confirmed2 equipped pets,50 stored pets and duplicate pets retained as separate records with independent XP. Limits remain configurable. PetConfig defines the limits and provisional prices, odds and combat values; this is not final release balance.

The hub now has a Pet Egg Stall. Open Pets near the stall to hatch an egg for100 session coins. The server validates the living owner, garden state, stall distance, coin balance and capacity before rolling and atomically spending/inserting a uniquely identified pet without yielding. The client supplies neither a roll nor a price. All four species can roll at all seven rarities. Duplicates get separate GUIDs and XP records.

The inventory is closed during ordinary gameplay until the Pets button is used. It shows count/capacity, equipped slots, species, rarity, individual level/XP, role, damage/cooldown or Turtle protection percentage. The separate active-pet display lists equipped names/levels. Server-validated Equip and Unequip enforce two unique equipped IDs. Loadout changes and hatching are restricted to preparation/recovery, preventing combat cooldown resets through repeated swaps. Remote requests are rate limited; arbitrary/foreign IDs and malformed payloads cannot select another player's pets.

Equipped pets have simple code-built animal visuals and owner/plot/PetId tags. They stay within their own garden. Pets follow the owner inside that plot and return to the reserved pet area when the owner leaves. Attackers acquire only that owner's active garden-wave enemies after those enemies enter the garden body; they do not chase enemies into the hub, another garden or the outer approach. Movement is bounded and uses obstacle rays; it stops at solid obstructions rather than phasing through them. This is direct local movement, not full pet route planning around arbitrary obstacles, which remains a limitation for later map changes.

Puppy attacks every1.2s for6 base damage, Rabbit moves faster and attacks every0.8s for4, and Fox strikes for20 on a5s cooldown. Attacks require configured range and line of sight. Turtle guards nearby owned plants/crops and reduces actual incoming damage within12 studs by20% at Common level1. Only the strongest Turtle shield applies; two Turtles do not stack. Useful hits/mitigation grant5XP to the participating pet; idle following grants none. Levels cap at10, XP at900; damage and shield scaling are bounded. Pet collection, individual XP and equipped visuals survive that garden's current prototype breach reset. Disconnect removes session pet visuals/state without changing other owners.

## Disclosed prototype egg probabilities

Rarity weights use an exact1,000,000-ticket budget: Common60%, Uncommon25%, Rare10%, Epic4%, Legendary0.9%, Mythic0.0999%, Secret0.0001%. Puppy, Rabbit, Turtle and Fox each have25% probability within each rarity. These exact values appear in the hatch menu. Stat multipliers range1–2.5 across the rarity ladder. They remain prototype tuning; no monetization or release odds are finalized.

## Code and Studio changes

- src/PetConfig.luau → ReplicatedStorage.PetConfig.
- src/PetService.luau → ServerScriptService.PetService.
- src/PetHUD.client.luau → StarterPlayer.StarterPlayerScripts.PetHUD.
- src/FarmService.luau → existing module, now calls validated Turtle mitigation for same-garden unit damage.
- src/NightfallServer.server.luau → existing bootstrap, now wires pet joins, requests, ticking and cleanup.
- src/WorldBuilder.luau → existing builder, additive PetEggStall marker preserves authored world objects.
- Created ReplicatedStorage.NightfallPetAction and runtime-owned PetInventory folders and NightfallPets visuals. The inventory folders replicate display data; server tables remain authoritative.
- Added tests/pet-integration.luau, tests/pet-natural.server.luau and tests/pet-results.json.

## Actual verification

66 assertions passed against final installed pet/farm/combat methods, cloned garden state, deterministic injected server rolls and fake server player records. Tests cover the first/last ticket of every rarity and exact probability sum; all four species; duplicate independent IDs; atomic coin spending; insufficient funds; full50-slot rejection without spending; foreign/malformed IDs; duplicate/third-slot equip; unequip/reuse; active-wave loadout gates; visual ownership; idle-XP rejection; Puppy target selection/cooldown/cover; Rabbit and Fox damage/cooldowns; bounded levels; Turtle mitigation/XP/no stacking; breach retention; independent other-garden state; request throttling; and per-owner cleanup.

All48 prior farm integration checks and70 combat isolation checks passed after the pet hooks were installed. These fixtures prove scoped server behavior, not eight actual clients, backend saves or cross-server behavior.

The natural fixture hatched/equipped a Common Puppy and Rabbit through production methods, then ran normal Heartbeats without direct timer advancement or injected enemy damage. Both pets stayed in their garden, gained XP, cleared the two-Walker wave to Day2 and earned the owner's10 expected coins. The initial run finished in17.92s with35 PuppyXP,55 RabbitXP and95 core integrity. Final-run exact results are retained in tests/pet-results.json. Pet/wave models and temporary world fixtures are removed when this fixture finishes.

Live native menu actions verified a hatch at the actual hub stall: coins100→0, inventory0→1, server-generated Uncommon Puppy ID. Native Equip created one correctly tagged own-garden model and updated the active-pet display; native Unequip removed it and freed the slot. Character positioning used engine setup; the hatch itself and buttons used actual UI input. An initial Unequip attempt encountered a closed panel and was not counted as a pass; reopening and repeating passed. The inspected desktop inventory screenshot, rarity odds, pet card, active-pet and feedback text were readable with TextFits=true. Full50-row live scrolling and physical mobile/controller acceptance remain unverified; narrow inventory rows are configured taller to accommodate wrapped statistics.

Final fresh Play console inspected before deliberate fixture diagnostics contained only plugin startup messages; no independent production runtime error was observed. Later agent-generated assertion traces from the closed-panel diagnostic are not represented as production errors.

## Limits and next development phase

Pet progress, coins, seeds, plant XP, Current Day and inventories remain session-only. No persistent-profile writes or publication occurred. This increment does not claim full GDD/MVP completion, final visuals, balanced late-game survival, eight-player performance, arbitrary pet obstacle routing, physical-device input or backend recovery verification. Saved rbxl/cloud-save state is unverified.

Final Edit parity/cleanup:13 installed Lua sources match their local files after newline normalization; configured limits2/50 verified; eight plots are unclaimed; world460 descendants; runtime pet/enemy/fixture containers, test script and transient evidence folder absent. The final natural pass cleared in17.78s with35 PuppyXP,55 RabbitXP,10 coins and95 core integrity.

Next: integrate permanent profile persistence and the Tab board showing player name, current coins and persistent Highest Day. Follow the user's accepted rule: Highest Day means highest successfully cleared day; reconnect starts a fresh Day1 run while preserving permanent collections/progression. Automatic day/night timing, Runner/Brute, remaining plant types, repair/loss economics and final UI/art/performance acceptance still need implementation and verification.

## Sources and vault context

Read current local farm/bootstrap/config sources, vault AI Instructions, Home, Master Index, recent Development Log, Nightfall Project Overview, the two-equipped-pet decision and the cleared-HighestDay/fresh-rejoin decision. Reviewed relevant GDD pet requirements from the previously extracted authoritative document; original DOCX and raw references remain unchanged.

Official API references checked2026-10-28 through Studio documentation tooling:
- https://create.roblox.com/docs/reference/engine/datatypes/Random
- https://create.roblox.com/docs/reference/engine/classes/RemoteEvent

Accepted user source: direct chat answer on2026-10-28 selecting50 storage with independent duplicates; prior direct answer selecting2 equipped pets.

[[01 - Game Projects/Garden Defense Nightfall/Project Overview]] · [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Fifty stored pets and independent duplicates]]
