---
type: session
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, development]
---
# Garden Defense Nightfall development status

Date: 2026-10-28 (Asia/Manila).

## Verified target and sources

Connected Studio place 138821549351596, universe 10773424514. Marketplace metadata returned Garden Defense: Nightfall; DataModel.Name is Place1. The user identified the open Studio place and authorized continued development.

Design authority: Garden_Defense_Nightfall_GDD.docx in this folder. Read its text and separately viewed all three embedded images: overhead map, first-person garden/zombie approach board, and HUD board. Also viewed the supplied standalone HUD PNG. No duplicate GDD was created. The four-quadrant reference must be adapted to eight plots; exact geometry remains provisional.

Vault context read: AGENTS.md, AI Instructions.md, Home.md, Master Index.md, Vault Guide.md, Knowledge Maintenance Workflow.md, Development Log.md (recent entries), Projects Index.md, Roblox Development Knowledge.md, Development Roadmap.md, Development Session Template.md. No Nightfall-specific notes existed in the inspected vault baseline. Other games were not inspected through Studio.

## Baseline audit

The connected Edit DataModel contained Terrain, Camera, Baseplate and SpawnLocation. There were no LuaSourceContainers anywhere in the inspected DataModel; ReplicatedStorage, ServerStorage and StarterPack were empty. ScreenGuis found belonged to CoreGui tooling, not an authored game HUD.

| GDD area | Baseline | After this increment |
| --- | --- | --- |
| World and plots | Missing | Partial: prototype hub, square perimeter, paths, trees, warning markers, eight gardens |
| Ownership | Missing | Server assignment, duplicate/full handling, release, ownership predicate and garden spawn implemented; scoped verification below |
| Hub safety | Missing | Hub marked SafeHub; combat protection cannot be verified before combat exists |
| Planting and crops | Missing | Sixteen placement markers plus crop/pet zones per plot; purchasing, placement, growth, harvesting and attacks missing |
| Waves and day/night | Missing | Missing; approach markers carry target PlotId, but no zombies or survival state exist |
| Melee and enemy AI | Missing | Missing |
| Pets and eggs | Missing | Missing |
| Coins, shops, repairs and recovery | Missing | Missing; core integrity attributes are geometry placeholders, not a damage/recovery system |
| Persistence and Tab leaderboard | Missing | Missing; no placeholder persistent claims or account writes |
| HUD and menus | Missing | Missing; world labels only |
| Eight-player load and devices | Unverified | Unverified; assignment simulation is not concurrent-client certification |

No pre-existing gameplay system was present to classify as broken. Full game/MVP acceptance remains incomplete.

## Implementation

- src/WorldBuilder.luau: retained in ServerStorage.NightfallWorldBuilder and invoked once in Edit to bake Workspace.NightfallWorld (413 descendants). Refuses to overwrite an existing world. Geometry is an editable blockout, not final reference-quality art.
- src/PlotRegistry.luau: ServerScriptService.PlotRegistry allocates eight plots without yielding; server-local claim/Owns/release methods. There are no client mutation remotes. Future planting/harvest/repair handlers must validate ownership themselves.
- src/NightfallServer.server.luau: ServerScriptService.NightfallServer handles joins, existing players, character spawns and disconnect cleanup. The ninth player is rejected if all plots are occupied.
- Original baseplate retained. SpawnLocation moved from (0,0.5,0) to (0,2,18); original position retained as NightfallOriginalPosition attribute. Ground raised 0.1 studs above the original baseplate to avoid overlapping surfaces.
- No survival balance, Sunflower role, pet limits, breach penalties, Highest Day update semantics or reconnect policy was finalized.

## Actual verification

62 assertions passed against a detached clone of the actual eight-garden hierarchy using the installed registry: all assignments distinct, duplicate claims stable, correct ownership accepted, non-owner rejected, sixteen tiles per plot, matching approach IDs, full allocation rejection, release/reassignment, repeated old release, other garden integrity preserved and original plots left unclaimed.

Fresh Studio Play with actual player jayycreation passed four checks: plot ownership, matching recorded spawn plot, initial spawn at (-110,4.65,-84), and a collidable floor at Plot01.PlotGround. This proves one real client join/spawn, not eight real clients. Spawn position is recorded immediately because the player can subsequently move.

Two earlier diagnostic checks failed: one assumed the player's current position would still equal the spawn location; another raycast hit the intentionally non-collidable entry marker. The final check records initial placement and uses RespectCanCollide. These were verification-method corrections; no claim is made that every navigation route was walked. Console contained plugin loading messages and those agent-generated assertion traces; no independent production-script runtime error was observed in the inspected output.

Overhead MCP capture visually inspected. Original gray ground overlap was found and corrected. Map retains a square boundary and circular hub; plot arrangement uses two banks of four for this prototype. Final art, reference fidelity, eight-player pathing/load, mobile and controller testing are pending.

No DataStore/API key, backend profile transaction or publishing was used. Studio session changes and source files exist; cloud publication and a saved .rbxl artifact are not verified.

## Recommended next increment

Review blockout spacing in Play, then implement the Phase 2 Walker/melee prototype with explicit garden/wave ownership and bounded navigation. Before a full survival controller, settle the unresolved wave-completion/Highest Day and reconnect rules. Test the Day31/Day1/Day12 reset example when actual waves exist. Do not mark it passed based on plot assignment tests.

API context checked 2026-10-28: Roblox Players lifecycle documentation, https://create.roblox.com/docs/reference/engine/classes/Players. Follow-up code must also inspect current API documentation for its own affected systems.

Final Edit verification: all three installed sources match the local implementation; eight original plots are unclaimed after Play, 413 world descendants. [[01 - Game Projects/Garden Defense Nightfall/Project Overview]]
