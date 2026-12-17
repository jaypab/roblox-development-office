---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-31
updated: 2026-10-31
---

# High sword jump and VFX â€” 31 October 2026

User requested jump animation/VFX, then explicitly requested higher jumping. Prototype JumpHeight is now **10 studs**, previously 6; JumpPower is 63 for avatars using power mode, previously 45. PlayerService reads both from PrototypeSettings and still freezes both to zero during frozen phases. Dash/shot/possession rules and approved run/hold/swing assets remain unchanged. Existing height bounds accommodate this jump.

Created BladeStriker_Jump with seven FK keys, 0.6 seconds, asymmetric tucked legs, sword held up outside torso, descent extension and bent-knee recovery. Root displacement is not authored. Runtime JumpPose samples native Humanoid airborne state and vertical velocity: ascent holds the airtime pose, descent uses the extended pose, and landing uses a 0.16-second recovery then fades out. Dash overrides the full body; swing/control retain upper-body priority; held-charge upper-body blending still wins over jump arms. Running resumes after landing. Both Motor6D and AnimationConstraint rigs use the existing joint map. R6 practice bots retain their existing movement presentation.

Effects observes native Jumping transitions once per jump on each viewer, with debouncing and character cleanup. It clones the preserved VFX.jump takeoff burst and VFX.JumpTrails, using bounded particles and locally welded, massless trail carriers. Trails stop after a bounded 1.1 seconds and Debris removes models at 1.6 seconds. Cosmetic observation cannot change jump physics, possession or ball results. The generic owned effects are shared by current styles; a future style-specific Jump/JumpTrails part resolves first if present. No new competitive jump mechanic or remote was introduced.

Changed sources: src/Client/ActionAnimation.luau, src/Client/Effects.luau, src/Server/PlayerService.luau, src/Shared/PrototypeSettings.luau. Added src/Client/JumpPose.luau. Backups: ServerStorage.BladeStrikersArchive.BeforeJump20261031 and exports/qa/backups/pre-jump-full-2026-10-31.json. All five modules compiled and matched the guarded payload in exports/qa/jump-final-sources-2026-10-31.json.

Blender baked and rendered 38 frames from two views at 30 FPS. Maximum joint-anchor error 1.192093e-7 studs. The finished GIF was decoded and inspected: knees tuck and extend, raised sword stays outside torso, recovery returns toward rest. GIF preview uses 40ms display frames, slightly slower than gameplay; identical holds merge into 16 GIF frames while preserving 760ms total preview duration. The earlier assertion demanding 19 encoded GIF frames failed because Pillow merged identical frames; encoding verification now checks original rendered-frame count and exact total GIF duration. Pose tolerances were not relaxed. Owned jump burst was frozen after natural emission and inspected in Studio (JumpBurstReview); the screenshot only establishes that the white ring renders, not full moving trail quality.

**31 live one-client checks passed**, including 98 authored-key matches (max matrix error 2.94688e-8), sequence load at 0.6 seconds, native jumps with observed peak gains of 10.1249â€“10.1309 studs, airborne posing and burst/trails for Fire/Water/Beast, airborne swing, clean landing recovery, return to running and VFX cleanup. An initial Humanoid.Jump=true probe did not launch under the current controller; the final probe uses the engine Jumping state transition, without setting position or jump velocity. This verifies native jump physics, not physical Space input. **22 actor regression checks passed**, preserving frozen-phase and action validation behavior. Evidence: exports/qa/jump-2026-10-31.json. No real-network or human visual/feel approval claimed. No multiple clients launched.

Exportable sequence: ReplicatedStorage.BladeStrikersAssets.CharacterAnimations.BladeStriker_Jump. Runtime uses saved FK data and requires no uploaded animation ID. No ID invented or asset uploaded. Files: assets/animations/Jump/jump.json, Jump.blend, Jump.gif, gif-verification.png and render-report.json; tools/author_jump.py, render_jump.py, encode_jump.py and qa/JumpClient.client.luau. Temporary QA and previews removed. Studio left in single-client Play/practice for user review. No publishing or cloud-save completion claim.
