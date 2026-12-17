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

# Index and Collection Rewards

## Evidence classification
| Category | Baseline |
| --- | --- |
| Documented Design Intent | Planned — requirements below, not proof of completion |
| Locally Observed Implementation | Unknown for full feature; no implementation found in inspected src |
| Runtime or Published-Build Verification | Pending; no fresh runtime or published session in this ingestion |

## Purpose and design rules
GDD P15: Index Board records discovered pets and rewards permanent Power multipliers. P8 includes claiming Index rewards.

## Locally observed behavior and scope
No Index Board creator, discovered-species collection field, claim handler or permanent collection multiplier was found in the inspected src scripts or 30-script package. Pet inventory existence does not establish a collection/reward system. Root user-saved place remains unreadable, so this is an inspected-source finding, not a global absence claim.

## Source evidence and dependencies
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/InventoryManager.luau|src/InventoryManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/WorldBuilder.luau|src/WorldBuilder.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ServerMain.server.luau|src/ServerMain.server.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/PetStatsConfig.luau|src/PetStatsConfig.luau]]

Dependencies: [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment|Pet Inventory and Equipment]] · [[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth|Garden Power and Rebirth]]

## Saved tests and limitations
No saved Index claim or collection multiplier verification was found.


These are historical local artifacts, not tests executed by this assistant in this task. Full procedures and provenance limits: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## Open questions and acceptance needs
Planned requirement. Define discovery tracking, claim schedule, multiplier stacking and persistence before implementation.

Back: [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] · [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]


## [2026-10-15] session | Pet Index and collection rewards
User authorized Pet Index/collection rewards and explicitly selected separate Normal, Gold and Diamond discoveries: 27 entries across the nine hatchable species. New profile version 3 stores PetIndex.Discovered and PetIndex.Claimed maps keyed species|mutation. Starter ownership, hatch results and successfully saved mutation crafts register discoveries. Old saves backfill only currently owned variants; missing historical variants are not invented. Discovery and claim history survives later mutations and removal of current pet records.

Each manually claimed discovery adds 200 basis points (+2 percentage points) to permanent Garden Power generation. This configurable implementation choice fills an unspecified GDD reward amount: bonuses add rather than compound, max current multiplier 1.54x at 27 claims. The bonus applies to future Garden ticks after Normal/Gold/Diamond base increments; existing accumulated Power is not retroactively multiplied, and mount stats still use accumulated Power through the previous formula. Claims are server-authoritative, recognized/discovered/unclaimed only, require a living character outside dungeon runs and no busy save/inventory lock, and save a detached candidate before granting the bonus. Failed/throwing saves leave the reward unclaimed. Replayed requests cannot stack.

Temple PetIndexBoard with IndexPrompt is installed idempotently for existing worlds, plus a PET INDEX HUD button. The scrollable UI renders all 27 entries, actual model previews for discoveries, unknown/claimed/claimable states, progress and bonus totals. Opening Index closes inventory/forge; claim actions are disabled during runs and pending replies. Power HUD supports fractional generation values.

Evidence: tests/pet-index-results.json (95 passing server checks), pet-index-ui-results.json (8 passing UI checks), pet-index-mutation-regression-results.json (90 passing mutation checks), pet-index-garden-results.json (actual Garden delta 1.04 matching the 1.04x bonus after two live UI claims). Forge/mutation rules and rare single-shard drop configuration preserved. UI screenshot inspected. Normal startup with session-only fixture booted successfully; no profile DataStore reads/writes in tests. Saved-candidate serialization/restore and simulated failures were tested, not an actual DataStore rejoin. tests/verify_pet_index_build.py passed; generated place rebuilt: 15,971 instances, 37 verified source scripts and 3 Index remotes. All 37 normalized Studio source hashes match package. Temporary profile loader/bootstrap scripts removed, normal ServerMain restored and enabled, Studio returned to Edit. No publishing or root-place overwrite.

Unverified: actual isolated DataStore save/rejoin and service-outage recovery; concurrent players; native touch/gamepad and adverse network; long-term collection reward balance. Existing deleted/upgraded variants absent from pre-Index saves cannot be reconstructed from current ownership. Next: test real isolated profile recovery and native-device claims before publication.
Decision: [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Pet Index collection rewards]].


## [2026-10-15] session | Economy scaling and rebirth
Rebirth preserves all 27 discovery/claim maps and earned Garden bonuses. Bonuses now apply each hub second and pause throughout dungeon runs. Current schema is v4; legacy ownership backfill and one-time claims remain unchanged. Historical discoveries alone do not satisfy rebirth rarity ownership. Current Index regression: 95 passing checks.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]



## [2026-10-16] session | Multi-hatch and Upgrades vendor
Seven rarity rows now include future Mythic GRIFFIN; the same nine species/three variants still create exactly 27 Index keys. Existing discovered/claimed history remains intact, and new batch hatches discover every awarded pet. Existing Epic GRIFFIN inventory records remain Epic; GRIFFIN catalog labels indicate its new future hatch tier.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]



## [2026-10-16] session | Environment and full animal roster expansion
Index now derives 492 entries from 164 Normal species x Normal/Gold/Diamond. Keys still use Species|Mutation, retaining old discovered/claimed maps. Existing +2% Garden bonus per claimed entry is unchanged, so the larger roster raises the eventual maximum. Client rendered all 492 collection cards; every base species has all three exact models.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]


### Final integration audit — 2026-10-18
Index claim feedback also now uses Shared.FormatNumber and shows102% after the first claim, consistent with the revised below1000 integer rule. Final result count is165:140 gameplay,17 client,8 actual isolated persistence checks. All76 current sources again match Studio and rebuilt artifact; normal startup/fixture cleanup confirmed. Prior164-check entry records the earlier checkpoint. [[Economy Calibration and Progression 2026-10-18]]


## [2026-10-25] Pet Index Claim All, frame-budgeted claims and clear GUI backdrops
User requested Claim All, removal of black modal backdrops, then better buttons and smooth claiming. Claim All now atomically saves all server-derived eligible discoveries across mutation filters in one transaction; existing2%additive bonuses, individual claims, rate/lock/run/living-character/save guards remain. Compact green action and consistent individual/tab styles show ready/pending/empty states. Claim refreshes retain card/viewports, prioritise visible changed buttons and process12 perHeartbeat with generation cancellation.303-card test initial refresh9.14ms versus earlier63.83ms unbatched (scoped timings; remaining work queued).29server+17client assertions pass, including full-catalog single-save, duplicate/concurrent/failure cases and retained card/preview identities. Ten live menu/admin blockers transparent with Active retained; isolated hatch transparency verified; death/saved Shop/Settings wrappers also cleared. Live user view reached68claimed/236%Garden after user interaction; agent submitted no real claims. Seven changed Studio sources match local;436-node GUI,108-source/16,729-instance separate build,17,778GUI binary checks pass. Fixtures removed; StudioEdit; notpublished. Evidence: workspace INDEX_CLAIM_ALL_STATUS.md and tests/index-claim-all-results.json. Separate phone safe-area visual review remains unfinished. Raw Sources untouched.

