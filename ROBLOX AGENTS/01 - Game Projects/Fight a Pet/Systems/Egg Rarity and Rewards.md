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

# Egg Rarity and Rewards

## Evidence classification
| Category | Baseline |
| --- | --- |
| Documented Design Intent | Planned — requirements below, not proof of completion |
| Locally Observed Implementation | Implemented — Unverified for the source-visible subset below |
| Runtime or Published-Build Verification | Pending; no fresh runtime or published session in this ingestion |

## Purpose and design rules
GDD P31–55 specifies Common60%, Uncommon25%, Rare10%, Epic4%, Legendary0.9%, Mythic0.1%, Ancient0.01%, with listed visual indicators and Mythic server announcement. This totals 100.01%, preserved as an unresolved design arithmetic issue.

## Locally observed behavior and scope
RarityConfig has six rows totaling 10000 weights: Common6000 (60%, multiplier1), Uncommon2500 (25%,1.35), Rare1000 (10%,1.9), Epic400 (4%,2.7), Legendary99 (0.99%,4), Ancient1 (0.01%,6). Mythic is absent. HatchService rolls this table for both purchased and banked eggs, ignoring stored Stage. Pet pools: Cat/Bunny; Wolf; Lion/Bear; GRIFFIN/Chupacabra; T-Rex; CLASSICDRAGON. Current Common tint is green-gray; Ancient is pink; no required glowing aura or Mythic announcement path was found.

## Source evidence and dependencies
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/RarityConfig.luau|src/RarityConfig.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/HatchService.luau|src/HatchService.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/PetStatsConfig.luau|src/PetStatsConfig.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/InventoryUIController.luau|src/InventoryUIController.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/HatchingAnimations.luau|src/HatchingAnimations.luau]]

Dependencies: [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment|Pet Inventory and Equipment]] · [[01 - Game Projects/Fight a Pet/Systems/Egg Collection and Extraction|Egg Collection and Extraction]] · [[01 - Game Projects/Fight a Pet/Systems/Mutation and Shards|Mutation and Shards]]

## Saved tests and limitations
Historical acceptance checks total10000/Common6000/Ancient1. Their success does not validate conformance with the seven-row GDD. No distribution sampling result was found.
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/acceptance-results.json|tests/acceptance-results.json]]

These are historical local artifacts, not tests executed by this assistant in this task. Full procedures and provenance limits: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## Open questions and acceptance needs
Approve intended seven- versus six-tier scheme, normalized probabilities, drop-versus-hatch semantics, visual rewards, and effect of egg stage. Do not normalize the original values silently.

Back: [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] · [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]


## [2026-10-16] session | Check-in and playtime gifts
Day 7 check-in banks one MinRarity=Rare egg. HatchService promotes Common/Uncommon rolls to Rare; higher rolls remain higher. Normal dungeon/bought eggs retain the existing roll table. Reward hatching consumes the banked egg, costs no Coins and respects the 100-pet limit. Controlled Rare and Ancient outcomes and Index discovery passed.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]]



## [2026-10-16] session | Multi-hatch and Upgrades vendor
The user supplied the Multi-Hatch System & Upgrade Vendor goal and explicitly selected GRIFFIN for FUTURE Mythic hatches; existing saved pet rarities remain unchanged. Safezone NPC is named Upgrades, with Humanoid, anchored vendor model, nameplate and UpgradePrompt. Both the NPC and existing counter prompt open UpgradeUI. Incubator proximity and the HUD hatch action open HatchUI after server proximity/state checks.

Coin hatch price remains 25. Open 1 and dynamic Open X (X=clamp(floor(Coins/25),1,10)) display exact batch costs using the supplied Gold Coin icon_02.png asset mapping. Paid batching never consumes banked eggs. A separate free Banked option preserves extracted and Day 7 reward eggs, up to 10 per batch; Rare-or-better guarantees remain. RequestHatch(amount) is a RemoteFunction returning success, an ID array and pet descriptors. RequestBankedHatch is a separate RemoteFunction. Server validates integer 1–10, living character, hub/no active run, incubator proximity, save/inventory locks, cooldown, CURRENT Coins and all required empty slots in the 100-pet inventory. Oversized batches reject in full with Inventory Full; no partial charge. Every pet roll, Coin/egg deduction and Index discovery is committed in one saved candidate before the live profile swaps. Failed/throwing saves and RNG errors do not partially award/spend.

