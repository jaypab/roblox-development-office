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

# Mutation and Shards

## Evidence classification
| Category | Baseline |
| --- | --- |
| Documented Design Intent | Planned — requirements below, not proof of completion |
| Locally Observed Implementation | Implemented — Unverified for generic shards and station; mutation transaction Planned |
| Runtime or Published-Build Verification | Pending; no fresh runtime or published session in this ingestion |

## Purpose and design rules
GDD P13, P56–59: Gold recipe 1 Base +50 Gold Shards =>5x Power/Health; Diamond recipe 1 Gold +25 Diamond Shards =>15x. GDD distinguishes Gold and Diamond shard currencies.

## Locally observed behavior and scope
Physical shard pickup adds generic profile.Shards and session.Shards. Stage rewards=floor((8+stage*5)*(boss and 3 or 1)). Generic shards are retained on death and also spent on hatch/vendor. WorldBuilder creates MutationStation, but its ForgePrompt only sends a descriptive Notice. No pet-variant mutation transaction, Gold/Diamond shard balances or mutation multiplier calculation was found in the 30 inspected src scripts. Gold/Diamond assets are packaged; asset presence is not feature implementation.

## Source evidence and dependencies
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ServerMain.server.luau|src/ServerMain.server.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/DungeonEngine.luau|src/DungeonEngine.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/RunSessionManager.luau|src/RunSessionManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/InventoryManager.luau|src/InventoryManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/StageConfig.luau|src/StageConfig.luau]]

Dependencies: [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment|Pet Inventory and Equipment]] · [[01 - Game Projects/Fight a Pet/Systems/Egg Collection and Extraction|Egg Collection and Extraction]] · [[01 - Game Projects/Fight a Pet/Systems/Egg Rarity and Rewards|Egg Rarity and Rewards]]

## Saved tests and limitations
Saved acceptance/extraction records address generic shard retention only. No mutation recipe or mutation inventory test evidence was found.
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/acceptance-results.json|tests/acceptance-results.json]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/extraction-race-results.json|tests/extraction-race-results.json]]

These are historical local artifacts, not tests executed by this assistant in this task. Full procedures and provenance limits: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## Open questions and acceptance needs
Mutation transaction remains Planned from design; typed currencies, recipe consumption, multiplier basis and duplicate handling need confirmed decisions.

Back: [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] · [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]


## [2026-10-15] session | Hybrid radial combat implementation
Combat stat calculation now recognizes pet.Mutation or pet.Variant with Normal=1, Gold=5, Diamond=15 and multiplies calculated base damage. Unknown/missing variants fall back to Normal. Normal profiles retain existing damage; MaxHP still uses the previous rarity/Power formula. This adds combat support for mutated records, not recipes, shard currencies, creation of mutated inventory records, or asset swapping. Controlled checks confirm Common Gold=90 and Diamond=270 at zero Garden Power. See [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Hybrid radial combat]].


## [2026-10-15] session | Mutation crafting and animal pack variants
Normal pet + 50 GoldShards → Gold; Gold pet + 25 DiamondShards → Diamond. The selected record is upgraded in place, preserving pet Id, species, rarity and inventory count. User explicitly chose Gold shards from normal rooms and Diamond shards from boss rooms. Configurable initial amounts: 10 Gold per normal clear, 5 Diamond per boss clear, collected as an additional physical pickup alongside unchanged general shards. Legacy Shards are not converted; profile version 2 migrates missing typed balances to zero and missing mutation to Normal. Typed shards survive defeat.

MutationService validates owned pet, exact next tier, live character, proximity within 25 studs of the forge, sufficient typed currency, no active run, no Garden assignment and no inventory/save operation in progress. It saves a detached candidate through existing lease-protected InventoryManager.Save before replacing the live profile; failed/throwing save keeps the live pet/balances. Duplicate stale target requests cannot apply a second upgrade. Gold/Diamond models come from ReplicatedStorage['animal pack'].Gold/Diamond for all nine hatchable species, normalized to existing mount sizes and stripped of executable scripts. Shared PetModelResolver supplies mount, Garden and viewport models. Gold=5x and Diamond=15x relative to Normal for damage, MaxHP and passive Garden increment; rarity/Power base formula otherwise unchanged.

Evidence: C:/roblox stuff/game/fight a pet/tests/mutation-crafting-results.json (90 passing checks); mutation-ui-results.json (4 controlled renderer checks); mutation-combat-regression-results.json (29 passing combat checks); tests/verify_mutation_build.py. Live session-only forge flow also produced Diamond Cat with 2250 HP / 270 damage from 50 Gold and 25 Diamond shards; screenshot inspected. Studio expected place 138632412329123 connected, 34 normalized source hashes match package; generated build/fightApet-current.rbxl has 15,965 instances and 34 verified script sources. Temporary test/profile-loader hooks removed; normal ServerMain enabled; editor returned to Edit. No publishing, saved root-place overwrite or test profile DataStore writes.

Persistence coverage: candidate serialization/restore and simulated success/failure/exception, not a fresh DataStore rejoin/service-outage round-trip. All 18 variant templates passed source-path/size/script-sanitization checks, but not a complete animation/riding audit of every variant. Garden asset and stat multipliers verified; the attempted timed live Garden observation was inconclusive while the player was in a run. Native touch/gamepad, concurrent players and published parity remain unverified. Next: test live isolated profile recovery and timed Garden generation, then review/save/publish the intended revision.
Decision: [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]].


