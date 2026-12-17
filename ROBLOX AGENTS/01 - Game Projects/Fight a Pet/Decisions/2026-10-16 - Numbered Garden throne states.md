---
type: decision
scope: project
project: Fight a Pet
status: accepted
created: 2026-10-16
updated: 2026-10-16
tags:
  - roblox
  - garden
---

# Numbered Garden throne states

## Context and authority
The user supplied Garden Throne States and Placement Interactions on 2026-10-16. There are now exactly 12 physical throne models per owner plot (96 across eight plots). Each is tagged GardenThrone, has an IntValue ThroneID 1–12, and shows Locked/Empty/Occupied state. Four unlock by default; thrones 5–12 require Rebirth 1–8. The Garden capacity is capped at 12 even after later rebirths, superseding the previous unlimited 4 + Rebirths slot rule. Pet ownership and existing rewards/currencies are retained.

References actually inspected: C:/Users/user/.codex/attachments/981a18c9-bcf5-4888-a2f8-488e5838f3b1/image-1.png and image-2.png. The first shows stacked floating mutation/name/rarity/income and an E pickup prompt; the second shows dark pedestals with large red/cyan rebirth cycles. Extra reference selling-price/chance/level text is outside this task's requested stats.

## Decision and rationale
ThroneManager creates tiered anchored pedestals: dark Slate while locked, bright gold tops with active trim when unlocked. Locked BillboardGui uses the actual red/cyan rebirth cycle image rbxassetid://77773829299430 from the FULL HUD UI PACK Simulator, with Requires Rebirth X text. The board scales with distance; client hides foreign lock labels and foreign/dungeon prompts. Empty enables E / Place Pet. Occupied clones the exact Animal Pack mutation model, welds it to the top, shows floating Mutation (hidden for Normal), Name, rarity-colored Rarity and yellow PPS with FredokaOne/strokes, and changes the prompt to E / Retrieve Pet. CurrentRebirths derives from saved Rebirths. Successful Rebirth immediately refreshes throne states.

OpenThrone drives a responsive client picker containing only owned pets that are neither Garden-assigned nor equipped as saved/actual mounts. A card invokes RequestPlacePet(throneID, petID); the occupied prompt invokes RequestRetrievePet(throneID, expectedPetID). Both are RemoteFunctions, with server ownership/own-plot/distance/living/hub/run/lock/save/unlock/existing-assignment checks. A detached candidate is saved before swapping live state; false/throwing saves and stale/replayed requests cannot consume/move pets. Old SetGarden requests cannot bypass the physical throne flow. Inventory directs players to their thrones.

Schema v7 saves per-pet ThroneID with Garden. Migration preserves valid IDs, fills available slots for older Garden booleans, resolves conflicting IDs deterministically and returns overflow to inventory without deleting pets. Equipped IDs cannot remain assigned. PowerService counts unique valid unlocked assignments; existing rarity/mutation math, Index/timed gift multipliers, mount scaling and dungeon pause remain.

All 492 Animal Pack variant models have bones. The 328 Gold/Diamond models lack their own Idle children, so occupied variants borrow their matching Normal Idle clip. ThroneManager loads/loops it through Animator only after parenting to Workspace. GardenIdleAnimator uses the existing EnemyMotion skeleton-family procedural idle when external animation playback is unavailable, with distance culling and cleanup. Native clip access is not claimed fixed; actual client bone movement was measured on placed pets. Primary API reference read 2026-10-16: https://create.roblox.com/docs/reference/engine/classes/Animator.md (LoadAnimation requires Workspace parenting).

