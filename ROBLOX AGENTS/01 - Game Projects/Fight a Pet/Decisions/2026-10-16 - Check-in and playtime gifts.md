---
type: decision
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-16
updated: 2026-10-16
tags:
  - roblox
  - project/fight-a-pet
---
# Check-in and playtime gifts

## Context and problem
GDD paragraphs 66–67 specify 30-day escalating check-in, Rare Eggs on Day 7 and general shard bundles on Days 15/30; session-based 15/45-minute gifts grant temporary boosts. Neither was implemented in the inspected baseline. Current economy uses Coins and preserves rare Gold/Diamond materials.

## Options
Reset versus preserve missed-day progress; per-session versus daily accumulated playtime. User chose preserved calendar progress and daily accumulated playtime. Temporary inventory potions versus direct timed Garden multiplier: direct multiplier minimizes extra consumable inventory/UI. UTC midnight provides a single visible server reset.

## Decision
User authorized 30-day check-in and Playtime gifts on 2026-10-16. Explicit answers: missed days KEEP check-in progress; playtime ACCUMULATES across rejoins within a day and resets daily. The latter supersedes the GDD's session-based playtime schedule. Implementation uses server-controlled midnight UTC resets, shown in the UI, with no offline playtime. All connected time counts, including dungeons/respawn. Claims require a living character in the hub, no active run or inventory/save lock. Client requests carry only gift type and a server-derived key, never reward amounts or timestamps.

Thirty-day calendar: regular Day N gives 25+10*N Coins; Day 7 also banks one Rare-or-better egg; Day 15 gives 500 Coins and Day 30 gives 1,500 Coins. One check-in per UTC date; missed days never skip or reset the next reward. After Day 30, the next UTC date begins another cycle. General GDD shard bundles follow the approved Coins migration; no Gold/Diamond crafting materials are granted, preserving their rare dungeon sources. Day 7 banked eggs use MinRarity=Rare; hatch promotes Common/Uncommon rolls to Rare while retaining better rolls, charges no Coins when consuming the egg and registers the pet in the Index.

Daily playtime milestones are 15 minutes (2x Garden Power for 10 minutes) and 45 minutes (2x for 20 minutes), manually claimed once each UTC date. Durations add when another boost is still active; multiplier strength remains 2x. The multiplier combines with mutation-weighted Garden output and permanent Index bonuses, but Garden generation still pauses throughout dungeons. Expiry is an absolute server timestamp that continues offline/in dungeons; the UI states this clearly. Check-in, playtime progress/claims and boost expiry persist in profile schema v5 and survive rebirth. Offline time does not become playtime on rejoin. Midnight rollover counts only elapsed connected seconds after the boundary.

RewardsConfig contains the schedule and balancing constants. Numeric Coin amounts, durations, UTC reset, repeated 30-day cycles and Garden-only multiplier are implementation choices filling unspecified design details; user explicitly selected the missed-day and cross-rejoin policies. Claim state and rewards are saved together as a detached candidate under the existing inventory lock; live state swaps only after successful save. Duplicate/stale/malformed/busy/run/dead requests reject, and failed/throwing saves retain claimability. No client timestamp or amount is trusted. The Gifts HUD button opens scrollable calendar/playtime tabs with claimed/locked/ready states, reset timer, played time, boost duration and ready count. Opening other hub panels closes Gifts.

## Rationale and references
Server timestamps and saved claim/reward candidates prevent client clock changes and repeated requests from inventing entitlement. Persistent daily playtime tracks connected seconds across joins; absolute boost expiry prevents offline pausing from extending a timed gift. Coin bundles retain the approved currency split.

