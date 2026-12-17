---
type: system
scope: project
project: Annoy Your Mother
status: draft
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# Technical Architecture

GDD Section 10 proposes CatProgressionService, CatAbilityService, breed/ability configs, CatHUDController, round/Mom systems and a reward/economy system. User brief calls for server-authoritative important gameplay, persistence and compatible inputs. These are recommendations and requested engineering principles, not inspected modules.

Confirmed role requirement: Exactly one player controls Mom; all other participating players are cats, up to 10 total. Four participants means three cats and one Mom; 10 means nine cats and one Mom. The minimum required to start is four players, with a 30-second countdown. The role system must represent a human Mom in both forms. Earlier AI-routine suggestions need redesign; no AI fallback is approved. Mom selection is random, avoiding the prior Mom when another eligible player is available. Mom disconnect ends the match without a winning side and pays eligible participation rewards; rejoining cats retain capture state.

Lobby presentation does not select server architecture. A walkable lobby and house in one running server are recommended; separate Places/global matching remain unapproved alternatives. No Roblox API integration or networking design has been implemented or verified. Consult current official documentation when technical planning begins.

[[01 - Game Projects/Annoy Your Mother/Game Design Document]] · [[01 - Game Projects/Annoy Your Mother/Systems Index]].

## Approved requirements for later implementation

The accepted design includes three-second rescue holds at cat carriers, three-second capture protection after rescue/join, safe joining with unchanged timers, Monster-only short-range grab/cooldown, anger reset each Chaos Time, free starter Orange Cat and coin-unlock Black Cat. Exact formulas, data structures, APIs and tests have not been implemented or verified. [[01 - Game Projects/Annoy Your Mother/Game Design Document]] Section 8.9.


## Latest development status - cat prototype, 25 November 2026

Development started with the authorized imported-cat task. This supersedes earlier inspection-only/player-integration-unimplemented statements above for this limited scope. Workspace.Cat was cloned to StarterPlayer.StarterCharacter; original model and Animate source preserved. Standard Roblox movement/camera retained. Provisional settings: speed 10, jump-power 50, camera zoom 4–14; player avatar appearance disabled. No new runtime script sources authored.

Controlled single-client tests verified spawn, movement, loaded animation tracks and motor motion, jump/landing, camera follow and new-character respawn/camera reattachment. Physical keyboard input, mobile/controller, multiplayer, obstacles and final cat gait still require review. Nineteen imported UI demo scripts were restored to their original enabled states after isolation; UI installation is still pending. No Mom, house, rounds, economy or breed selection implemented in this step.

Studio returned to Edit as requested. Changes are in the open place; no full local place copy or cloud save completed. Local baseline/configuration/helpers and final test evidence are saved. [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]] contains measurements, paths, limits and next work. The living Markdown GDD records this implementation status; historical Word snapshots are unchanged.

## Cat jump correction - 25 November 2026

Walking accepted by user; moving-jump distortion reproduced and corrected with a neutral airborne prototype pose. Unchanged imported Animate now lives at StarterPlayer.StarterCharacterScripts.Animate (Legacy/server) to survive default-controller replacement. Walk clip and physics unchanged. Controlled moving/stationary jump and respawn passed; final Edit, UI scripts restored. Custom leap, multiplayer/latency and human visual recheck remain pending. No full place/cloud save. Latest evidence and supersession details: [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]].