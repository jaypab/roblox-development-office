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

# Garden Power and Rebirth

## Evidence classification
| Category | Baseline |
| --- | --- |
| Documented Design Intent | Planned — requirements below, not proof of completion |
| Locally Observed Implementation | Implemented — Unverified for the source-visible subset below |
| Runtime or Published-Build Verification | Pending; no fresh runtime or published session in this ingestion |

## Purpose and design rules
GDD P12 and P60–63: Garden pets generate base Power; rebirth uses a specified-but-unnumbered generation threshold, resets stage access and Garden level, and permanently grants Garden slots/backpack capacity.

## Locally observed behavior and scope
ServerMain adds 1 to accumulated profile.Power per Garden pet each GardenInterval=10; rarity and mutation do not affect this increment. StageConfig fixes four Garden slots. PetStats boosts mount HP/damage from Power capped at 5000 for stat calculation; profile.Power itself is not capped here. No Garden level, Rebirth count, persistent stage-access field, threshold or rebirth/reset transaction was found in the observed profile or handlers. Every new run begins at stage1.

## Source evidence and dependencies
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ServerMain.server.luau|src/ServerMain.server.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/StageConfig.luau|src/StageConfig.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/PetStatsConfig.luau|src/PetStatsConfig.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/InventoryManager.luau|src/InventoryManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/RunSessionManager.luau|src/RunSessionManager.luau]]

Dependencies: [[01 - Game Projects/Fight a Pet/Systems/Safezone and Garden|Safezone and Garden]] · [[01 - Game Projects/Fight a Pet/Systems/Pet Riding and Combat|Pet Riding and Combat]] · [[01 - Game Projects/Fight a Pet/Systems/Index and Collection Rewards|Index and Collection Rewards]] · [[01 - Game Projects/Fight a Pet/Systems/Backpack and Capacity Upgrades|Backpack and Capacity Upgrades]]

## Saved tests and limitations
Prior reports describe passive Power2→3 over11 seconds; no dedicated machine-readable passive-Power test result was found. Saved persistence results cover Power recovery, not rebirth or generation balance.
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/persistent-storage-results.json|tests/persistent-storage-results.json]]

These are historical local artifacts, not tests executed by this assistant in this task. Full procedures and provenance limits: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## Open questions and acceptance needs
Resolve generation rate versus accumulated Power threshold, rarity scaling, health rule conflict and reset/retention semantics. Rebirth remains Planned; passive Garden implementation is source-observed but not freshly verified.

Back: [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] · [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]


## [2026-10-15] session | Mutation crafting and animal pack variants
Mutation now multiplies the existing per-pet Garden increment: Normal=1, Gold=5, Diamond=15 every existing GardenInterval (10 seconds). Variant Garden models are resolved from the animal pack. Rarity scaling, Garden levels, rebirth and slot progression remain unchanged/unimplemented. Asset/stat checks passed; fresh timed live Garden verification was inconclusive. See [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]].


## [2026-10-15] session | Pet Index and collection rewards
Future Garden output now applies PetIndexConfig.GardenGain(profile, sum of mutation-weighted base increments). Every claimed Index entry adds +2 percentage points; full current Index gives 1.54x. Fractional Power is retained and displayed to two decimal places when below 1000. Accumulated Power is not multiplied on claim; general rarity/health scaling, Garden levels, slots and rebirth remain unchanged. Actual normal-server Garden tick observed 1.04 from base 1 after two claimed entries. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Pet Index collection rewards]].


## [2026-10-15] session | Economy scaling and rebirth
Latest user instructions retain all pets and Garden assignments, convert the general Shards currency to Coins, and grant exactly +1 Garden slot per rebirth. No backpack slot reward is granted; purchased BackpackLimit is retained and upgrades remain in the shop. Power resets to zero; Coins, GoldShards, DiamondShards, eggs and Index discovery/claim rewards are retained. Profile schema v4 migrates the old general Shards balance once into Coins, preferring existing Coins if both fields exist. Gold/Diamond shards remain distinct mutation materials with the existing rare single-shard normal/boss drop rules and 50/25 crafting costs.

PowerService now counts elapsed hub seconds at a 1-second interval and applies the existing mutation-weighted Garden output and additive Index bonus. All dungeon states pause income immediately through InDungeon/InRun plus active-session checks. Failed extraction stays paused; successful extraction/defeat/end clears the flags. Dungeon time never catches up as income. The HUD displays red (Paused) feedback. EconomyConfig.ScalingFactor defaults to 1000; active Health and Damage equal rarity-adjusted base stat * mutation multiplier * max(1, Power/ScalingFactor). CombatValidator and PetMountClient use the shared calculation. Mount stats and replicated attributes refresh on hub income without rebuilding the model, preserving current health fraction, and shrink on rebirth.

