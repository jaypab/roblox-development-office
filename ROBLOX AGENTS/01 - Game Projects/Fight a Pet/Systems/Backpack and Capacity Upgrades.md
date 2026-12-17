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

# Backpack and Capacity Upgrades

## Evidence classification
| Category | Baseline |
| --- | --- |
| Documented Design Intent | Planned — requirements below, not proof of completion |
| Locally Observed Implementation | Implemented — Unverified for the source-visible subset below |
| Runtime or Published-Build Verification | Pending; no fresh runtime or published session in this ingestion |

## Purpose and design rules
GDD P14: unhatched run-egg capacity starts at 3 and can be upgraded with currency; separate hatched pet inventory. Rebirth later grants capacity.

## Locally observed behavior and scope
Profile starts BackpackLimit=3. RunSessionManager rejects eggs at capacity. Vendor handler requires no run/profile lock, cooldown, and character proximity within 20 horizontal studs; max capacity=8. Cost=100*(BackpackLimit-2), paid in Shards, then capacity increments by 1. The initial vendor prompt is hardcoded "Upgrade backpack • 100 shards" and does not reflect later costs. No rebirth capacity reward path was found.

## Source evidence and dependencies
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ServerMain.server.luau|src/ServerMain.server.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/RunSessionManager.luau|src/RunSessionManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/InventoryManager.luau|src/InventoryManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/WorldBuilder.luau|src/WorldBuilder.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/DungeonHUDController.luau|src/DungeonHUDController.luau]]

Dependencies: [[01 - Game Projects/Fight a Pet/Systems/Egg Collection and Extraction|Egg Collection and Extraction]] · [[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth|Garden Power and Rebirth]]

## Saved tests and limitations
Historical acceptance checks cover rejecting a fourth egg at capacity 3. No dedicated saved purchase/affordability/max-capacity regression suite was found in the inspected result files.
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/acceptance-results.json|tests/acceptance-results.json]]

These are historical local artifacts, not tests executed by this assistant in this task. Full procedures and provenance limits: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## Open questions and acceptance needs
Vendor displayed cost can become stale after the first purchase (static mismatch, not runtime-reproduced bug). Confirm upgrade costs/cap and how rebirth interacts with them.

Back: [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] · [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]


## [2026-10-15] session | Economy scaling and rebirth
User explicitly excludes the GDD backpack rebirth reward. BackpackLimit is retained on rebirth, and only the existing shop upgrades it. Costs remain 100*(BackpackLimit-2), max 8, now paid in Coins. The old world prompt is upgraded on startup to mention Coins without a stale fixed price. A live shop upgrade from 3 to 4 deducted 100 Coins after a rebirth kept capacity 3.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]



## [2026-10-16] session | Multi-hatch and Upgrades vendor
Vendor is now an Upgrades NPC with Backpack and Luck UI, saved 50-tier cost arrays and server-proximity/price/level validation. Backpack increases from 3 to 53 across 50 paid levels; legacy purchased capacity is retained as levels. Hatch Luck rises by 0.05 per level to 3.5x, scaling non-Common weights. Exact next prices and level caps appear in the UI. Backpack/Luck persist through rebirth; no backpack rebirth reward. Current task evidence: tests/multihatch-upgrades-results.json — 282 passing server checks; multihatch-live-results.json — 57 passing normal-entrypoint/client/RemoteFunction checks; multihatch-persistence-results.json — 25 passing actual backend checks; multihatch-rewards-regression-results.json — 108 passing current-schema reward checks. Total 472. Coverage includes every cost tier, 100 purchases to level 50, probability boundaries/seeded Luck frequencies, malformed/distant/run/busy requests, save/RNG failures, exact Coin deductions, 7- and 10-egg batches, unique IDs, capacity limits, banked Rare eggs, Mythic GRIFFIN, Index migration, upgrade attributes, rebirth retention and gift regressions. Live UI exercised wallet values 24/25/49/50/174/175/250/1000, all ten model viewports, rarity colors, full viewport bounds, actual paid/banked/upgrade RPCs and max-level/distant/full-inventory rejection. Ten-pet grid and two-panel Upgrades screenshots were inspected.

Real persistence used copies of production InventoryManager/HatchService/UpgradeService with ONLY the DataStore namespace changed, plus a no-run test stub. Namespace: FightAPet_HatchVerify_1e7a61bc496c4376. Normal player stores were untouched. Native UpdateAsync saved the ten-egg batch and both upgrades; GetAsync with UseCache=false verified all ten awarded IDs, eleven owned pets, exact balance 500, capacity 4, Luck level 1, banked Rare Egg and existing reward/boost state. Clearing the test profile table and calling the production Load restored the record. A conflicting lease was rejected, normal lease release succeeded and the unique verification key was removed.