Primary API references checked 2026-10-16: [Roblox Data stores](https://create.roblox.com/docs/cloud-services/data-stores), [GlobalDataStore](https://create.roblox.com/docs/reference/engine/classes/GlobalDataStore), [Roblox time APIs](https://create.roblox.com/docs/reference/engine/libraries/os). Existing InventoryManager.UpdateAsync session lease is reused; no yielding work was added to its callback. Server DateTime timestamps govern calendar/expiry; client estimates countdowns only. API source inspection and controlled Studio tests do not replace a production persistence round-trip.

## Verification
Current evidence: tests/rewards-results.json — 108 server checks, including 30-day sequence, replay/busy/run/malformed rejection, save failures, serialized claim restore, missed days, cycle restart, rejoin without offline credit, 15/45-minute boundaries, midnight/backward time, boost combination/expiry, actual Garden grants, Rare/better hatches, Index and rebirth retention. tests/rewards-live-results.json — 21 actual normal-entrypoint/client checks: server-time progression, thirty cards, real claim RemoteEvents, duplicate rejection, Day 7 egg banking, both playtime milestones, boost HUD, doubled Garden generation, daily rollover and expiry. Fixture-only accelerated clocks avoid waiting days/45 minutes; real live time increments were also observed and recorded. Screenshot of the calendar was inspected.

Current regressions: rewards-rebirth-results.json (88), rewards-index-results.json (95), rewards-mutation-results.json (90). Total: 402 passing current checks. tests/verify_rewards_build.py verifies final source content/remotes and these results. Generated build/fightApet-current.rbxl has 15,983 instances and 45 source scripts. Final Studio/package fingerprints and cleanup evidence are in tests/rewards-studio-parity-results.json. Temporary test scripts, profile/clock overrides and RewardsTestControl are removed, normal ServerMain restored and enabled, Studio returned to Edit. Tests used isolated session-only profiles and mocked persistence; no reward test profile DataStore reads/writes. No publishing or root-place overwrite.

## Consequences
Unverified: actual DataStore rejoin/service-outage recovery, concurrent real players, native touch/gamepad, adverse network, real multi-day operation and natural reward/progression balance. Deterministic/accelerated clocks and serialized/mock saves do not establish those outcomes. Tutorial remains outside this task and planned. Next: verify real isolated profile recovery and daily boundaries in a private test environment, then review balance before publishing.

## Affected documentation and supersession
[[01 - Game Projects/Fight a Pet/Systems/Daily Rewards and Tutorial]] · [[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth]] · [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment]] · [[01 - Game Projects/Fight a Pet/Current Development State]]. Extends [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]] with schema v5/reward state and a timed Garden generation factor. Power/combat formula and rebirth/reset/slot rules remain unchanged. Supersedes historical absence of check-in/gifts and the GDD session-only playtime policy by explicit user instruction. Raw Sources/history remain untouched.


## [2026-10-16] session | Multi-hatch and Upgrades vendor
Extended by [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]: schema v6, explicit Coin/banked batch hatches, future Mythic GRIFFIN and saved 50-level vendor paths. The former eight-slot cap/direct hatch UI is superseded; Garden-only rebirth reward, pet/reward retention and timed Garden boost rules remain unchanged. Current isolated backend evidence is stronger than the historical mocked-save evidence; preserve the original verification boundaries for that revision.



## [2026-10-16] session | Garden entities and rarity Power
Extended by [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Garden entities and rarity Power]]: timed 2x boost now multiplies rarity x mutation PPS per pet; absolute expiry, stacking duration and run pause remain.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Garden entities and rarity Power]]


## 2026-10-25 — Check-in rewards aligned to restructured economy
Replaces the obsolete35–1500Coin daily values. One reward unit=max(10K hatch price,5 normal-mob Coin drops at best cleared stage), multiplied by existing rebirth Coin multiplier. Regular dayN gives1+floor((N-1)/3) units; Day7=5units+existingRare-or-betterEgg,Day15=15units,Day30=30units. New-account examples:10K/50K+egg/150K/300K. Server derives claim amount from loaded progression; shared config also renders calendar/footer. No shard grants or new high-tier pets. Past claims/history are retained with no retroactive payout.

Missed days still preserve progress; one claim per UTC date;30-day cycles and Day7Rare guarantee remain. Playtime15/45minute gifts,10/20minute2xGarden durations, daily rejoin accumulation and no offline progress remain unchanged. Save/replay/run/dead/lock guards retained, wiping and invalid/full Coin balances reject without consuming check-in. Progression changes refresh card amounts; timer ticks retain cards; ready/claimed/disabled materials and Interactable states are explicit.

Evidence:2047isolated production server assertions and14isolated client/RPC-spy assertions passed, including63stage/rebirth combinations across30days,numeric limits,full cycle,missed dates,save failures,reentrancy,exact claims/migration and playtime regression. No real-account check-in claim or history reset. Three sources matchStudioEdit;108-source/16,729-instance local build refreshed;temporaryPlayfixturesremoved;notpublished. Backend/native-button/physical-device acceptance and natural progression balance playthrough remain unverified.

Changed RewardsConfig,RewardsService,RewardsController. Report:C:/roblox stuff/game/fight a pet/CHECKIN_ECONOMY_STATUS.md. Results:tests/checkin-economy-results.json. Supersedes fixed reward values in the2026-10-16decision, not its calendar/playtime policies. Next:user reviews current calendar;publishwhenauthorized. Raw Sources untouched.
