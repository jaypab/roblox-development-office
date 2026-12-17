---
type: verification
scope: project
project: "Fight a Pet"
status: verified-locally
date: 2026-10-17
---

# Map Presentation Fix 2026-10-17

Map presentation fix â€” 2026-10-17

Confirmed additional cause beyond label clutter: the temple foundation was at approximately (0, 1.5, 213.818), an offset of (0, 3, 273.818) from the canonical (0, -1.5, -60). Some independently generated stations/leaderboard remained at canonical coordinates, while spawns and visible temple had moved. Gameplay hub bounds and dungeon lanes still use canonical coordinates. Normalized existing temple geometry back to those coordinates in Edit and added idempotent WorldBuilder.Normalize before startup migrations. Existing canonical index, merchant and leaderboard objects are preserved; merchant position is ensured on startup. No podium layout, pet facing, economic or save-schema changes.

GardenLabelController handles client distance scaling, near details, compact distant names, fade-out, rectangle overlap suppression, owner-only near lock requirements, streamed additions/removals and hiding in dungeon/run. Garden tags respect 3D occlusion. Vendor tags use world-scaled text with an 80-stud range. ThroneManager migrates existing podium labels without rebuilding podium geometry. ThroneController initializes the new presentation module. Package now contains 72 production sources.

Verification: tests/map-geometry-results.json and tests/map-label-results.json contain actual Studio runtime results (isolated test profiles; no InventoryManager/DataStore initialization). Repeated Build keeps all 96 podiums fixed and all 8 spawns inside gameplay bounds. Synthetic moved/rotated geometry normalizes correctly, preserves canonical stations, and is idempotent. Actual client checks cover nearby details, compact/far labels, overlap suppression, foreign locks, owner nearby locks, dungeon/return and stream-out/return registration. Screenshots: build/map-garden-near.jpg and build/map-garden-wide.jpg. Final close/wide captures deliberately use a controlled camera and disabled ClientMain to isolate the production label controller; an earlier native window observation included the normal client initialization and mounted dragon. This is not a phone/multiplayer test.

Rollback evidence: build/map-presentation-before.json contains original sources; build/map-normalization-before.json contains the original foundation/pivot and canonical exception transforms. Temporary fixtures removed, ServerMain and ClientMain re-enabled, Studio returned to Edit. No publication or root fightApet.rbxl overwrite.

Riding audit remains paused. RIDE_AUDIT_RESUME.md remains the continuation checkpoint; old audit source/build parity was historical (71 sources) and will need refreshing against the current 72-source package when resumed.

Vault consulted: AI Instructions, Home, Master Index, Development Log, Fight a Pet Project Overview, Current Development State, Safezone and Garden, Known Issues and Bugs, and Technical Architecture. Roblox BillboardGui API reference checked 2026-10-17: https://create.roblox.com/docs/reference/engine/classes/BillboardGui .


![[Attachments/Map Presentation 2026-10-17/map-garden-near.jpg]]

![[Attachments/Map Presentation 2026-10-17/map-garden-wide.jpg]]
