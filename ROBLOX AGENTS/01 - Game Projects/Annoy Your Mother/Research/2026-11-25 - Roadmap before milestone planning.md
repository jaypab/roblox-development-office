---
type: guide
scope: project
project: Annoy Your Mother
status: draft
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# Development Roadmap

## Current stage
Core multiplayer/round choices and all nine recommended defaults were approved by the user on 25 November 2026. This is design approval, not implementation evidence or blanket approval of the full MVP.

## Next sequence
1. Collect/approve references for house and walkable lobby, characters, then presentation and sound.
2. Resolve remaining details needed for a scoped playable prototype; define dependencies and expected behavior.
3. Implement the agreed prototype scope when authorized, then test and refine against the approved GDD.

Existing screenshots remain references. No new art, code, Studio work, runtime tests or full development report in this task. Unspecified values remain balance/design tasks. [[01 - Game Projects/Annoy Your Mother/Feature Backlog]] · [[01 - Game Projects/Annoy Your Mother/Current State]].

## Current reference-phase progress
Five house and four character concept sheets generated; five new user screenshots ingested. At least five house maps plus voting is the new content target. [[01 - Game Projects/Annoy Your Mother/Visual References and Concepts]]. Review/approve visual directions and inspect the two selected local UI template sources before planning the first playable. Generated concepts do not establish completed maps, rigs or full prototype approval.

## Updated pre-build focus
UIverse UI Pack chosen and user-reported imported; live verification pending because no Studio is connected. Current task is design/readiness advice only, not a request to launch a build section or authorize implementation. Next choices: player cat body, camera/control, first-house layout and first-playable scope. Original user workflow remains the authority; no full build, section approval or publish status is inferred. Character rigs/animations are assets still to produce after choosing the body. One-house-first is a recommendation, not reduction of the five-map content target.

## Connection and body decision follow-up
Actual four-legged cats confirmed; Studio MCP connected to Annoy your mom (place 105169976116855) in Edit. Cat and both GUI source pack models observed read-only; cat animation/player behavior and UI integration untested. No build section started or approved by this connection check. Next: authorize scoped cat-control/animation/camera validation before map sizing and the playable loop. [[01 - Game Projects/Annoy Your Mother/Research/2026-11-25 - Studio connection evidence.json]].


## Latest development status - cat prototype, 25 November 2026

Development started with the authorized imported-cat task. This supersedes earlier inspection-only/player-integration-unimplemented statements above for this limited scope. Workspace.Cat was cloned to StarterPlayer.StarterCharacter; original model and Animate source preserved. Standard Roblox movement/camera retained. Provisional settings: speed 10, jump-power 50, camera zoom 4–14; player avatar appearance disabled. No new runtime script sources authored.

Controlled single-client tests verified spawn, movement, loaded animation tracks and motor motion, jump/landing, camera follow and new-character respawn/camera reattachment. Physical keyboard input, mobile/controller, multiplayer, obstacles and final cat gait still require review. Nineteen imported UI demo scripts were restored to their original enabled states after isolation; UI installation is still pending. No Mom, house, rounds, economy or breed selection implemented in this step.

Studio returned to Edit as requested. Changes are in the open place; no full local place copy or cloud save completed. Local baseline/configuration/helpers and final test evidence are saved. [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]] contains measurements, paths, limits and next work. The living Markdown GDD records this implementation status; historical Word snapshots are unchanged.

## Cat jump correction - 25 November 2026

Walking accepted by user; moving-jump distortion reproduced and corrected with a neutral airborne prototype pose. Unchanged imported Animate now lives at StarterPlayer.StarterCharacterScripts.Animate (Legacy/server) to survive default-controller replacement. Walk clip and physics unchanged. Controlled moving/stationary jump and respawn passed; final Edit, UI scripts restored. Custom leap, multiplayer/latency and human visual recheck remain pending. No full place/cloud save. Latest evidence and supersession details: [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]].