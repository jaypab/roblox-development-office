---
type: source-analysis
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# MAP CONCEPT

## Confirmed map direction
User request: use the supplied photo as the map concept, with a small change adding **an audience like an arena**. This is a visual direction, not exact construction dimensions or a map-build instruction. Source: this chat, 2026-10-30.

## REF-005 — Island lobby and soccer arena reference
![[Raw Sources/Screenshots and Videos/Blade Strikers/2026-10-30 - Island arena concept/codex-clipboard-fb07741c-848b-44ef-9493-41c89109cefc.png]]
- Original filename/format: `codex-clipboard-fb07741c-848b-44ef-9493-41c89109cefc.png`, PNG, 866 × 492, 568,273 bytes.
- Original location: `C:\Users\user\AppData\Local\Temp\codex-clipboard-fb07741c-848b-44ef-9493-41c89109cefc.png`.
- Unchanged preserved copy: [[Raw Sources/Screenshots and Videos/Blade Strikers/2026-10-30 - Island arena concept/codex-clipboard-fb07741c-848b-44ef-9493-41c89109cefc.png]]. SHA-256: `2ab8aa7710765d98a102e15635969ad58dfe43cadf57845400ab49e0d65b4e49`.
- Received/entire static image inspected: 2026-10-30 (Asia/Manila). Creator/original game/version/permissions unknown.

## Direct observations
A stylized green foreground island sits in blue water. Blocky trees and raised terrain border a gray plaza/path; an orange-roofed SHOP and three colored chest-like objects appear near its upper side. A separate raised green soccer pitch occupies the rear area, with white perimeter markings, a gray edge, blocky terrain/trees and a waterfall behind it. A water channel separates the front plaza from the field area. Small side boards are visible. A sign reads BREAK ANKLES; that reference branding is not a request to adopt it. Exact bridge/teleport routes, field measurements, collision, team spawns and goal geometry cannot be established from this single image.

## User-requested change
Add an arena audience/stands around the pitch. NPC simulation, crowd quantity, seating style, crowd audio and animation are not specified. The image does not itself show completed stadium seating, so audience details are a design addition.

## Proposed spatial adaptation — not finalized
- Front island: shared lobby/waiting/shop area using the reference's overall visual language.
- Rear field: keep the pitch readable and place spectator stands outside its play boundaries, with clear sightlines.
- Protect field access so unselected players can wait without interfering; exact barrier/teleport/spectating approach remains open.
- Keep low-poly trees, water and waterfall as environmental framing; use original Blade Strikers branding.
No fixed map footprint, exact copy of another game's geometry, prop count or navigation method is selected. Whether 3v3 and 5v5 share a field size remains open.

## Implementation evidence and limits
The inspected authored target Workspace contains Baseplate/SpawnLocation/Camera/Terrain and Swords. No island arena implementation is claimed. No map parts or crowd were created. This PNG cannot establish performance, lighting behavior or mobile readability.

Related: [[01 - Game Projects/ANIME SOCCER/CORE GAME CONCEPT]] · [[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]] · [[01 - Game Projects/ANIME SOCCER/REFERENCE MATERIALS]] · [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Voted team matches and style-sword progression]].

## [2026-10-31] Map Refinement, Themed Arenas, and Lobby Enhancement
Implemented based on `ReplicatedStorage.BladeStrikersAssets['Map Reference']`:
- **Lobby Enhancement**:
  - `STUD PACK` models integrated: Shop (`Blade & Gear Depot`), outdoor seating lounge with sofas, park benches, campfire, picnic tables, street lamps, decorative shrubs, and trash receptacles.
  - Grand entrance archway (`Blade Strikers Arena`) with torchlight promenade connecting the lobby to the stadium entrance.
  - Elemental pedestal lighting (Fire Orange, Water Cyan, Beast Green) on style select pedestals.
- **Themed Arena System (Player Voted)**:
  - `Ice Terain` from `All Models` adapted and curated into the **Mount Sagiri Glacier** arena theme:
    - Frosted ice pitch with crystalline markings and blue goalposts.
    - Glacier mountain backdrop, ice crystal spires (`Hyper`), and snowman decorations.
    - Soft falling snow particle weather volume over the pitch.
  - Built additional themes: **Mount Fujikasane Shrine** (moonlit wisteria night with drifting petals) and **Demon Forge Caldera** (volcanic magma pitch with floating embers).
  - Controlled dynamically via `ArenaThemeService.ApplyTheme(themeId)`. All themes preserve the authoritative 300x176 stud pitch dimensions and physics consistency.

## [2026-10-30] Larger stadium implemented
[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Larger arena and faster animated running]] — User requested a larger real-arena feel. Prototype pitch is 300 x 176 studs, with four six-row covered stands, static audience, floodlights, stadium scoreboards and a separate lobby. Dimensions/art remain adjustable. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-30 - Playable prototype larger stadium and animated running]].

## [2026-11-03] Lobby and starter-policy refinement
Current user-approved refinement supersedes the earlier three-starter policy:
only Fire and Water are newly granted; Beast is a1,500-coin shop unlock. Existing
valid ownership is preserved. The reference lobby now has supplied-asset shops,
physical chest prompts, local slash mannequins, and only Wins/Time Played/Donators
floating boards. Seven Developer Products are verified for this universe; Studio
purchases remain disabled and no live purchase/cloud/global proof is claimed.
245 geometry/120 private checks,69 source parse and17 exact source matches pass.
The current large lobby HUD remains the next refinement. Originals are archived.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Reference lobby and verified donation products]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Fire Water starters and paid Beast]].