Multiple pets bypass the single egg shake. A fading CanvasGroup grid displays all received models simultaneously in rarity-colored ViewportFrames, with names, rarities and Continue. The responsive grid accounts for the HUD UIScale; ten actual pets were visually inspected as five columns by two rows with all cards inside the viewport. Single hatches preserve the existing shake/reveal. UpgradeUI has two large vertical Backpack and Luck panels, current stats/levels, exact next Coin price (commas, not rounded estimates), max-level state and Gold Coin icons.

UpgradeConfig defines 50 costs per path: Backpack cost at level L=round-to-nearest-10(100*1.2^(L-1)); Luck=round-to-nearest-10(150*1.25^(L-1)). Each Backpack level adds one slot from base 3, max 53 at level 50; prior capacity converts to purchased levels without loss (legacy capacity 8→level 5). Each Luck level adds 0.05 to the multiplier from 1.0, max 3.5x. These prices/increments are configurable implementation defaults, not numeric values supplied in the task. Upgrade purchases verify current server level/cost, Coins, living hub character and NPC proximity, then save a locked candidate before applying levels/attributes. Stale-tier replays reject. MaxBackpackCapacity and HatchLuck attributes are derived from saved upgrade levels, not trusted client attributes. Both upgrade paths survive rebirth; rebirth still grants ONLY a Garden slot.

Base relative rarity weights are Common 6000, Uncommon 2500, Rare 1000, Epic 400, Legendary 90, Mythic 10, Ancient 1. The supplied percentages sum to 100.01%, so their relative weights are preserved and normalized by the weighted total (10001 at 1x); this choice was disclosed during implementation. Luck multiplies Uncommon through Ancient weights before normalization while leaving Common's weight unchanged. Future Mythic GRIFFIN uses stat multiplier 5 between Legendary 4 and Ancient 6, an implementation default. Epic retains Chupacabra. Existing Epic GRIFFIN records stay Epic. The species/variant Index remains 27 entries and retains discovery/claim keys; GRIFFIN catalog labels now show its future Mythic tier.

Profile schema v6 persists Upgrades.Backpack/Luck alongside existing Coins, pets, mutations, eggs, Index, rewards, boost expiry and rebirth state. Runtime attributes and snapshots expose derived capacity/Luck. Studio and generated builds install/upgrade the vendor idempotently without rebuilding existing gardens.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]



## [2026-10-16] session | Uniform hatch animations
The user's latest chat requests animated multi-egg/Coin openings and then explicitly asks to apply the same animation to one egg. All counts 1–10 now share shaking eggs, cracks, flash and pet pop reveals in src/HatchingAnimations.luau. Single hatches use a larger centered card; batches stagger by 0.055 seconds. Continue stays unavailable until completion. This supersedes the earlier immediate batch grid and independent single shake. Purchase economics and persistence are unchanged.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Uniform hatch animations]]



## [2026-10-16] session | Environment and full animal roster expansion
Approved in user chat on 2026-10-16: Divine CALADRIUS/PEGASUS/QILIN; Void MOTHMAN/Dullahan/GARGOYLE_BAT; Celestial CLASSICDRAGON/WYVERN. All ten tiers have species. The ten configured relative weights are 6000/2500/1000/400/90/10/1/0.5/0.1/0.01. Requested percentages total 100.0161%; rolling normalizes by 10001.61 at 1x Luck and boosts non-Common weights with Luck.

All 164 Normal species are hatchable through their assigned tier; paid hatch calls exercised every species. Legacy labels remain. Gold/Diamond never enter base hatch pools. Orphan FIREPHOENIX has no Normal model.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]



## [2026-10-16] session | Pet selling and bulk cart
User approved tuning below the 25-Coin hatch economy rather than keeping the supplied examples. Final base prices: Common 4, Uncommon 12, Rare 30, Epic 80, Legendary 200, Mythic 600, Ancient 1500, Divine 5000, Void 15000, Celestial 50000. Gold x5, Diamond x15. Normal-pet expected resale under current weights is 14.59765 at 1x Luck and 22.54365 at max 3.5x. Individual rare results can exceed the egg price; this is an expected-value calculation, not measured natural progression.

Selling preserves discovered/claimed Index history even after ownership ends. Paid/free hatch rules remain unchanged. [[01 - Game Projects/Fight a Pet/Systems/Pet Selling]]
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]]


## [2026-10-18] verified local | Approved rarity roster implemented

101 hatchable species /303 Index entries: Common20, Uncommon20, Rare15, Epic15, Legendary10, Mythic5, Ancient5, Divine5, Void3, Celestial3. All164 dungeon species retained;33 riding exclusions and30 reserves absent from hatching/Index. Existing owned pets retain saved rarity/stats/mutations; earned retired Index bonuses preserved.3,800 runtime/parity checks pass;73 production sources match Studio/package/build. Studio Edit, normal startup restored;no publishing or player DataStore loads/writes. [[01 - Game Projects/Fight a Pet/Rarity Roster Implementation 2026-10-18]].

