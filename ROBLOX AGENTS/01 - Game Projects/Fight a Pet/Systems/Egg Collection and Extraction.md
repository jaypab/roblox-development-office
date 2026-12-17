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

# Egg Collection and Extraction

## Evidence classification
| Category | Baseline |
| --- | --- |
| Documented Design Intent | Planned — requirements below, not proof of completion |
| Locally Observed Implementation | Implemented — Unverified for the source-visible subset below |
| Runtime or Published-Build Verification | Pending; no fresh runtime or published session in this ingestion |

## Purpose and design rules
GDD P19, P25–29: physical eggs/shards, extract to keep carried eggs, lose them on mount defeat but keep shards. End-to-end spec adds a 3-second extraction channel and server saving.

## Locally observed behavior and scope
DungeonEngine.Loot spawns two unhatched egg objects per clear plus one shard object. Egg records have Id and Stage; proximity/owner and run-state checks gate collection. RunSessionManager keeps carried eggs separate from profile.Eggs. Extracting freezes mount input while combat may continue; token/session/HP checks protect delayed completion. InventoryManager.CommitEggs appends eggs and transaction ID, saves and rolls back on failure. Non-extraction run termination discards carried eggs. ServerMain returns surviving mounts to their assigned spawn; death removes mount and kills Humanoid, with home return on respawn.

## Source evidence and dependencies
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/DungeonEngine.luau|src/DungeonEngine.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/RunSessionManager.luau|src/RunSessionManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/InventoryManager.luau|src/InventoryManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ServerMain.server.luau|src/ServerMain.server.luau]]

Dependencies: [[01 - Game Projects/Fight a Pet/Systems/Backpack and Capacity Upgrades|Backpack and Capacity Upgrades]] · [[01 - Game Projects/Fight a Pet/Systems/Pet Riding and Combat|Pet Riding and Combat]] · [[01 - Game Projects/Fight a Pet/Systems/Dungeon Stages and Enemies|Dungeon Stages and Enemies]] · [[01 - Game Projects/Fight a Pet/Systems/Mutation and Shards|Mutation and Shards]]

## Saved tests and limitations
Saved results include four extraction-race checks using a failing Save stub and 10 actual isolated DataStore checks with recorded cleanup. These are different scopes. Cross-server real-player recovery, service failure and current published extraction were not tested here.
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/extraction-race-results.json|tests/extraction-race-results.json]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/persistent-storage-results.json|tests/persistent-storage-results.json]]

These are historical local artifacts, not tests executed by this assistant in this task. Full procedures and provenance limits: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## Open questions and acceptance needs
GDD speaks of an Egg and tutorial one-per-stage, whereas source spawns two per clear. Resolve intent without silently changing either. Confirm whether disconnect should intentionally lose carried eggs (current source does).

Back: [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] · [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]


## [2026-10-15] session | Mutation crafting and animal pack variants
Normal clears add a 10-Gold-shard pickup; boss clears add a 5-Diamond-shard pickup, alongside unchanged eggs/general shards. Pickups use owner/state/proximity guards and can be consumed once. Typed rewards update separate profile balances and remain after defeat; run summaries now include typed shard amounts. No legacy currency conversion. See [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]].


## [2026-10-15] session | Rare single-shard drops supersede bulk rewards
User explicitly rejected guaranteed 10-Gold/5-Diamond rewards and requested hard-to-obtain single shards, especially Diamond, with improvement at higher stages. Current implementation: successful rolls give exactly ONE shard; failed rolls create no typed pickup. Gold from normal rooms: chance=min(60%,20% + max(0,stage-1)*0.5 percentage points), reaching cap at stage 81. Diamond from boss rooms: chance=min(25%,5% + max(0,stage-5)*0.2 percentage points), reaching cap at stage 105. Higher stages raise probability, never stack size. Chances are implementation balance choices in src/MutationConfig.luau, not values specified by the GDD. Normal/boss source restrictions, recipe costs (50 Gold/25 Diamond), existing balances and shard retention are preserved; general shards and eggs are unchanged.

