---
type: backlog
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# Feature Backlog

## Evidence-linked work candidates
No item below authorizes game changes or is marked complete by this documentation task. Design requirements and proposed investigations remain distinct.

| Item | Basis | Status and next condition |
| --- | --- | --- |
| Establish authoritative revisions | Root access failure and generated-map upgrade | Proposed investigation; identify local and published builds |
| Fresh boot and current loop tests | Matching sources do not prove successful startup | Proposed verification; isolated connected Studio needed |
| Review test harness compatibility | Removed C.Stages, FirstX and session.Z references | Proposed technical task; code changes need separate authorization |
| Connected multiplayer isolation | Saved launch: zero clients, zero assertions | Historical test Blocked; actual clients needed |
| Vendor cost display | Hardcoded prompt versus increasing handler cost | Proposed reproduction before a scoped fix |
| Reconcile rarity and stats | GDD/source differences | Decision needed before changes |
| Mutation transactions and typed shards | GDD recipes; forge is notice only | Planned design; currency and recipe decisions needed |
| Index and collection rewards | GDD P15 | Planned; claim and stacking details unknown |
| Rebirth | GDD P60–63 | Planned; threshold, reset and reward amounts unknown |
| Daily and playtime gifts | GDD P66–67 | Planned; timing, persistence and boost rules unknown |
| First-five-minutes tutorial | GDD P69 | Planned; free egg and forced extraction sequence unresolved |

Use [[05 - Shared Templates/Feature Specification Template]] when a scoped feature is confirmed. Link each feature to requirements, systems, decisions and tests. Navigation: [[01 - Game Projects/Fight a Pet/Development Roadmap|Development Roadmap]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]] · [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]].


## [2026-10-15] session | Mutation crafting and animal pack variants
Mutation transactions and typed shards: implemented, with scoped local verification (90 server + 4 renderer checks) and 29 passing combat regressions. Forge no longer a notice. Actual profile recovery, timed Garden output, all-variant riding/animation, native input and concurrent-player verification remain. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]].


## [2026-10-15] session | Pet Index and collection rewards
Index and collection rewards: implemented with scoped local verification. 27-entry choice confirmed by user; +2% per claimed entry is the configurable default. Board/UI, persistent maps and saved one-time claims delivered. Real profile recovery/native-device/multiplayer verification remains. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Pet Index collection rewards]].


## [2026-10-15] session | Economy scaling and rebirth
Rebirth, dual requirements, pet retention, Garden slot progression and general Coins migration are locally implemented. The user excludes backpack rebirth rewards. Unverified: actual DataStore save/rejoin and service-outage recovery, concurrent real players, native touch/gamepad, adverse networking and natural progression/time-to-rebirth balance. Saved-candidate serialization, simulated failures and one-client Studio execution do not establish those outcomes. Next: exercise isolated real profile recovery and measure progression balance before publication.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]



## [2026-10-16] session | Check-in and playtime gifts
Completed local check-in/playtime implementation using the user-selected keep-progress and daily accumulated playtime policies. Unverified: actual DataStore rejoin/service-outage recovery, concurrent real players, native touch/gamepad, adverse network, real multi-day operation and natural reward/progression balance. Deterministic/accelerated clocks and serialized/mock saves do not establish those outcomes. Tutorial remains outside this task and planned. Next: verify real isolated profile recovery and daily boundaries in a private test environment, then review balance before publishing.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]]



## [2026-10-16] session | Multi-hatch and Upgrades vendor
Completed local 1–10 multi-hatch, seven-tier server Luck, 50-level Backpack/Luck shop, NPC/UI and compatibility with banked rewards. Verified persistence is a real isolated backend round-trip/reload and conflicting-session attempt, not a production-account server hop or two concurrent real clients. Service-outage ambiguity/recovery, native touch/gamepad, adverse networking, full natural progression and long-term upgrade/Luck balance remain unverified. Next: review progression prices/Luck on a private multiplayer/device test before publishing. Existing unrelated tutorial/onboarding work remains planned.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]



## [2026-10-16] session | Environment and full animal roster expansion
Completed local environment/full-roster expansion: twelve biome bands, full 164-species hatch/dungeon pool, ten populated rarities and dictionary-linked 492 variants. Review balance/device performance and original animation permissions before publication; no new publication or background work was scheduled.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]



## [2026-10-16] session | Pet selling and bulk cart
Completed local Merchant/bulk-sell inventory clearing, protected pets, quick-select/cart and persistent authoritative payment/removal. 576 behavior checks passed. [[01 - Game Projects/Fight a Pet/Systems/Pet Selling]]
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]]



## [2026-10-23] session | Shiny Machine batch Forge
Auto-Fill/Clear and authoritative batch infusion now extend saved deterministic mutation energy; the supplied Shiny Machine replaces the placeholder station and saved promotions trigger a skippable5.6s world shard-absorption/silhouette/name reveal. Local evidence:1036 service,346 batch,20 persistence,50 UI/RPC/selector,206 six-viewport layout,19 cinematic lifecycle,568 machine/source/build,276 shard-native and22,822 authored GUI checks. Separate build105 sources/16,857 instances; Studio Edit, temporary fixtures removed. Not published; physical-device/backend/concurrent-client release checks remain. [[01 - Game Projects/Fight a Pet/Shiny Machine Batch Forge 2026-10-23]]