## [2026-10-18] verified local | Universal economy calibration and eight rebirth tiers
Latest user specification supersedes prior polynomial HP,25-Coin eggs,three/infinite rebirth gates and earlier formatter rules. Shared.FormatNumber now uses integer-below1000/invalid-negative0 rules with K–Dc and safe scientific overflow fallback; Config compatibility path retained. Standard/boss baseHP800/4000 grows1.18 per stage with authoritative raw double HP and finite Humanoid mirror. Mob defeats pay floor(MaxHP*.125) exactly once:100 each and500 for stage-one clear; legacy room Coin pickup removed. Base hatch1K with Open1/5/10/Max, server cost validation, free banked eggs retained. Eight fixed Rare→Celestial gates1M→2.5Qa; +1 Garden slot each, keep pets/currencies, no backpack reward. HUD adds formatted PPS, coin popup uses existing icon_02, rebirth shows current/target.164 scoped checks pass including actual isolated numeric DataStore save/read/reload with key removed;76-source/16029-instance separate build and Studio parity verified. Normal startup restored, exact fixtures removed, Studio Edit; no normal account data writes or publication. Full evidence, numeric limits and remaining release checks: [[Economy Calibration and Progression 2026-10-18]].


## [2026-10-18] verified local | 10K eggs, server MAX, live pet odds and fresh reset
User requested merchant MAX support with10 maximum and affordable smaller batches,kept100-pet storage,explicitly requested Jayycreation full progress reset/retest,then set egg price10K and requested Luck-aware pet odds. EconomyConfig.BaseEggPrice now10000; MaxPets100 centralized,MaxHatchAmount shared. Coin and banked MAX send literal Max; HatchService resolves current profile Coins/space/banked count server-side under existing purchase guards,then uses existing atomic candidate-save. Fixed1/5/10 options retained. Banked MAX now fits remaining pet space. Clear empty/full labels replace OPEN MAX0. Paid hatches leave banked eggs untouched.
Added VIEW PET ODDS panel:all10 rarity probabilities and each listed species' equal share,all101 hatchable species. RarityConfig.Odds uses the same Weights(luck) as Roll,not separate hardcoded percentages. Chances normalize to100%,Common weight remains unchanged while non-Common weights increase with Luck. Display6decimal places retains tiny Celestial per-pet chances. Scope clearly labeled Coin hatches/Normal pets; Rare banked eggs retain their separate guarantee. Odds update on profile/Luck refresh.
Changed EconomyConfig,HatchService,RarityConfig,HubShopController. tests/hatch-max-results.json36 checks pass through cloned production namespaces with save stub:no user-profile writes; balances10K/25K/75K/99990/100K open1/2/7/9/10,high balancescap10,space3caps3,low/full/invalid/failed-save handling and banked guarantee. tests/hatch-odds-results.json64 exact probability/normalization/per-species checks pass at1x/1.5x/3.5x. tests/hatch-merchant-client-results.json18 checks pass on actual client UI with temporary local snapshots restored:prices10K/100K,partialMAX7,tenMAX,allten groups/species and Luck odds update.118 scoped checks total. All10 auto-sized odds cards report TextFits=true; screenshot shows main hatch merchant and affordable/full-state layout; broad phone/gamepad acceptance not claimed.
Jayycreation11762459807 was reset with explicit user authorization. Before replacing, backed up entire prior profile and global stage rank to FightAPet_AdminBackups_v1/key11762459807_reset_1792334367_6bc2451b; backup readback verified. Prior actual profile had215pets. Replaced with InventoryManager.New schema10 using atomic compare-against-backed-up profile; verified100 Coins,one starterCat,Power0,Rebirths0,HighestStage0,eggs0,all four shop levels0. Also removed global ordered HighestStage entry so progress reset is complete. Evidence:tests/jayycreation-fresh-reset-2026-10-18.json. Fresh starter100 Coins are below the new10K egg price; no extra test currency granted after reset. User already playing again; later screenshot had600Coins and2banked eggs from subsequent gameplay,not a reset failure.
76 source hashes match current Studio server/StarterPlayer source tree (hatch-merchant-parity-results.json); separate build16029instances/76sources refreshed,root place preserved. Cloned test namespace and exact local test script removed; normal Play remains running. No publication. No actual paid hatch backend transaction was rerun here; MAX purchase-flow tests used isolated save stubs,and live UI tested displayed odds/amounts. Next:user tests fresh progression/actual hatch animation and10K economy balance.
Vault context consulted across this task:AI Instructions,Home,Master Index/recent Development Log,Project Overview,Current Development State,Technical Decisions,Pet Riding and Combat/Backpack systems,and economy calibration; source evidence read directly. Raw Sources preserved.


