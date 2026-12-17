---
type: index
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# Systems Index

Evidence classes are separate: **Design Intent**, **Local Implementation**, and **Runtime/Published Verification**. Every note records all three. No current feature was freshly runtime-tested during this ingestion.

| System | Inspection | Local status | Fresh runtime / published |
| --- | --- | --- | --- |
| [[01 - Game Projects/Fight a Pet/Systems/Core Gameplay Loop\|Core Gameplay Loop]] | GDD + src reviewed | Implemented — Unverified subset; see note | Pending |
| [[01 - Game Projects/Fight a Pet/Systems/Safezone and Garden\|Safezone and Garden]] | GDD + src reviewed | Implemented — Unverified subset; see note | Pending |
| [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment\|Pet Inventory and Equipment]] | GDD + src reviewed | Implemented — Unverified subset; see note | Pending |
| [[01 - Game Projects/Fight a Pet/Systems/Pet Riding and Combat\|Pet Riding and Combat]] | GDD + src reviewed | Implemented — Unverified subset; see note | Pending |
| [[01 - Game Projects/Fight a Pet/Systems/Dungeon Stages and Enemies\|Dungeon Stages and Enemies]] | GDD + src reviewed | Implemented — Unverified subset; see note | Pending |
| [[01 - Game Projects/Fight a Pet/Systems/Egg Collection and Extraction\|Egg Collection and Extraction]] | GDD + src reviewed | Implemented — Unverified subset; see note | Pending |
| [[01 - Game Projects/Fight a Pet/Systems/Backpack and Capacity Upgrades\|Backpack and Capacity Upgrades]] | GDD + src reviewed | Implemented — Unverified subset; see note | Pending |
| [[01 - Game Projects/Fight a Pet/Systems/Mutation and Shards\|Mutation and Shards]] | GDD + src reviewed | Shards/station implemented — unverified; mutation planned | Pending |
| [[01 - Game Projects/Fight a Pet/Systems/Egg Rarity and Rewards\|Egg Rarity and Rewards]] | GDD + src reviewed | Implemented — Unverified subset; see note | Pending |
| [[01 - Game Projects/Fight a Pet/Systems/Index and Collection Rewards\|Index and Collection Rewards]] | GDD + src reviewed | Planned; implementation Unknown | Pending |
| [[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth\|Garden Power and Rebirth]] | GDD + src reviewed | Implemented — Unverified subset; see note | Pending |
| [[01 - Game Projects/Fight a Pet/Systems/Daily Rewards and Tutorial\|Daily Rewards and Tutorial]] | GDD + src reviewed | Planned; implementation Unknown | Pending |

Status vocabulary for this project: Proposed, Planned, In Progress, Implemented — Unverified, Verified, Blocked, Deprecated, Unknown. A document status of active means the note is maintained, not the feature is verified. Saved passing results are recorded as historical evidence; they never silently promote a current or published feature to Verified. No In Progress claim is inferred from filenames or old TODOs.

Architecture: [[01 - Game Projects/Fight a Pet/Technical Architecture|Technical Architecture]]. Tests: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]]. Navigation: [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]].


## [2026-10-16] session | Environment and full animal roster expansion
Current local implemented/controlled-tested scope supersedes historical baseline rows: Dungeon Stages and Enemies = twelve biome bands/24 templates/full 164-species Normal pool; Egg Rarity and Rewards = ten populated tiers/164 hatchable species; Mutation and Shards = 164 exact variant sets; Index and Collection Rewards = 492 entries. Evidence and limitations are in the current expansion decision and Testing and Verification Log.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]



## [2026-10-16] session | Pet selling and bulk cart
New system: [[01 - Game Projects/Fight a Pet/Systems/Pet Selling]] — Merchant, 50-pet cart, protected pets, configurable tuned Coin valuation and candidate-save backend; 576 current checks plus 57 final source/cleanup checks. Local implementation verified within documented scope.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]]



## [2026-10-23] session | Shiny Machine batch Forge
Auto-Fill/Clear and authoritative batch infusion now extend saved deterministic mutation energy; the supplied Shiny Machine replaces the placeholder station and saved promotions trigger a skippable5.6s world shard-absorption/silhouette/name reveal. Local evidence:1036 service,346 batch,20 persistence,50 UI/RPC/selector,206 six-viewport layout,19 cinematic lifecycle,568 machine/source/build,276 shard-native and22,822 authored GUI checks. Separate build105 sources/16,857 instances; Studio Edit, temporary fixtures removed. Not published; physical-device/backend/concurrent-client release checks remain. [[01 - Game Projects/Fight a Pet/Shiny Machine Batch Forge 2026-10-23]]


## [2026-10-23] session | Floating world drops
All20 shard/egg variants now float/spin locally with rarity labels, centered native prompts and server-limited pickup. Full bags/save failures retain the world item; successful pickup gives local spark/audio feedback and HUD sync. User explicitly kept eggs unbanked until return to ranch. Atomic model streaming prevents partial-model animation offsets. Verified273 server/combat and107 client checks, native E/full/HUD review,108-source Studio/build parity,16,860-instance local build.102 previous sources unchanged, including schema/energy/Forge/capacity/drop-weight modules. Studio Edit, fixtures removed, not published. [[01 - Game Projects/Fight a Pet/Floating World Drops 2026-10-23]]