## Verification
265 scoped checks passed: tests/throne-server-results.json 205, throne-client-results.json 42, throne-persistence-results.json 14, throne-interaction-results.json 4. Server covers all 96 tagged models/IDs, exact lock requirements, eight real service rebirths, assignment/migration/locks/failure/replay protections. Client exercised actual OpenThrone and production RPCs, state/PPS/model/popup transitions, idle bone motion and the actual Rebirth RemoteEvent. A real E press opened Throne 4's picker; a native pet-card selection placed Chupacabra and E retrieved it after returning to range. MCP mouse coordinates were offset from the native window; do not claim they selected the pet. Native artifact build/throne-picker-native.png shows the actual picker and rendered pet thumbnails; integrity verified.

Native persistence used copied production InventoryManager/GardenService, unique store FightAPet_ThroneVerify_26ebcfa5a4b34217, key p_-177003, with isolated plot/no-run/no-mount stubs. Real Save and uncached GetAsync proved unique throne IDs; production reload retained placement/retrieval/Power and rejected duplication. Lease released, unique test key removed. Normal player stores untouched; other tests used memory-only profiles/stubbed saves.

tests/verify_throne_build.py passed: 61 matching production scripts, 16,010 generated build instances, three new remotes, and 65 final Studio source/geometry/cleanup checks. Final Edit has 96 physical tagged thrones. The separate generated build creates/upgrades thrones at startup; it is not claimed to bake these new runtime pedestals into its older saved hub geometry before Play. Normal enabled ServerMain restored, temporary test controls/fixtures/camera/movement overrides removed by stopping Play and cleanup. No publishing or root fightApet.rbxl overwrite.

## Consequences and next action
Unverified: native touch/gamepad, genuine concurrent real clients, adverse service/network recovery and low-end performance/progression balance. External imported clip permissions remain a limitation; procedural idle provides motion. Not every species was visually played back individually. Next: private multiplayer/device review and progression balance before publication. Full workspace audit: THRONE_IMPLEMENTATION_STATUS.md.

## Supersession
Supersedes the uncapped Garden slots, unspecific inventory placement and rectangular info card/auto-unequip placement described in [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Garden entities and rarity Power]] and the unlimited slot portion of [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]. Existing PPS, bonuses, dungeon pause and pet retention remain. Raw Sources untouched.

Affected: [[01 - Game Projects/Fight a Pet/Systems/Safezone and Garden]], [[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth]], [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment]], [[01 - Game Projects/Fight a Pet/UI and HUD Inventory]], [[01 - Game Projects/Fight a Pet/Testing and Verification Log]].


## [2026-10-16] clarification | Pet podium design selection
The user corrected the intended object from pet throne to pet podium, then explicitly requested generated designs before implementation so they can choose. Generated a four-panel concept preview: A Classic Square, B Round Display, C Temple Stone, D Neon Hex. Preview only; no gameplay sources, saved assignments or Studio models changed in this clarification task. Selection and implementation remain pending. Preview: C:/Users/user/.codex/generated_images/01a13f89-e49f-7941-bc05-d127e706d3ac/exec-a47a912f-1e0e-43fa-9648-04c49b091675.png. Existing 12-slot/rebirth/placement behavior is the baseline to preserve; do not infer a selected design.



## [2026-10-16] implementation | Temple Stone podiums and U-shaped gardens
Geometry, arrangement and visible terminology are superseded by the selected taller Temple Stone C podium and user floor plan. Saved ThroneID/schema v7 and interaction/unlock requirements remain active. Implemented locally in Studio and the separate build. Current checks: podium-server-results.json 243, podium-client-results.json 42, podium-layout-results.json 768; earlier in this same implementation podium-persistence-results.json 14 (isolated actual backend round trip before the U-layout change). Total 1,067 scoped checks. Final podium-studio-parity-results.json has 63 matching sources plus four cleanup/model checks (67). Build contains 16,012 instances. Normal enabled ServerMain restored, test scripts/review model removed, Studio Edit. No publication. Native screenshot review was stopped by the user with Escape; MCP rendering visually showed the U layout but omits surface/billboard overlays. A final native screenshot was not captured.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Temple Stone podiums and U-shaped gardens]]