## [2026-10-15] session | Rare single-shard drops supersede bulk rewards
User explicitly rejected guaranteed 10-Gold/5-Diamond rewards and requested hard-to-obtain single shards, especially Diamond, with improvement at higher stages. Current implementation: successful rolls give exactly ONE shard; failed rolls create no typed pickup. Gold from normal rooms: chance=min(60%,20% + max(0,stage-1)*0.5 percentage points), reaching cap at stage 81. Diamond from boss rooms: chance=min(25%,5% + max(0,stage-5)*0.2 percentage points), reaching cap at stage 105. Higher stages raise probability, never stack size. Chances are implementation balance choices in src/MutationConfig.luau, not values specified by the GDD. Normal/boss source restrictions, recipe costs (50 Gold/25 Diamond), existing balances and shard retention are preserved; general shards and eggs are unchanged.

Verification: tests/mutation-drop-results.json contains 69 passing checks for probability boundaries, increasing/capped rates, seeded frequencies and both successful/failed room loot paths. Updated tests/mutation_crafting.server.luau rerun: 90 checks passed, including one-shard pickup assertions. tests/verify_mutation_build.py passed; generated build/fightApet-current.rbxl rebuilt (34 scripts, 15,965 instances); all 34 Studio source hashes matched the package. Test bootstrap removed, normal ServerMain enabled, Studio returned to Edit. No publishing or profile test DataStore writes. Natural player progression/time-to-craft balance remains unmeasured.


## [2026-10-15] session | Economy scaling and rebirth
General Shards become Coins in schema v4, migrating existing balances once. Hatch/shop/general dungeon rewards and summaries use Coins. GoldShards/DiamondShards remain separate rare mutation materials; successful typed drops remain exactly one, stage-dependent probabilities unchanged. Rebirth retains both typed balances and pet mutations. Current mutation/drop regressions passed 90 + 69 checks.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]



## [2026-10-16] session | Check-in and playtime gifts
Day 15/30 general GDD shard bundles are implemented as Coins under the approved currency migration. Check-in/playtime gifts do not grant GoldShards/DiamondShards or change rare one-shard dungeon rolls/crafting costs. Mutation regression: 90 checks passed.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]]



## [2026-10-16] session | Environment and full animal roster expansion
Generated PetDictionary and PetDictionaryBuilder scan all 164 Normal species and exact-name Gold/Diamond counterparts; no Normal species lacks a counterpart. FIREPHOENIX exists only in Gold/Diamond and is excluded from base hatch/spawn pools. GeneratePetDictionary.Generate() is the Studio regeneration utility; its generated 164-name snapshot is accompanied by a fresh scan on require. Hatching, dungeon pools, model resolution and base stats use the dictionary. Mutation HP/damage are dictionary base x 5 Gold/x 15 Diamond x existing Power factor. Models are centered and sized to a playable 4–10-stud longest dimension. Saved pet IDs/rarity labels/mutations and collection claim keys remain; current dictionary base stats can change the combat stats of older pets whose saved rarity label differs.

328 actual craft calls and 492 equips passed with exact costs and 5x/15x base-stat checks. Recipes (50 Gold/25 Diamond), rare one-shard roll rules and shard retention are unchanged.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]



## [2026-10-22] Ten-tier mutation shard implementation
Ten-tier mutation shards implemented in Studio Edit and the separate local build: exact mixed-class assets, stage/Luck physical drops, capacity10, merchant +5/level, one-shard Gold/Diamond rolls, counts and themed 3D Forge previews. Verified locally with isolated profiles; no publication or fresh published DataStore rejoin claim. Exact chance table, ordered roll semantics and all10 asset names/classes are documented in [[01 - Game Projects/Fight a Pet/Ten Tier Mutation Shards 2026-10-22]]. Old balances remain stored but are not used by the new Forge. New shard pickups are immediately saved and retained on defeat/rebirth; Gold/Diamond HUD counts owned mutated pets. This dated entry supersedes earlier crafting costs and room material types, preserving history.


## [2026-10-23] Deterministic mutation energy
User-approved deterministic pet mutation energy supersedes RNG forging. Exact ten energy values/rarity thresholds, Gold overflow/direct Diamond, atomic one-shard infusions and saved per-pet MutationEnergy are implemented. Schema11, all shard balances/assets, drops and10-to260 merchant bag upgrades retained. UI current/preview charge, ready actions and viewport celebrations verified. Old probability tables and failure-consumes-without-progress behavior are superseded; earlier records remain historical. Stored charge/overflow, exact thresholds, tests and terminal cap documented in the linked decision. [[01 - Game Projects/Fight a Pet/Deterministic Mutation Energy 2026-10-23]]


## [2026-10-23] session | Shiny Machine batch Forge
Auto-Fill/Clear and authoritative batch infusion now extend saved deterministic mutation energy; the supplied Shiny Machine replaces the placeholder station and saved promotions trigger a skippable5.6s world shard-absorption/silhouette/name reveal. Local evidence:1036 service,346 batch,20 persistence,50 UI/RPC/selector,206 six-viewport layout,19 cinematic lifecycle,568 machine/source/build,276 shard-native and22,822 authored GUI checks. Separate build105 sources/16,857 instances; Studio Edit, temporary fixtures removed. Not published; physical-device/backend/concurrent-client release checks remain. [[01 - Game Projects/Fight a Pet/Shiny Machine Batch Forge 2026-10-23]]


## [2026-10-23] session | Floating world drops
All20 shard/egg variants now float/spin locally with rarity labels, centered native prompts and server-limited pickup. Full bags/save failures retain the world item; successful pickup gives local spark/audio feedback and HUD sync. User explicitly kept eggs unbanked until return to ranch. Atomic model streaming prevents partial-model animation offsets. Verified273 server/combat and107 client checks, native E/full/HUD review,108-source Studio/build parity,16,860-instance local build.102 previous sources unchanged, including schema/energy/Forge/capacity/drop-weight modules. Studio Edit, fixtures removed, not published. [[01 - Game Projects/Fight a Pet/Floating World Drops 2026-10-23]]