## [2026-10-18] approved UI simplification | Three hatch actions
User approved removing redundant OPEN5/OPEN10. HubShopController now exposes OPEN1,OPEN MAX (server-computed1–10) and OPEN BANKED only; VIEW PET ODDS retained. Exact Coin labels:OPEN1 •10K COINS and OPEN MAX:7 •70K COINS,with existing low-balance/full states. Removed old creation,callbacks,render/enable references. Compact56-unit buttons improve available space; scrolling remains for small screens. Prior64-unit review found content exceeded viewport,so compacted to56 and centered Coin icons before final deployment. Source-only UI change; server caps/prices/RNG/save flow unchanged. Actual client review confirmed onlythree actions,initial partial75K snapshot correctly displayedMAX7/70K and original state restored. Final layout evidence:tests/hatch-menu-simplified-review.json. Existing old merchant test fixtures expecting OPEN10 labels are historical and were not rerun. Single source deployed,76-source/16029-instance separate build refreshed,normal Play remains running; no publication or account grants.

Final layout correction:shared H.Button enforces64-unit minimum touch targets,so requested56-unit button heights were clamped (the earlier review evidence shows64). Preserved64-unit buttons and instead reduced header space,moved actions toY116/height1-280,and positioned odds action at1-156 to avoid footer overlap. Updated source/Studio/separate build again. Latest evidence:tests/hatch-menu-simplified-final-layout.json; earlier review retained as prior checkpoint. Normal Play active,no fixtures left.


## [2026-10-18] verified local | Merchant rebalance and300 pets
User requested Backpack/Luck costs and selling values follow the restructured10K-egg economy,and exactly300 pet storage. UpgradeConfig now derives starting Backpack cost4*eggPrice=40000 and Luck6*eggPrice=60000,preserving1.2x/1.25x growth,nearest10-Coin rounding and50-level caps. Last costs303347940/3363116310. Existing purchased levels preserved,no refunds/reset. Backpack remains only shop-based3+level (max53 banked dungeon eggs),independent of300-owned-pet storage. Speed/range prices unchanged.
Economy.MaxPets100→300 updates HatchService guard/MAX and displayed hatch capacity from shared config. Existing pets are not deleted. Resale ratios now follow10K price:Common1600,Uncommon4800,Rare12000,Epic32000,Legendary80000,Mythic240000,Ancient600000,Divine2000000,Void6000000,Celestial20000000. Gold5x/Diamond15x retained. Preserves previously approved25-Coin economy proportions via400x rescaling. Expected Normal resale5839.0599 at1xLuck and9017.4593 atmax3.5x,below10000 hatch price. No hatch-probability changes. WorldBuilder old100-Coin backpack prompt replaced with generic four-upgrade text.
Changed UpgradeConfig,EconomyConfig,WorldBuilder. tests/merchant_economy.luau and merchant-economy-results.json pass93 scoped checks through cloned production namespaces with save stub:all50 cost tiers,30 rarity/mutation values,expected returns,actual service purchase/deductions/preserved levels,299→300 and291→300 MAX transactions/full rejection,actual12K+24K sale/removal/replay rejection. No normal account-store changes except normal pre-restart save; no new backend transaction test. Client prices/capacity independently reviewed against current profiles. Build refreshed16029instances/76sources;normal Play running,isolated test namespace removed,no publication. Next:user verifies new merchant prices/storage and natural progression balance.
Vault consulted:AI Instructions/current state,Pet Selling system (approved expected-return policy),current UpgradeConfig/EconomyConfig/HatchService/SellService/WorldBuilder and prior session project context. Latest300-pet request supersedes recent explicit100-pet preference.


## [2026-10-23] session | Floating world drops
All20 shard/egg variants now float/spin locally with rarity labels, centered native prompts and server-limited pickup. Full bags/save failures retain the world item; successful pickup gives local spark/audio feedback and HUD sync. User explicitly kept eggs unbanked until return to ranch. Atomic model streaming prevents partial-model animation offsets. Verified273 server/combat and107 client checks, native E/full/HUD review,108-source Studio/build parity,16,860-instance local build.102 previous sources unchanged, including schema/energy/Forge/capacity/drop-weight modules. Studio Edit, fixtures removed, not published. [[01 - Game Projects/Fight a Pet/Floating World Drops 2026-10-23]]