Rebirth 1 requires 1,000,000 Power and an owned Epic-or-higher pet; Rebirth 2 requires 10,000,000 and Legendary-or-higher. Ownership includes Garden pets but excludes historical Index discoveries without current ownership; mutation does not increase rarity. The initial balancing configuration uses 100,000,000 + Ancient for tier 3, then tenfold Power increases with Ancient thereafter. The tier-3/continuation defaults and ScalingFactor are configurable implementation choices. Rebirth saves a detached candidate under the existing inventory lock before swapping live progress. Busy/run/dead/stale requests and failed/throwing saves reject without consuming pets or progress. The UI displays Power and Required Rarity (Owned: Yes/No), missing requirements red, and a second confirmation describing the Power reset. Logical Garden capacity is 4 + Rebirths; physical beds grow to the current 100-pet inventory limit.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]



## [2026-10-16] session | Check-in and playtime gifts
Timed playtime gifts apply a 2x factor to future Garden output, combined with Index bonuses. They do not generate income during runs; absolute expiry continues in real time/offline. Strength stays 2x; overlapping durations add. Rebirth retains the complete reward history and expiry. Existing Power/stat formula and +1 Garden-only reward are unchanged.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]]



## [2026-10-16] session | Multi-hatch and Upgrades vendor
Permanent Backpack/Luck levels survive rebirth. Backpack capacity is shop-only, now up to 53; rebirth still resets Power and gives one Garden slot. Mythic qualifies between Legendary and Ancient for ownership gates. Future Mythic GRIFFIN uses the shared rarity stat multiplier 5, while already saved Epic pets retain Epic stats. Timed Garden gifts and dungeon pause are unchanged.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]



## [2026-10-16] session | Pet selling and bulk cart
Selling excludes Garden pets and preserves earned Index Power bonuses, Power, rebirth count and upgrades. Rebirth itself still keeps pets; voluntary Merchant sales remove only explicitly selected eligible pets. New rarity ownership gates use currently owned pets, so selling an unequipped qualifying rarity may change future rebirth eligibility. [[01 - Game Projects/Fight a Pet/Systems/Pet Selling]]
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]]



## [2026-10-16] session | Garden entities and rarity Power
PowerConfig now defines base PPS Common 1, Uncommon 3, Rare 10, Epic 35, Legendary 120, Mythic 400, Ancient 1500, Divine 5000, Void 15000, Celestial 50000, multiplied by Normal 1/Gold 5/Diamond 15. Diamond Celestial generates 750,000 base Power/s. Existing additive Index bonuses and active 2x playtime boost multiply each contribution; labels/popups show effective amounts, while BasePPS attributes retain the raw formula.

PowerService credits the pooled rate every elapsed hub second, refreshes equipped damage/MaxHP while retaining health fraction, and fires per-pet UpdateGardenVisuals payloads. GardenVisuals creates only local popups with UIStroke: + compact amount, rises 4 studs, grows 28 to 32, fades and destroys after 0.8 seconds. Immediate replacement/cleanup keeps one active popup per pet. Server sessions/InRun/InDungeon and locks/pending saves suppress credits. Dungeon epochs plus monotonic sequences/timestamps reject stale events; flag/state changes clear active popups on the next client event cycle. Dungeon elapsed time is not caught up.

RanchManager welds massless pet models to anchored pedestals and adds rounded, thick-stroke FredokaOne BillboardGui cards in Mutation/Name/Rarity/PPS order. Normal mutation is hidden; Gold yellow, Diamond cyan, rarity uses RarityConfig. Long names scale within the card. Pedestals have E / Retrieve Pet prompts. GardenService validates ownership, own bed/distance, hub/living/run/busy state and slot capacity; placement/retrieval saves a detached candidate before swapping live state. Failed/throwing saves preserve assignments; placing an equipped pet removes its mount only after success.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Garden entities and rarity Power]]



## [2026-10-16] session | Numbered Garden throne states
The user supplied Garden Throne States and Placement Interactions on 2026-10-16. There are now exactly 12 physical throne models per owner plot (96 across eight plots). Each is tagged GardenThrone, has an IntValue ThroneID 1–12, and shows Locked/Empty/Occupied state. Four unlock by default; thrones 5–12 require Rebirth 1–8. The Garden capacity is capped at 12 even after later rebirths, superseding the previous unlimited 4 + Rebirths slot rule. Pet ownership and existing rewards/currencies are retained.

Schema v7 saves per-pet ThroneID with Garden. Migration preserves valid IDs, fills available slots for older Garden booleans, resolves conflicting IDs deterministically and returns overflow to inventory without deleting pets. Equipped IDs cannot remain assigned. PowerService counts unique valid unlocked assignments; existing rarity/mutation math, Index/timed gift multipliers, mount scaling and dungeon pause remain.

