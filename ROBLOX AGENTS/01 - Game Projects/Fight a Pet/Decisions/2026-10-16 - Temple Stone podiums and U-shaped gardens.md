---
type: decision
scope: project
project: Fight a Pet
status: accepted
created: 2026-10-16
updated: 2026-10-16
---
# Temple Stone podiums and U-shaped gardens

## Context and decision
User selected taller concept C (Temple Stone), then supplied Downloads/podium arrangement.png and requested enhanced garden design and arrangement. Built four-stud-high, ten-stud-square cream stone podiums with gold caps/feet, emerald inlays, meander panels and two-digit plaques. Twelve numbered podiums form a U: 1-5 across the back, 6-7 on the far side, 8-12 returning across the front. Each garden is 70 x 58 studs on a 74 x 64 foundation, with a twelve-stud-wide entrance, paved promenades, gold path edges, low stone curbs, emerald corner caps, laurel planters and flowers. Opposing plots mirror X to face the shared hub. Existing owner-sign instance and spawn remain functional; legacy overlapping plot decor is removed in place without rebuilding the hub.

## Compatibility and consequences
Four default slots and Rebirth 1-8 unlocks, maximum twelve, saved assignments, placement/retrieval validation, rarity Power and client idle/popups remain. Visible wording is Podium; physical models are Podium1..12 with PodiumID, GardenPodium tag and compatibility ThroneID/GardenThrone tag. Internal module names, OpenThrone remote and schema v7 ThroneID are deliberately retained for saved-data compatibility. GardenDesign upgrades existing plots idempotently; WorldBuilder invokes it for existing and fresh worlds. ThroneManager geometry version 3 replaces former models and recreates occupied models on their new tops without changing saved IDs.

## Evidence
Implemented locally in Studio and the separate build. Current checks: podium-server-results.json 243, podium-client-results.json 42, podium-layout-results.json 768; earlier in this same implementation podium-persistence-results.json 14 (isolated actual backend round trip before the U-layout change). Total 1,067 scoped checks. Final podium-studio-parity-results.json has 63 matching sources plus four cleanup/model checks (67). Build contains 16,012 instances. Normal enabled ServerMain restored, test scripts/review model removed, Studio Edit. No publication. Native screenshot review was stopped by the user with Escape; MCP rendering visually showed the U layout but omits surface/billboard overlays. A final native screenshot was not captured.

Unverified: final native full-overlay screenshot, genuine concurrent clients, phone/gamepad, low-end performance, natural balance and fresh generated-place launch. External imported animation permissions remain unresolved; earlier fallback motion checks remain scoped evidence. Next: visually review in native Studio and run private multiplayer/device checks before publication.

## Supersession
Supersedes the chair geometry, 3-by-4 arrangement and user-facing throne terminology in [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Numbered Garden throne states]]. That decision's ownership, saved IDs, four default/eight rebirth unlocks and interaction requirements remain active. Selection supersedes the earlier pending design state recorded in Development Log.

## Affected documentation
[[01 - Game Projects/Fight a Pet/Systems/Safezone and Garden]]
[[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth]]
[[01 - Game Projects/Fight a Pet/Current Development State]]
[[01 - Game Projects/Fight a Pet/Technical Decisions]]


## [2026-10-16] correction | Garden pets face the road
User requested pets face the road after inspecting the garden screenshot. GardenLayout.Facing now gives podiums 1-5 inward +Z, 8-12 inward -Z, and 6-7 toward the entrance (-X on right plots, +X on left plots). ThroneManager rotates the cloned pet before welding and gives GardenRoot the same rotation. GardenFacingVersion=1 recreates older occupied visuals on the next render; saved pet IDs/slots and profile data are unchanged.

Verified in an isolated session-only Studio run: tests/garden-facing-results.json has 224 passing checks across all 96 positions and Normal/Gold/Diamond Cat examples, including real head-to-root direction for Normal cats and unchanged podium transforms/weld attachment. This is scoped directional/model verification, not every species' visual playback. The earlier 1,067 podium/garden behavior results were retained and not rerun during this correction. All 63 final Studio sources match the package, with 4 cleanup/model checks (67 total); separate build refreshed with 16,012 instances. Test fixture removed, normal ServerMain restored, Studio Edit. No publication or native screenshot capture. Next: inspect the garden in normal Play; full device/multiplayer and external animation-permission review remain as previously documented.

Files changed: src/GardenLayout.luau, src/ThroneManager.luau, build/scripts.json, build/fightApet-current.rbxl, source hashes/parity results; added tests/garden_facing.server.luau and tests/garden-facing-results.json. Relevant vault context read: AI Instructions, Home, Master Index, Development Log, Fight a Pet Project Overview, Current Development State, Safezone and Garden, and Temple Stone podiums and U-shaped gardens decision.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Temple Stone podiums and U-shaped gardens]]