tests/verify_multihatch_build.py passed: build/fightApet-current.rbxl contains 15,991 instances and 48 verified source scripts, with three new RemoteFunctions and two menu events. tests/multihatch-studio-parity-results.json records 48 matching normalized source hashes plus restored/enabled normal server and removed test runtimes (50 checks). Final exact-price formatting and Edit-mode NPC installation were also checked. Studio returned to Edit. Temporary profile/clock/store overrides, cloned runtime modules, control RemoteEvent and acceptance scripts were removed. No publication or root fightApet.rbxl overwrite.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]


## [2026-10-18] verified local | Paid rebirths, kept Power and permanent Coin bonuses
New explicit user specification supersedes Power-reset and shop-only-backpack decisions. Eight rebirth Coin costs500K/10M/250M/5B/125B/2.5T/50T/1.25Qa; Power/rarity remain gates, Coins alone are spent. Atomic saved transaction retains Power/pets/other currencies and adds +1 Garden,+1 backpack,+1 additive Coin-drop step. Dungeon yield=floor(MaxHP*.125*(1+Rebirths)); actual first-rebirth800-HP kill pays200. Capacity=3+shop level+up to8 rebirth slots (max61). RequestRebirth is RemoteFunction with server validation/rate limit and formatted red/green Coin requirement UI.123 scoped gameplay/client/actual isolated backend checks pass, plus two real button activations producing exactly one500K charge;76-source Studio/build/class/cleanup verified. Normal startup restored, exact fixtures removed, Studio Edit; no normal account-store writes or publication. Full decisions, cost table, results, limitations: [[Rebirth Coin Economy and Drop Multipliers 2026-10-18]].

## [2026-10-18] correction verified | Rebirth excludes backpack rewards
The user explicitly clarified that backpack capacity belongs to the existing merchant/shop upgrades. This supersedes the preceding +1-backpack-per-rebirth implementation. Removed RebirthConfig.BackpackBonus and the derived rebirth addition from UpgradeConfig.Ensure; capacity is again3+actual purchased Backpack level (maximum53), with shop/Luck levels preserved. Rebirth success notice and menu now promise only +1 Garden Slot and +1x Global Coin Drop and state shop-only backpack capacity. Coin costs/deductions, retained Power/pets, Garden progression and permanent Coin multipliers remain.
Verified in the current Studio game with memory-only profiles: tests/rebirth-shop-backpack-server-results.json99 passing checks across all eight tiers, unchanged backpack capacities/levels, actual shop cap53, migration idempotence, retained Power/exact Coin fees and real200-Coin kill after Rebirth1. tests/rebirth-shop-backpack-client-results.json14 checks pass through the production RemoteFunction, including unchanged capacity5 across rebirth and corrected reward text. Additional read-only sample: saved capacity61 with purchased level50/rebirth8 recalculates53 while keeping level50 and Luck4. Actual reward text fits its label. No actual account store data was loaded/written; previous backend test result is historical, not claimed rerun.
Changed src/UpgradeConfig.luau, RebirthConfig.luau, RebirthService.luau, RebirthController.luau. Added corrected scoped server/client test copies and result files; prior tests/results retained as historical. All76 sources match Studio after whitespace normalization (tests/rebirth-shop-backpack-parity-results.json); separate build16029instances/76sources refreshed, root place unchanged. Exact fixtures removed; normal startup restored; Studio Edit; not published. Vault context consulted: AI Instructions and Current Development State plus the preceding session's Home/Master Index/Development Log/Project Overview/Technical Decisions/Backpack system. Next: normal private progression/device review.

## [2026-10-18] verified local | Mount Speed merchant and proportional gait
Third merchant path Mount Speed:10 levels,2.5K base price,2.5x cost growth rounded to nearest Coin,+1.5 riding speed per level. Requested16 baseline replaces28;max31. Schema9 persists level/bonus; actual shop RPC saves/deducts atomically and applies boost only to active mounted controller. On-foot/default pet speed remains16; Backpack stays shop-only. Walk track ratio uses target/base16; procedural fallback uses a continuous scaled gait clock. Three desktop panels and formatted prices visually reviewed.112 scoped checks pass, including actual isolated backend save/reload/cleanup and real physics16.12→31.00studs/s;relative procedural cadence approximately1.938x. Real imported track rate1.9375 verified, but Length0/asset-permission limitation remains; visible Cat procedural animation verified.76-source/16029-instance separate build and Studio parity checked;normal startup restored, exact fixtures removed,Studio Edit. No normal account writes or publication. Full evidence and limits:[[Mount Speed Upgrade and Animation Scaling 2026-10-18]].