All 492 Animal Pack variant models have bones. The 328 Gold/Diamond models lack their own Idle children, so occupied variants borrow their matching Normal Idle clip. ThroneManager loads/loops it through Animator only after parenting to Workspace. GardenIdleAnimator uses the existing EnemyMotion skeleton-family procedural idle when external animation playback is unavailable, with distance culling and cleanup. Native clip access is not claimed fixed; actual client bone movement was measured on placed pets. Primary API reference read 2026-10-16: https://create.roblox.com/docs/reference/engine/classes/Animator.md (LoadAnimation requires Workspace parenting).
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Numbered Garden throne states]]



## [2026-10-16] implementation | Temple Stone podiums and U-shaped gardens
User selected taller concept C (Temple Stone), then supplied Downloads/podium arrangement.png and requested enhanced garden design and arrangement. Built four-stud-high, ten-stud-square cream stone podiums with gold caps/feet, emerald inlays, meander panels and two-digit plaques. Twelve numbered podiums form a U: 1-5 across the back, 6-7 on the far side, 8-12 returning across the front. Each garden is 70 x 58 studs on a 74 x 64 foundation, with a twelve-stud-wide entrance, paved promenades, gold path edges, low stone curbs, emerald corner caps, laurel planters and flowers. Opposing plots mirror X to face the shared hub. Existing owner-sign instance and spawn remain functional; legacy overlapping plot decor is removed in place without rebuilding the hub.

Four default slots and Rebirth 1-8 unlocks, maximum twelve, saved assignments, placement/retrieval validation, rarity Power and client idle/popups remain. Visible wording is Podium; physical models are Podium1..12 with PodiumID, GardenPodium tag and compatibility ThroneID/GardenThrone tag. Internal module names, OpenThrone remote and schema v7 ThroneID are deliberately retained for saved-data compatibility. GardenDesign upgrades existing plots idempotently; WorldBuilder invokes it for existing and fresh worlds. ThroneManager geometry version 3 replaces former models and recreates occupied models on their new tops without changing saved IDs.

Implemented locally in Studio and the separate build. Current checks: podium-server-results.json 243, podium-client-results.json 42, podium-layout-results.json 768; earlier in this same implementation podium-persistence-results.json 14 (isolated actual backend round trip before the U-layout change). Total 1,067 scoped checks. Final podium-studio-parity-results.json has 63 matching sources plus four cleanup/model checks (67). Build contains 16,012 instances. Normal enabled ServerMain restored, test scripts/review model removed, Studio Edit. No publication. Native screenshot review was stopped by the user with Escape; MCP rendering visually showed the U layout but omits surface/billboard overlays. A final native screenshot was not captured.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Temple Stone podiums and U-shaped gardens]]


## [2026-10-18] verified local | Universal number formatting and baseline stats
Shared FormatNumber utility now formats K through Dc with rounded two-decimal output. HUD, damage, Garden, prices/rewards and leaderboards use it; StringValue leaderstats retain numeric RawValue attributes. Common production100/s, proportional rarity PPS, Common damage100, standard stage-one HP800 and baseline boss4000. Actual stage-one enemy dies on eighth automatic Common tick. 53 server +6 client checks pass;74 production sources match Studio with whitespace-only normalization, separate build16024instances/74sources verified. Normal startup restored, exact fixtures removed, Studio Edit. No account-store writes or publication. Full evidence and limits: [[Number Formatting and Base Stats 2026-10-18]]. This supersedes earlier 1 PPS/18 damage/20 HP baseline documentation; Index/timed bonuses and stage growth persist. Next: private progression/device review.

## [2026-10-18] verified local | Universal economy calibration and eight rebirth tiers
Latest user specification supersedes prior polynomial HP,25-Coin eggs,three/infinite rebirth gates and earlier formatter rules. Shared.FormatNumber now uses integer-below1000/invalid-negative0 rules with K–Dc and safe scientific overflow fallback; Config compatibility path retained. Standard/boss baseHP800/4000 grows1.18 per stage with authoritative raw double HP and finite Humanoid mirror. Mob defeats pay floor(MaxHP*.125) exactly once:100 each and500 for stage-one clear; legacy room Coin pickup removed. Base hatch1K with Open1/5/10/Max, server cost validation, free banked eggs retained. Eight fixed Rare→Celestial gates1M→2.5Qa; +1 Garden slot each, keep pets/currencies, no backpack reward. HUD adds formatted PPS, coin popup uses existing icon_02, rebirth shows current/target.164 scoped checks pass including actual isolated numeric DataStore save/read/reload with key removed;76-source/16029-instance separate build and Studio parity verified. Normal startup restored, exact fixtures removed, Studio Edit; no normal account data writes or publication. Full evidence, numeric limits and remaining release checks: [[Economy Calibration and Progression 2026-10-18]].

