---
type: session
scope: project
project: Annoy Your Mother
status: active
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# Current State

## Confirmed design

Walkable lobby; maximum 10 players; exactly one player Mom and everyone else cats. Four cycles per match, each one-minute Chaos Time plus three-minute Monster Hunt, 16 scheduled active minutes. Mom stays for the entire match. Mom wins early when all cats are simultaneously captured; Cats win after the fourth hunt with at least one free. Any-phase active joining is allowed within the cap. Capture persists between cycles until teammate rescue.

| Rule | Accepted requirement |
| --- | --- |
| Cats victory | At least one cat remains free after the fourth hunt. Earlier hunts do not independently award Cats a match victory. |
| Capture/rescue | Captured cats are held in designated cat carriers. A teammate holds an interaction for 3 seconds to release one cat. Capture persists across cycles until rescue. |
| Capture protection | Rescued cats and newly joining cats receive 3 seconds of capture protection. New arrivals spawn safely; joining does not reset or extend the current timer. |
| Mom capture action | Monster Mom uses a short-range grab with a cooldown. Normal Mom cannot capture cats. Exact grab reach, hit rules and cooldown duration remain TBD. |
| Anger | Reset at the start of each Chaos Time. Mischief rebuilds anger, increasing reward potential and the upcoming hunt's difficulty. Exact effects/formulas remain balance decisions. |
| Match start | Minimum 4 players and a 30-second countdown. Readiness, AFK and countdown-drop behavior still need detailed specifications. |
| Mom selection | Randomly select an eligible player; avoid the previous Mom when another eligible player is available. The selected Mom stays for all four cycles. |
| Starter ownership | Orange Cat is granted free. Black Cat is unlocked with earned coins; its price remains TBD. |
| Departures/rejoins | If Mom disconnects, end the match with no winning side and award eligible participation rewards. Rejoining cats retain their capture state. Partial payout, reconnect window and cat-disconnect eligibility remain TBD. |

## Remaining design work
Exact grab reach/cooldown/hit rules; anger gains and hunt-difficulty/reward curves; Black Cat price; carrier positions/capacity; rescue interruption and recatch credit; captured-player activities; late-player payouts; cat departures; reconnect window; boundary-event priority; object/ability resets; final input/HUD and approved prototype scope. Approval of the nine rows does not settle these unspecified details.

## Next phase and evidence
Ready for game-reference collection in this order: house/lobby, cat and Mom characters, HUD/results/animation/audio. No new references selected or downloaded in this approval task. Reference approval precedes scoped technical planning and implementation.

Implementation status: **not-assessed**; no game code, Studio inspection or runtime tests in this task. Living vault GDD contains the approved rules; Word v0.2 is an earlier historical snapshot, unchanged. [[01 - Game Projects/Annoy Your Mother/Game Design Document]] · [[01 - Game Projects/Annoy Your Mother/Development Roadmap]].

## Visual-reference intake and concept status
Received five new references and generated nine concepts: five houses and four characters. User requested at least five map/house options and map voting. Lobby direction is now an indoor circular hub; house style and minimal HUD references are recorded. Generated designs are pending review; no final art approval, floor-plan verification or implementation.

[[01 - Game Projects/Annoy Your Mother/Visual References and Concepts]] · [[01 - Game Projects/Annoy Your Mother/UI Template Selection]]. User selected UIverse UI Pack and reports it is imported; no further template import is requested. Studio connection is now verified; imported Cat and UIverse models are observed. Actual four-legged body is confirmed. Next: approve the scoped playable-cat integration task. Remaining core balance/edge cases and prototype scope are unchanged.

## Current UI and player-body readiness

User selected **UIverse UI Pack** and reports it is already imported. This supersedes the assistant's recommendation to prefer the standalone MainHUD pack. The previously inspected local UIverse Ready to Use HUD Kit Free.rbxm has root Model UIverse UI Pack; the exact live imported instance/version is not independently verified. On this task Studio MCP list_roblox_studios returned an empty studios array. No live UI tree, imported scripts or runtime behavior inspected; no Studio modifications.