## [2026-10-18] implemented / user testing | Attack Range merchant
Added fourth Attack Range merchant path:10 levels,base radius15,+3.5/level,max50. Normal room width96; centered100-stud-diameter circle extends2 studs beyond each side. This interprets user “slightly overlaps stage” as normal-room width, not full160-stud length or64-radius boss arena. First cost2500,growth2.5x roundednearestCoin,matching Mount Speed. Existing proximity/run/rate/expected-tier/Coin guards and atomic candidate save apply. Schema10 initializes missing AttackRange level0 and clamps invalid/excessive levels. Purchases persist and refresh active mount server radius and replicated model Radius; both aura/click damage already use these stats and active-room-only query. Power refresh preserves range. Client ring reads same attribute. Merchant uses responsive4/2/1-column layout; actual narrow layout/device visual acceptance remains user testing.
Changed UpgradeConfig,UpgradeService,InventoryManager,PetStatsConfig,MountManager,HubShopController,RadialFXRenderer. Seven sources deployed;76-source/16029-instance separate build refreshed. Speed28/30/80 and slower gait retained.
Before user requested taking over testing: tests/attack-range-server-results.json passes all checks covering ten purchases,rollback/migration,actual49.9-hit/50.1-excluded boundaries,manual cooldown/auto pulse,foreign-room exclusion. tests/attack-range-persistence-results.json passes13 actual isolated-backend save/reload/lease-release/key-removal checks (FAP_RangeVerify_a47437d466184fcb9b3e7823). Client fixture passed four assertions:four paths,starting effects/price,and actual RPC purchase+mounted server-radius update. Then timed out awaiting the specific client model Radius attribute; remaining ring/retry visual assertions are UNVERIFIED and user requested to test personally. Preserve failure evidence in tests/attack-range-client-results.json; do not claim full client pass. Temporary fixture bootstrap first had an anchored-character setup error,corrected before server pass; persistence fixture initially misspelled TargetSpeed assertion,corrected and rerun successfully. No production-fix claims based on these fixture errors.
User then explicitly requested99Qa Coins for Jayycreation11762459807. With normal Play stopped, atomically changed only saved Coins to99000000000000000 and uncached read verified331 pets retained. Evidence:tests/jayycreation-99qa-coins-2026-10-18.json. Exact range test scripts/runtime namespace removed from Studio Edit,normal ServerMain restored,normal Play restarted for user review. Normal account range levels were not granted by fixtures. No publication. Next:user tests range ring/merchant behavior.


## [2026-10-18] verified local | Merchant rebalance and300 pets
User requested Backpack/Luck costs and selling values follow the restructured10K-egg economy,and exactly300 pet storage. UpgradeConfig now derives starting Backpack cost4*eggPrice=40000 and Luck6*eggPrice=60000,preserving1.2x/1.25x growth,nearest10-Coin rounding and50-level caps. Last costs303347940/3363116310. Existing purchased levels preserved,no refunds/reset. Backpack remains only shop-based3+level (max53 banked dungeon eggs),independent of300-owned-pet storage. Speed/range prices unchanged.
Economy.MaxPets100→300 updates HatchService guard/MAX and displayed hatch capacity from shared config. Existing pets are not deleted. Resale ratios now follow10K price:Common1600,Uncommon4800,Rare12000,Epic32000,Legendary80000,Mythic240000,Ancient600000,Divine2000000,Void6000000,Celestial20000000. Gold5x/Diamond15x retained. Preserves previously approved25-Coin economy proportions via400x rescaling. Expected Normal resale5839.0599 at1xLuck and9017.4593 atmax3.5x,below10000 hatch price. No hatch-probability changes. WorldBuilder old100-Coin backpack prompt replaced with generic four-upgrade text.
Changed UpgradeConfig,EconomyConfig,WorldBuilder. tests/merchant_economy.luau and merchant-economy-results.json pass93 scoped checks through cloned production namespaces with save stub:all50 cost tiers,30 rarity/mutation values,expected returns,actual service purchase/deductions/preserved levels,299→300 and291→300 MAX transactions/full rejection,actual12K+24K sale/removal/replay rejection. No normal account-store changes except normal pre-restart save; no new backend transaction test. Client prices/capacity independently reviewed against current profiles. Build refreshed16029instances/76sources;normal Play running,isolated test namespace removed,no publication. Next:user verifies new merchant prices/storage and natural progression balance.
Vault consulted:AI Instructions/current state,Pet Selling system (approved expected-return policy),current UpgradeConfig/EconomyConfig/HatchService/SellService/WorldBuilder and prior session project context. Latest300-pet request supersedes recent explicit100-pet preference.


