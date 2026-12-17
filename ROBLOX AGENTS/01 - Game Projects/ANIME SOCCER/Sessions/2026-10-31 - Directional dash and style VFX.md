---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-31
updated: 2026-10-31
---

# Directional sword dash â€” 31 October 2026

Created four 0.36-second dash poses: forward, backward, left and right. Each has six FK beats, a guarded sword carry, staggered bent legs and a gathering recovery step. Diagonals blend adjacent directional poses. No root translation is authored. Q movement, speed, cooldown, ball rules and approved run/hold/swing remain unchanged. The dash is movement, not a sword attack.

Only production source changed: src/Client/DashPose.luau. Existing ActionAnimation applies its body poses and blends back into locomotion. Original dash source is preserved in ServerStorage.BladeStrikersArchive.BeforeDirectionalDash20261031 and exports/qa/backups/pre-dash-v2-2026-10-31.json. Installation compared live sources and used ScriptEditorService to update editor buffers. Approved animation config was checked unchanged.

Existing Effects.Template already implements the requested VFX rule: Fire -> FlameBreathing.MoveParticles, Water -> WaterBreathing.Dash, Beast -> BeastStyle.DodgeEmit; an absent dash template -> BladeStrikersAssets.DefaultDash. No VFX originals or placement transforms changed. A test-client-only missing-Water fixture verified fallback creation and restored Water's original name.

Authoring uses the existing calibrated R15 joint map and roblox-animation FK helpers. The BKA beginner guide was consulted for grip sanity (https://www.britishkendoassociation.com/wp-content/uploads/2020/11/beginnersbooklet2014.pdf); the dash is stylized movement, not a kendo technique. Each direction was baked in Blender and rendered at 30 FPS from two angles: 96 frames total, maximum anchor error 1.228781e-7 studs. The finished 12-frame GIF was decoded into a contact sheet and visually inspected: sword raised outside the torso, directional stance and recovery visible. See assets/animations/DashV2/DashDirections.gif and gif-verification.png. Blender emitted a nonessential thumbnail-write warning; animation images, blend files and render reports were verified.

Final one-client production-request check: **44 checks passed**, covering all directional dashes, 13 posed joints, movement completion, return to running, each style's VFX and DefaultDash fallback. Four exportable sequences loaded at 0.360000014 seconds. 336 runtime joint keys match authored matrices within 2.92903e-8 (original 1e-5 tolerance retained). Native KeyframeSequence rotation serialization across Edit -> Play separately differs by up to 5.27166e-5; the initial native roundtrip assertion failed and is not claimed as exact. Gameplay uses the authored matrix sampler and passes the strict comparison; serialized preview assets are not the runtime source. Evidence: exports/qa/directional-dash-v2-2026-10-31.json. No multiplayer or human feel/visual approval is claimed. One test dispatch encountered Edit mode and was restarted in single-client Play.

Exportable sequences: ReplicatedStorage.BladeStrikersAssets.DashAnimationsV2.BladeStriker_DashForward, BladeStriker_DashBack, BladeStriker_DashLeft and BladeStriker_DashRight. No uploaded Roblox IDs were created or invented; gameplay uses the saved Luau sampler. assets/animations/DashV2/animation_ids.json records null IDs and exact Studio paths. Original DashAnimations remains preserved.

Authoring/tools: tools/author_dash_v2.py, tools/render_dash_v2.py, tools/encode_dash_v2.py, tools/qa/DirectionalDashClient.client.luau. Assets and baked .blend actions are under assets/animations/DashV2. Temporary QA script removed; Studio left in single-client Play for user review. No publication or cloud-save claim.
