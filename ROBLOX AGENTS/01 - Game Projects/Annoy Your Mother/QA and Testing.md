---
type: test
scope: project
project: Annoy Your Mother
status: draft
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# QA and Testing

Documentation verification on 25 November 2026: compiled v0.2 rendered through background Word export after packaged LibreOffice renderer reported missing soffice.exe; all 10 rendered pages inspected. Two image references embedded; decision labels checked. Raw source copies use SHA-256 equality, and new vault wiki-links are checked for target existence during ingestion.

Runtime implementation status: **not-assessed**. No Studio, multiplayer, economy, performance or device tests ran. These document checks do not demonstrate working gameplay.

[[01 - Game Projects/Annoy Your Mother/Research/Source Inventory]] · [[01 - Game Projects/Annoy Your Mother/Current State]].


## Latest development status - cat prototype, 25 November 2026

Development started with the authorized imported-cat task. This supersedes earlier inspection-only/player-integration-unimplemented statements above for this limited scope. Workspace.Cat was cloned to StarterPlayer.StarterCharacter; original model and Animate source preserved. Standard Roblox movement/camera retained. Provisional settings: speed 10, jump-power 50, camera zoom 4–14; player avatar appearance disabled. No new runtime script sources authored.

Controlled single-client tests verified spawn, movement, loaded animation tracks and motor motion, jump/landing, camera follow and new-character respawn/camera reattachment. Physical keyboard input, mobile/controller, multiplayer, obstacles and final cat gait still require review. Nineteen imported UI demo scripts were restored to their original enabled states after isolation; UI installation is still pending. No Mom, house, rounds, economy or breed selection implemented in this step.

Studio returned to Edit as requested. Changes are in the open place; no full local place copy or cloud save completed. Local baseline/configuration/helpers and final test evidence are saved. [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]] contains measurements, paths, limits and next work. The living Markdown GDD records this implementation status; historical Word snapshots are unchanged.

## Cat jump correction - 25 November 2026

Walking accepted by user; moving-jump distortion reproduced and corrected with a neutral airborne prototype pose. Unchanged imported Animate now lives at StarterPlayer.StarterCharacterScripts.Animate (Legacy/server) to survive default-controller replacement. Walk clip and physics unchanged. Controlled moving/stationary jump and respawn passed; final Edit, UI scripts restored. Custom leap, multiplayer/latency and human visual recheck remain pending. No full place/cloud save. Latest evidence and supersession details: [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]].