## [2026-10-22] Ten-tier mutation shard implementation
Added independent Shard Backpack:base10,+5 per level,50 levels,max260. Merchant first40K,1.2x curve rounded to nearest10; existing egg backpack/Luck/speed/range remain. Purchased shard capacity persists across rebirths; rebirth does not grant backpack slots. Full bag retains world drop and toasts exact capacity guidance. Details/evidence: [[01 - Game Projects/Fight a Pet/Ten Tier Mutation Shards 2026-10-22]]


## [2026-10-23] Deterministic mutation energy
No bag pricing/capacity/drop changes. Existing upgrade levels, capacity10+5*level up to260, all10 shard balances and legacy material balances are retained. Rebirth keeps per-pet charge and purchased bag capacity; actual production persistence code exercised through an isolated memory adapter. [[01 - Game Projects/Fight a Pet/Deterministic Mutation Energy 2026-10-23]]


## [2026-10-23] session | Shiny Machine batch Forge
Auto-Fill/Clear and authoritative batch infusion now extend saved deterministic mutation energy; the supplied Shiny Machine replaces the placeholder station and saved promotions trigger a skippable5.6s world shard-absorption/silhouette/name reveal. Local evidence:1036 service,346 batch,20 persistence,50 UI/RPC/selector,206 six-viewport layout,19 cinematic lifecycle,568 machine/source/build,276 shard-native and22,822 authored GUI checks. Separate build105 sources/16,857 instances; Studio Edit, temporary fixtures removed. Not published; physical-device/backend/concurrent-client release checks remain. [[01 - Game Projects/Fight a Pet/Shiny Machine Batch Forge 2026-10-23]]


## [2026-10-23] session | Floating world drops
All20 shard/egg variants now float/spin locally with rarity labels, centered native prompts and server-limited pickup. Full bags/save failures retain the world item; successful pickup gives local spark/audio feedback and HUD sync. User explicitly kept eggs unbanked until return to ranch. Atomic model streaming prevents partial-model animation offsets. Verified273 server/combat and107 client checks, native E/full/HUD review,108-source Studio/build parity,16,860-instance local build.102 previous sources unchanged, including schema/energy/Forge/capacity/drop-weight modules. Studio Edit, fixtures removed, not published. [[01 - Game Projects/Fight a Pet/Floating World Drops 2026-10-23]]

## 2026-10-25 — Separate dungeon shard backpack and saved bank (supersedes immediate-save shards)
Latest user request makes shard storage follow the egg lifecycle: each run starts an empty carried shard bag, while saved balances stay in a separate bank. Pickups do not save or alter banked inventory. Successful return banks eggs and ten-tier shard counts in one detached/idempotent transaction. Failed/throwing saves retain both bags; duplicate/reentrant extraction cannot double-award. Death/disconnect/rebirth/abandoned runs discard carried shards only. Existing saved balances and purchased levels are preserved without schema conversion.

Shard upgrade now explicitly increases dungeon capacity only:10base,+5/level,50levels,max260; existing40K/1.2x prices preserved. HUD shows carried count/capacity inside and bank total outside; Forge uses bank only. Merchant explains bank/carry distinction. Admin grants now go directly to saved bank, independent of bag capacity or active run. Per-command1–260 amount/exact rarity/owner/save/routing safeguards remain; existing1billion-per-rarity integrity ceiling rejects overflow without truncation. This supersedes earlier ADMIN_SHARDS_STATUS and Ten Tier Shards immediate-persistence/shared-bag rules, not their energy/drop/asset rules.

Evidence:253 scoped checks (103storage/run/drop/upgrade/admin,59renderer,91adminregression). Actual native E on isolated fake profile collected1Common into carried bag with0banked/0saves; extraction banked1 in exactly1save. No real-account grant/reset/test profile replacement. Twelve sources match StudioEdit;108-source/16,729-instance separate build refreshed;fixtures removed;notpublished. Backend rejoin, independent published jobs and physical devices remain unverified.

Report: C:/roblox stuff/game/fight a pet/SHARD_BANK_STATUS.md. Results: tests/shard-bank-results.json. Next:user reviews revised merchant and dungeon/ranch counters. Current source/tests and dated supersession record take precedence over historical immediate-save pickup tests. Raw Sources untouched.


## 2026-10-25 — User correction: dungeon shard maximum50
Supersedes previous260 carry cap. Dungeon shard backpack now starts10,+5 per paid upgrade,8levels,max50. Existing higher shard levels normalize to8/50; banked shards remain separate and unchanged. Egg/Luck retain50levels. Merchant footer/status and server max-level checks revised. Admin bank grant per-command limit remains260 independently of carried cap.102 scoped Edit-mode checks passed for saved levels0–50;108-source/16,729-instance separate build refreshed. Notpublished. Evidence: workspace tests/shard-cap-50-results.json; SHARD_BANK_STATUS.md. Next:user reviews the50-slot maximum.

