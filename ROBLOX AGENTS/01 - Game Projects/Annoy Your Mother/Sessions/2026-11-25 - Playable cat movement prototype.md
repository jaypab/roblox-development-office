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

# Playable cat movement prototype

User asked to proceed with development after confirming actual four-legged cats; later explicitly authorized finishing checks and returning to Edit. This session implements that first scoped task, not the entire game or a completed pipeline section.

## Implementation and evidence

Studio place Annoy your mom, place ID 105169976116855, universe 10778948306. Clone of Workspace.Cat installed as StarterPlayer.StarterCharacter with AYMPrototype=cat-movement-v1. Original rig/Animate source preserved. Default controls/camera used; settings are provisional, not approved final balance: speed10, jump-power50, Classic camera zoom4–14, player avatar appearance disabled.

Controlled Humanoid input in one Play client measured 19.794 studs walking over two seconds, maximum horizontal speed10.138, motor motion and loaded walk clip. Jump rose7.487 studs with Jumping/Freefall/Landed/Running transitions and playing clips. Respawn created a new tagged cat at health100 and camera reattached. Inspected server logs contained no errors. Final Edit readback confirmed source preservation, exact restoration of all19 imported UI demo script enabled states, zero restoration markers and no runtime QA fixtures. These are analyst-transcribed tool observations, not an exported place.

Final structured evidence: [[01 - Game Projects/Annoy Your Mother/Research/2026-11-25 - Cat movement verification.json]]. Local setup and verification files: C:\roblox stuff\game\Annoy your mother\prototype. Local HANDOFF.md describes the checkpoint. UI source models remain imported in Workspace, not installed as game HUD.

## Limitations and next work

Physical keyboard automation stopped on a native user-input guard; controlled movement checks do not prove the keyboard path. Mobile/controller, multiplayer, obstacles/hiding and final gait quality remain unverified. This uses the source white cat; Orange/Black appearance and selection are pending. Mom, house, rounds, capture/rescue, progression and rewards were not implemented here.

Studio is in Edit. No cloud save/publish or full .rbxl copy completed. Download a Copy did not complete after a native popup target guard. Baseline/settings/setup/restore helpers are durable local files; open-place changes are not a verified saved full-place checkpoint.

Next: review cat control/gait feel, then scope the first-house blockout around this body. Before authored gameplay scripts, configure disk-based code tools; Rojo/Lune/Selene/StyLua were not found in inspected locations, and no corresponding check passes are claimed. Five-map content target remains. See [[01 - Game Projects/Annoy Your Mother/Current State]] and [[01 - Game Projects/Annoy Your Mother/Feature Backlog]].
## Moving-jump correction follow-up - 25 November 2026

User visually accepted walking and reported the moving jump looked wrong. Controlled comparison reproduced human R6 airborne front-leg rotation of roughly90–138 degrees. The jump/fall Animation objects now use the existing neutral clip180435571, retaining walk180426354, speed10 and jump power50. This is a neutral prototype airborne pose, not a finished bespoke cat leap.

Fresh-spawn inspection found Roblox had replaced the original legacy Script inside StarterCharacter with a default LocalScript. Final configuration moves the unchanged imported Animate script to StarterPlayer.StarterCharacterScripts.Animate, retaining Legacy context. A Client-context trial ran in the starter container too and was rejected. Final runtime has one Animate controller; neutral references survive respawn. This imported server animation prototype still requires multiplayer/latency validation before architecture sign-off.

Final controlled moving jump after respawn: rise7.487 studs, distance21.042 studs across the2.1-second probe; stationary jump rise7.485. Landed and resumed walking, health100, camera reattached; final clean Play console empty. Original Workspace.Cat/source unchanged; all19 temporarily paused UI scripts restored and markers removed. Studio returned to Edit. Physical-input/device tests and human review of the new pose remain pending. No full place/cloud save performed. Earlier first-pass results prove motion/playback only, not visually correct airborne animation or use of the imported controller.

Evidence: [[01 - Game Projects/Annoy Your Mother/Research/2026-11-25 - Cat moving jump fix.json]]. Local files: prototype/fix-cat-airborne-pose.luau, prototype/cat-settings.json, prototype/verification/cat-moving-jump-fix.json and HANDOFF.md in C:\roblox stuff\game\Annoy your mother.

Official sources accessed25 November2026: https://create.roblox.com/docs/reference/engine/classes/StarterCharacterScripts and https://create.roblox.com/docs/scripting/locations explain default animation replacement and client-script starter-container execution. These docs guide interpretation; runtime probes above establish this prototype's actual behavior. Next: user review of moving jump, then first-house scope; final custom leap and client-animation migration remain future work.