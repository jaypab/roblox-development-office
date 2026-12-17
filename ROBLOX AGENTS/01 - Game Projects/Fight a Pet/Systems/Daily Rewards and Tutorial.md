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

# Daily Rewards and Tutorial

## Evidence classification
| Category | Baseline |
| --- | --- |
| Documented Design Intent | Planned — requirements below, not proof of completion |
| Locally Observed Implementation | Unknown for full feature; no implementation found in inspected src |
| Runtime or Published-Build Verification | Pending; no fresh runtime or published session in this ingestion |

## Purpose and design rules
GDD P66–69: 30-day escalating check-in, Rare Eggs day7, shards day15/30; playtime gifts e.g.15m/45m with temporary boosts; five-minute Cracked Ancient Egg→mount→stages1–3→3 eggs/full-bag extraction→3 Garden pets.

## Locally observed behavior and scope
No daily streak, calendar reward, playtime claim, timed potion/multiplier state or step-based tutorial controller was found in inspected src. Current starter is directly granted Common Cat plus100 shards; UI supplies generic tips. Source does not force extraction at capacity and creates two eggs per clear. Generic UI tips and an inventory do not demonstrate a tutorial.

## Source evidence and dependencies
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/InventoryManager.luau|src/InventoryManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ServerMain.server.luau|src/ServerMain.server.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ClientMain.client.luau|src/ClientMain.client.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/DungeonHUDController.luau|src/DungeonHUDController.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/DungeonEngine.luau|src/DungeonEngine.luau]]

Dependencies: [[01 - Game Projects/Fight a Pet/Systems/Core Gameplay Loop|Core Gameplay Loop]] · [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment|Pet Inventory and Equipment]] · [[01 - Game Projects/Fight a Pet/Systems/Backpack and Capacity Upgrades|Backpack and Capacity Upgrades]] · [[01 - Game Projects/Fight a Pet/Systems/Safezone and Garden|Safezone and Garden]]

## Saved tests and limitations
No saved daily-gift, playtime-gift or tutorial-completion results were found.


These are historical local artifacts, not tests executed by this assistant in this task. Full procedures and provenance limits: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## Open questions and acceptance needs
Planned from GDD. Define rollover/timezone, missed-day policy, exact gift schedule, abuse controls, tutorial one-time state and three-Garden-pet sequence before implementing.

Back: [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] · [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]


## [2026-10-16] session | Check-in and playtime gifts
User authorized 30-day check-in and Playtime gifts on 2026-10-16. Explicit answers: missed days KEEP check-in progress; playtime ACCUMULATES across rejoins within a day and resets daily. The latter supersedes the GDD's session-based playtime schedule. Implementation uses server-controlled midnight UTC resets, shown in the UI, with no offline playtime. All connected time counts, including dungeons/respawn. Claims require a living character in the hub, no active run or inventory/save lock. Client requests carry only gift type and a server-derived key, never reward amounts or timestamps.

Thirty-day calendar: regular Day N gives 25+10*N Coins; Day 7 also banks one Rare-or-better egg; Day 15 gives 500 Coins and Day 30 gives 1,500 Coins. One check-in per UTC date; missed days never skip or reset the next reward. After Day 30, the next UTC date begins another cycle. General GDD shard bundles follow the approved Coins migration; no Gold/Diamond crafting materials are granted, preserving their rare dungeon sources. Day 7 banked eggs use MinRarity=Rare; hatch promotes Common/Uncommon rolls to Rare while retaining better rolls, charges no Coins when consuming the egg and registers the pet in the Index.

Daily playtime milestones are 15 minutes (2x Garden Power for 10 minutes) and 45 minutes (2x for 20 minutes), manually claimed once each UTC date. Durations add when another boost is still active; multiplier strength remains 2x. The multiplier combines with mutation-weighted Garden output and permanent Index bonuses, but Garden generation still pauses throughout dungeons. Expiry is an absolute server timestamp that continues offline/in dungeons; the UI states this clearly. Check-in, playtime progress/claims and boost expiry persist in profile schema v5 and survive rebirth. Offline time does not become playtime on rejoin. Midnight rollover counts only elapsed connected seconds after the boundary.