Actual four-legged cats are now confirmed by the user; the earlier costume option is not selected. Existing game concepts remain proposals pending visual review. Body type, camera/control, first-house layout and scoped prototype acceptance criteria are the principal pre-build choices; movement/grab/rescue rigs/animations and actual UI integration still need implementation. No new game code or Studio changes.

## Latest connection and imported-asset verification

Studio connection verified on 25 November 2026: place **Annoy your mom**, place ID **105169976116855**, universe ID **10778948306**, mode **Edit**. Successful read-only state/tree/property probes. Found `Workspace.Cat`, `Workspace.UIverse UI Pack` and `Workspace.UIverse Limited Store (Free)`. Current screenshot visually shows a white four-legged cat model on the baseplate; no camera, selection, model or script changes were issued.

Cat inspection: R6-based Humanoid with Animator and HumanoidRootPart, nine BaseParts including ears/tail, six Motor6Ds, enabled Animate Script and nine Animation objects/references. No StarterPlayer.StarterCharacter assigned. No animation loading/playback, locomotion, multiplayer or gameplay tests. Existing animation references are not proof of correct cat movement.

UI import is now independently observed: both pack Models are in Workspace. StarterGui inspection showed no installed MainHUD; MainHUD and Roll remain within the imported UIverse pack's StarterGui folder. Import presence does not establish runtime installation or integration. Workspace tree query was limited to 90 results, so this was not a full-place audit.

No Studio modifications, Play/Stop, uploads, save or publish action. Observation summary (analyst-transcribed from tool results, not a raw whole-place export): [[01 - Game Projects/Annoy Your Mother/Research/2026-11-25 - Studio connection evidence.json]].

The earlier no-connected-Studio note above describes the prior check and is superseded by this successful connection check. Implementation status remains not-assessed beyond this limited imported-model inspection; player integration not implemented.


## Latest development status - cat prototype, 25 November 2026

Development started with the authorized imported-cat task. This supersedes earlier inspection-only/player-integration-unimplemented statements above for this limited scope. Workspace.Cat was cloned to StarterPlayer.StarterCharacter; original model and Animate source preserved. Standard Roblox movement/camera retained. Provisional settings: speed 10, jump-power 50, camera zoom 4–14; player avatar appearance disabled. No new runtime script sources authored.

Controlled single-client tests verified spawn, movement, loaded animation tracks and motor motion, jump/landing, camera follow and new-character respawn/camera reattachment. Physical keyboard input, mobile/controller, multiplayer, obstacles and final cat gait still require review. Nineteen imported UI demo scripts were restored to their original enabled states after isolation; UI installation is still pending. No Mom, house, rounds, economy or breed selection implemented in this step.

Studio returned to Edit as requested. Changes are in the open place; no full local place copy or cloud save completed. Local baseline/configuration/helpers and final test evidence are saved. [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]] contains measurements, paths, limits and next work. The living Markdown GDD records this implementation status; historical Word snapshots are unchanged.

## Cat jump correction - 25 November 2026

Walking accepted by user; moving-jump distortion reproduced and corrected with a neutral airborne prototype pose. Unchanged imported Animate now lives at StarterPlayer.StarterCharacterScripts.Animate (Legacy/server) to survive default-controller replacement. Walk clip and physics unchanged. Controlled moving/stationary jump and respawn passed; final Edit, UI scripts restored. Custom leap, multiplayer/latency and human visual recheck remain pending. No full place/cloud save. Latest evidence and supersession details: [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]].
## Milestone roadmap created 25 November 2026

[[01 - Game Projects/Annoy Your Mother/Development Roadmap]] now defines stages0–9 with dependencies and completion checks. Stage0 is in progress: cat movement prototype exists, moving-jump visual recheck, multiplayer animation, durable full-place checkpoint and code tooling remain pending. Planned sequence: first-house blockout and Mom rig; roles/four cycles; mischief/anger; capture/rescue; joining/departures and full first-house playtest; walkable lobby/UIverse/voting; rewards/progression/saving; five finished houses/polish; release testing. One-house validation precedes expansion without reducing the confirmed five-map target. Delivery sequence is proposed; approved game rules remain unchanged and no calendar deadlines or feature completion are inferred. No Studio changes in this planning task.