---
type: feature
scope: project
project: Annoy Your Mother
status: draft
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# Feature Backlog

## Design and reference tasks remaining
- Collect and approve house/lobby, cat/Mom and presentation references.
- Define exact grab reach/cooldown and hit behavior; anger/difficulty/reward balance; Black Cat price.
- Place carriers and define capacity, rescue interruption/range, repeated capture credit and captured-player activities.
- Specify cat departures, reconnect window, late-player reward eligibility, simultaneous-event ordering and round cleanup.
- Decide object/ability state between cycles, input/HUD and first playable prototype scope.

The nine recommendations approved on 25 November 2026 are accepted requirements in [[01 - Game Projects/Annoy Your Mother/Game Design Document]] Section 8.9, not unresolved choices or completed implementation. [[01 - Game Projects/Annoy Your Mother/Development Roadmap]].

## Immediate pre-prototype choices
- Confirmed: actual quadrupedal cats. Inspect/adapt the imported Workspace.Cat candidate for player control when authorized.
- Lock intended camera/control approach and first-house layout around the body dimensions.
- Approve first-playable scope and initial mischief behavior; use explicitly provisional tunables for balance testing.
- UIverse UI Pack and Limited Store import presence is now verified in Workspace; runtime installation/behavior still requires integration and tests.
- Build/verify actual character rigs and animations; the generated PNGs are concept art.

Proposed first playable: one house, Orange/Black breed presentation, one Mom role and the approved chaos/hunt/capture/rescue/result loop before expanding the remaining maps. Exact ability/economy/test scope still needs agreement. Five-map target remains unchanged.


## Latest development status - cat prototype, 25 November 2026

Development started with the authorized imported-cat task. This supersedes earlier inspection-only/player-integration-unimplemented statements above for this limited scope. Workspace.Cat was cloned to StarterPlayer.StarterCharacter; original model and Animate source preserved. Standard Roblox movement/camera retained. Provisional settings: speed 10, jump-power 50, camera zoom 4–14; player avatar appearance disabled. No new runtime script sources authored.

Controlled single-client tests verified spawn, movement, loaded animation tracks and motor motion, jump/landing, camera follow and new-character respawn/camera reattachment. Physical keyboard input, mobile/controller, multiplayer, obstacles and final cat gait still require review. Nineteen imported UI demo scripts were restored to their original enabled states after isolation; UI installation is still pending. No Mom, house, rounds, economy or breed selection implemented in this step.

Studio returned to Edit as requested. Changes are in the open place; no full local place copy or cloud save completed. Local baseline/configuration/helpers and final test evidence are saved. [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]] contains measurements, paths, limits and next work. The living Markdown GDD records this implementation status; historical Word snapshots are unchanged.

## Cat jump correction - 25 November 2026

Walking accepted by user; moving-jump distortion reproduced and corrected with a neutral airborne prototype pose. Unchanged imported Animate now lives at StarterPlayer.StarterCharacterScripts.Animate (Legacy/server) to survive default-controller replacement. Walk clip and physics unchanged. Controlled moving/stationary jump and respawn passed; final Edit, UI scripts restored. Custom leap, multiplayer/latency and human visual recheck remain pending. No full place/cloud save. Latest evidence and supersession details: [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]].
## Milestone roadmap created 25 November 2026

[[01 - Game Projects/Annoy Your Mother/Development Roadmap]] now defines stages0–9 with dependencies and completion checks. Stage0 is in progress: cat movement prototype exists, moving-jump visual recheck, multiplayer animation, durable full-place checkpoint and code tooling remain pending. Planned sequence: first-house blockout and Mom rig; roles/four cycles; mischief/anger; capture/rescue; joining/departures and full first-house playtest; walkable lobby/UIverse/voting; rewards/progression/saving; five finished houses/polish; release testing. One-house validation precedes expansion without reducing the confirmed five-map target. Delivery sequence is proposed; approved game rules remain unchanged and no calendar deadlines or feature completion are inferred. No Studio changes in this planning task.