No-drop room paths retain both eggs and general shards. Successful typed pickups retain owner/proximity/state checks and can be collected once.


## [2026-10-23] session | Floating world drops
All20 shard/egg variants now float/spin locally with rarity labels, centered native prompts and server-limited pickup. Full bags/save failures retain the world item; successful pickup gives local spark/audio feedback and HUD sync. User explicitly kept eggs unbanked until return to ranch. Atomic model streaming prevents partial-model animation offsets. Verified273 server/combat and107 client checks, native E/full/HUD review,108-source Studio/build parity,16,860-instance local build.102 previous sources unchanged, including schema/energy/Forge/capacity/drop-weight modules. Studio Edit, fixtures removed, not published. [[01 - Game Projects/Fight a Pet/Floating World Drops 2026-10-23]]

## 2026-10-25 — Tall-mount dungeon pickup prompt fix
Native E/Collect was hidden because Roblox measured rider-to-drop 3D distance while server pickup validation used mount-to-drop horizontal distance. PickupPoint Attachments now compensate for rider height and saddle offset; server updates cleared-stage targets and the existing client drop-motion registry stabilizes them during bob/spin. Native and server range remain 9 studs. No changes to centered ring layout, bag limits, drop rates, or return-to-ranch egg banking.

Verified: 457 server assertions and 127 client assertions; actual native E collected one egg into an isolated fake inventory with a simulated ground point 45 studs below the rider (old distance 45.10, corrected 3). Beyond-9-stud rejection confirmed with empty bag. No deliberate real-account writes. Four local sources match Studio Edit. Separate build regenerated with 108 verified sources and 16,729 instances. Not published; physical-device and every-large-mount visual review remain unverified.

Local report: C:/roblox stuff/game/fight a pet/MOUNTED_PICKUP_PROMPT_STATUS.md. Evidence: tests/mounted-drop-prompts-results.json. Changed DropManager, DungeonEngine, WorldDropMotion and WorldDropController. This supersedes the floor-height native prompt target documented previously; other collection safeguards remain in force.

## 2026-10-25 — Separate dungeon shard backpack and saved bank (supersedes immediate-save shards)
Latest user request makes shard storage follow the egg lifecycle: each run starts an empty carried shard bag, while saved balances stay in a separate bank. Pickups do not save or alter banked inventory. Successful return banks eggs and ten-tier shard counts in one detached/idempotent transaction. Failed/throwing saves retain both bags; duplicate/reentrant extraction cannot double-award. Death/disconnect/rebirth/abandoned runs discard carried shards only. Existing saved balances and purchased levels are preserved without schema conversion.

Shard upgrade now explicitly increases dungeon capacity only:10base,+5/level,50levels,max260; existing40K/1.2x prices preserved. HUD shows carried count/capacity inside and bank total outside; Forge uses bank only. Merchant explains bank/carry distinction. Admin grants now go directly to saved bank, independent of bag capacity or active run. Per-command1–260 amount/exact rarity/owner/save/routing safeguards remain; existing1billion-per-rarity integrity ceiling rejects overflow without truncation. This supersedes earlier ADMIN_SHARDS_STATUS and Ten Tier Shards immediate-persistence/shared-bag rules, not their energy/drop/asset rules.

Evidence:253 scoped checks (103storage/run/drop/upgrade/admin,59renderer,91adminregression). Actual native E on isolated fake profile collected1Common into carried bag with0banked/0saves; extraction banked1 in exactly1save. No real-account grant/reset/test profile replacement. Twelve sources match StudioEdit;108-source/16,729-instance separate build refreshed;fixtures removed;notpublished. Backend rejoin, independent published jobs and physical devices remain unverified.

Report: C:/roblox stuff/game/fight a pet/SHARD_BANK_STATUS.md. Results: tests/shard-bank-results.json. Next:user reviews revised merchant and dungeon/ranch counters. Current source/tests and dated supersession record take precedence over historical immediate-save pickup tests. Raw Sources untouched.