RewardsConfig contains the schedule and balancing constants. Numeric Coin amounts, durations, UTC reset, repeated 30-day cycles and Garden-only multiplier are implementation choices filling unspecified design details; user explicitly selected the missed-day and cross-rejoin policies. Claim state and rewards are saved together as a detached candidate under the existing inventory lock; live state swaps only after successful save. Duplicate/stale/malformed/busy/run/dead requests reject, and failed/throwing saves retain claimability. No client timestamp or amount is trusted. The Gifts HUD button opens scrollable calendar/playtime tabs with claimed/locked/ready states, reset timer, played time, boost duration and ready count. Opening other hub panels closes Gifts.

Current evidence: tests/rewards-results.json — 108 server checks, including 30-day sequence, replay/busy/run/malformed rejection, save failures, serialized claim restore, missed days, cycle restart, rejoin without offline credit, 15/45-minute boundaries, midnight/backward time, boost combination/expiry, actual Garden grants, Rare/better hatches, Index and rebirth retention. tests/rewards-live-results.json — 21 actual normal-entrypoint/client checks: server-time progression, thirty cards, real claim RemoteEvents, duplicate rejection, Day 7 egg banking, both playtime milestones, boost HUD, doubled Garden generation, daily rollover and expiry. Fixture-only accelerated clocks avoid waiting days/45 minutes; real live time increments were also observed and recorded. Screenshot of the calendar was inspected.

Current regressions: rewards-rebirth-results.json (88), rewards-index-results.json (95), rewards-mutation-results.json (90). Total: 402 passing current checks. tests/verify_rewards_build.py verifies final source content/remotes and these results. Generated build/fightApet-current.rbxl has 15,983 instances and 45 source scripts. Final Studio/package fingerprints and cleanup evidence are in tests/rewards-studio-parity-results.json. Temporary test scripts, profile/clock overrides and RewardsTestControl are removed, normal ServerMain restored and enabled, Studio returned to Edit. Tests used isolated session-only profiles and mocked persistence; no reward test profile DataStore reads/writes. No publishing or root-place overwrite.

Unverified: actual DataStore rejoin/service-outage recovery, concurrent real players, native touch/gamepad, adverse network, real multi-day operation and natural reward/progression balance. Deterministic/accelerated clocks and serialized/mock saves do not establish those outcomes. Tutorial remains outside this task and planned. Next: verify real isolated profile recovery and daily boundaries in a private test environment, then review balance before publishing.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]]



## [2026-10-16] session | Multi-hatch and Upgrades vendor
Day 7 Rare Egg and other banked/extracted eggs use a free Banked hatch option, distinct from Coin-priced Open 1/Open Max. Rare-or-better promotion and better-roll retention work in batches. Check-in/playtime/boost state survives batch purchases/upgrades and was checked in an actual isolated backend record. Current reward regression: 108 checks. Tutorial remains outside this task.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]


## 2026-10-25 — Check-in rewards aligned to restructured economy
Replaces the obsolete35–1500Coin daily values. One reward unit=max(10K hatch price,5 normal-mob Coin drops at best cleared stage), multiplied by existing rebirth Coin multiplier. Regular dayN gives1+floor((N-1)/3) units; Day7=5units+existingRare-or-betterEgg,Day15=15units,Day30=30units. New-account examples:10K/50K+egg/150K/300K. Server derives claim amount from loaded progression; shared config also renders calendar/footer. No shard grants or new high-tier pets. Past claims/history are retained with no retroactive payout.

Missed days still preserve progress; one claim per UTC date;30-day cycles and Day7Rare guarantee remain. Playtime15/45minute gifts,10/20minute2xGarden durations, daily rejoin accumulation and no offline progress remain unchanged. Save/replay/run/dead/lock guards retained, wiping and invalid/full Coin balances reject without consuming check-in. Progression changes refresh card amounts; timer ticks retain cards; ready/claimed/disabled materials and Interactable states are explicit.

Evidence:2047isolated production server assertions and14isolated client/RPC-spy assertions passed, including63stage/rebirth combinations across30days,numeric limits,full cycle,missed dates,save failures,reentrancy,exact claims/migration and playtime regression. No real-account check-in claim or history reset. Three sources matchStudioEdit;108-source/16,729-instance local build refreshed;temporaryPlayfixturesremoved;notpublished. Backend/native-button/physical-device acceptance and natural progression balance playthrough remain unverified.

Changed RewardsConfig,RewardsService,RewardsController. Report:C:/roblox stuff/game/fight a pet/CHECKIN_ECONOMY_STATUS.md. Results:tests/checkin-economy-results.json. Supersedes fixed reward values in the2026-10-16decision, not its calendar/playtime policies. Next:user reviews current calendar;publishwhenauthorized. Raw Sources untouched.
