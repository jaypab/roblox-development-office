---
type: source-analysis
scope: project
project: Annoy Your Mother
status: draft
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# Asset Index

Three preserved user screenshots are presentation references only: two lobby/menu references and the catch-rewards/results reference REF-003. See [[01 - Game Projects/Annoy Your Mother/Research/Source Inventory]] for source paths and hashes and [[01 - Game Projects/Annoy Your Mother/UI UX Documentation]] for observations. GDD v0.1 and pasted brief are preserved in Raw Sources; v0.2 Word is a compiled export.

No game meshes, scripts, animations, VFX or sounds have been inspected or imported for this game. No cross-project asset reuse is approved.

## Next reference intake
1. House and walkable lobby: overall style, rooms, hiding places, escape routes and designated cat carriers.
2. Orange/Black cats, Normal Mom and Monster Mom: appearance, scale and animation style.
3. HUD/results, transformation, grab, rescue, movement and audio references.

Record reference observations separately from proposed adaptations; do not import another game's features by association. No new art reference or asset has been selected in the core-rules approval task.

## Reference and concept intake 25 November 2026
Five new user reference PNGs preserved as REF-004 through REF-008; five generated house sheets and four generated character sheets saved with prompt provenance. [[01 - Game Projects/Annoy Your Mother/Visual References and Concepts]] links all originals/concepts. At least five house maps and map voting are now requested content direction; map names, final art and build scope are not approved by concept generation.

Five local RBXM UI templates were structurally inspected without executing their scripts. Recommend standalone MainHUD and UIverse Limited Store for user import/preview. Exact files and icon shortlist: [[01 - Game Projects/Annoy Your Mother/UI Template Selection]]. No source pack changed; no Roblox mesh/rig/UI import or asset upload performed.

## UI selection and REF-009 intake

User selected **UIverse UI Pack** and reports it is already imported. This supersedes the assistant's recommendation to prefer the standalone MainHUD pack. The previously inspected local UIverse Ready to Use HUD Kit Free.rbxm has root Model UIverse UI Pack; the exact live imported instance/version is not independently verified. On this task Studio MCP list_roblox_studios returned an empty studios array. No live UI tree, imported scripts or runtime behavior inspected; no Studio modifications.

New original [[ Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Cat costume reference/REF-009 - Upright cat costume.png]] is a costume/face-opening visual reference, not a rigged asset or an approved body choice. No UI/character source changed. [[01 - Game Projects/Annoy Your Mother/Visual References and Concepts]].

## Imported Cat candidate and UI pack observations
Actual four-legged player body confirmed. Imported white cat observed at Workspace.Cat with R6-based rig and animation references; playback and player-character integration untested. Original imported asset preserved without changes. UIverse UI Pack and Limited Store models also observed in Workspace. Both are imported source models, not verified runtime UI. [[01 - Game Projects/Annoy Your Mother/Research/2026-11-25 - Studio connection evidence.json]].


## Latest development status - cat prototype, 25 November 2026

Development started with the authorized imported-cat task. This supersedes earlier inspection-only/player-integration-unimplemented statements above for this limited scope. Workspace.Cat was cloned to StarterPlayer.StarterCharacter; original model and Animate source preserved. Standard Roblox movement/camera retained. Provisional settings: speed 10, jump-power 50, camera zoom 4–14; player avatar appearance disabled. No new runtime script sources authored.

Controlled single-client tests verified spawn, movement, loaded animation tracks and motor motion, jump/landing, camera follow and new-character respawn/camera reattachment. Physical keyboard input, mobile/controller, multiplayer, obstacles and final cat gait still require review. Nineteen imported UI demo scripts were restored to their original enabled states after isolation; UI installation is still pending. No Mom, house, rounds, economy or breed selection implemented in this step.

Studio returned to Edit as requested. Changes are in the open place; no full local place copy or cloud save completed. Local baseline/configuration/helpers and final test evidence are saved. [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]] contains measurements, paths, limits and next work. The living Markdown GDD records this implementation status; historical Word snapshots are unchanged.

## Cat jump correction - 25 November 2026

Walking accepted by user; moving-jump distortion reproduced and corrected with a neutral airborne prototype pose. Unchanged imported Animate now lives at StarterPlayer.StarterCharacterScripts.Animate (Legacy/server) to survive default-controller replacement. Walk clip and physics unchanged. Controlled moving/stationary jump and respawn passed; final Edit, UI scripts restored. Custom leap, multiplayer/latency and human visual recheck remain pending. No full place/cloud save. Latest evidence and supersession details: [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]].