## [2026-10-18] verified local | Paid rebirths, kept Power and permanent Coin bonuses
New explicit user specification supersedes Power-reset and shop-only-backpack decisions. Eight rebirth Coin costs500K/10M/250M/5B/125B/2.5T/50T/1.25Qa; Power/rarity remain gates, Coins alone are spent. Atomic saved transaction retains Power/pets/other currencies and adds +1 Garden,+1 backpack,+1 additive Coin-drop step. Dungeon yield=floor(MaxHP*.125*(1+Rebirths)); actual first-rebirth800-HP kill pays200. Capacity=3+shop level+up to8 rebirth slots (max61). RequestRebirth is RemoteFunction with server validation/rate limit and formatted red/green Coin requirement UI.123 scoped gameplay/client/actual isolated backend checks pass, plus two real button activations producing exactly one500K charge;76-source Studio/build/class/cleanup verified. Normal startup restored, exact fixtures removed, Studio Edit; no normal account-store writes or publication. Full decisions, cost table, results, limitations: [[Rebirth Coin Economy and Drop Multipliers 2026-10-18]].

## [2026-10-18] correction verified | Rebirth excludes backpack rewards
The user explicitly clarified that backpack capacity belongs to the existing merchant/shop upgrades. This supersedes the preceding +1-backpack-per-rebirth implementation. Removed RebirthConfig.BackpackBonus and the derived rebirth addition from UpgradeConfig.Ensure; capacity is again3+actual purchased Backpack level (maximum53), with shop/Luck levels preserved. Rebirth success notice and menu now promise only +1 Garden Slot and +1x Global Coin Drop and state shop-only backpack capacity. Coin costs/deductions, retained Power/pets, Garden progression and permanent Coin multipliers remain.
Verified in the current Studio game with memory-only profiles: tests/rebirth-shop-backpack-server-results.json99 passing checks across all eight tiers, unchanged backpack capacities/levels, actual shop cap53, migration idempotence, retained Power/exact Coin fees and real200-Coin kill after Rebirth1. tests/rebirth-shop-backpack-client-results.json14 checks pass through the production RemoteFunction, including unchanged capacity5 across rebirth and corrected reward text. Additional read-only sample: saved capacity61 with purchased level50/rebirth8 recalculates53 while keeping level50 and Luck4. Actual reward text fits its label. No actual account store data was loaded/written; previous backend test result is historical, not claimed rerun.
Changed src/UpgradeConfig.luau, RebirthConfig.luau, RebirthService.luau, RebirthController.luau. Added corrected scoped server/client test copies and result files; prior tests/results retained as historical. All76 sources match Studio after whitespace normalization (tests/rebirth-shop-backpack-parity-results.json); separate build16029instances/76sources refreshed, root place unchanged. Exact fixtures removed; normal startup restored; Studio Edit; not published. Vault context consulted: AI Instructions and Current Development State plus the preceding session's Home/Master Index/Development Log/Project Overview/Technical Decisions/Backpack system. Next: normal private progression/device review.


## [2026-10-19] verified local | Rebirth full Coin reset
Latest explicit specification supersedes required-cost-only deduction and temple-only rebirth. RequiredCoins remains a minimum threshold alongside Power/rarity, but successful saved rebirth resets ALL Coins to0. Fighting/Cleared runs can rebirth: freeze while saving, stop animation/cancel telegraphs/end run/destroy rooms/release lane, return mount or character to Safezone. Next run starts Stage1. Failed saves preserve balance/profile and resume prior state. Pending extraction/generation/death rejected. Keep Power/pets/banked eggs/materials/shop levels and historical HighestStage; unextracted eggs are discarded. Garden+1 and additive Coin multiplier remain; backpack shop-only.
UI retains Requires500K/later threshold, exact red warning above confirm with FredokaOne/2px text stroke, double-confirm RESET ALL COINS, in-run activation. RequestRebirth sends normal leaderstats/Garden/HUD refresh and RunEnded summary.
66 scoped service checks pass across8 tiers, rollback and active stage140 teardown/unmounted teleport;6 real isolated DataStore checks confirm2.5M→0 persists/reloads with new multiplier;12 cloned-state gameplay checks prove actual mount Safezone teleport, next generated Stage1, and first800HP mob pays200 at2x without replay. Fixture key/namespaces cleaned; normal account progress not reset by tests. Actual warning screenshot inspected at1360x441. All81 source hashes/classes match Studio and separate16036-instance build; normal Play ready, not published. Full user visual acceptance remains. [[Rebirth Full Coin Reset and UI Warning 2026-10-19]].
