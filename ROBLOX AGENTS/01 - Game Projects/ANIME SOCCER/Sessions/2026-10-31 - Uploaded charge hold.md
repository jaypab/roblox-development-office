---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-31
updated: 2026-10-31
---

# Uploaded charge hold â€” 31 October 2026

Applied user hold **107904679059844** in place **98732023665160**. The user's live run **80176258903717** and swing **89947961010390** were preserved and synced to disk. No ball rules, physics, shot power, dash or server timing changes.

AnimationConfig.Hold.Runtime now selects AnimationTrack. ActionAnimation loads the uploaded hold through CharacterClips on the owning player's server-created Animator and fades it out for release, strike, control or dash. Other viewers rely on the replicated track rather than starting duplicates. The previous R15 pose sampler is suppressed in this mode; legacy sampler mode and R6 fallback remain available. Track cleanup covers character removal/death. New hold IDs can now be changed directly in AnimationConfig without rebuilding a sampler; PoseTime must match the new clip's ready pose.

The user reported lowering while still holding. Asset inspection found a recovery pose at 0.8 seconds and zero-weight upper-body keys at 0.17875 seconds. Final behavior freezes the ready key at PoseTime=0.392916679 with playback speed zero instead of looping through recovery. Six live samples spanning 0.34â€“2.02 seconds kept the track playing at that exact position. On release the hold stopped and swing played; after recovery neither remained playing. Evidence: exports/qa/frozen-hold-live-2026-10-31.json. This was an injected local presentation test, not automated physical mouse or authoritative ball testing. Existing 4-second charge cancellation remains unchanged.

The open Studio editor buffer initially restored PoseSampler on Play. Updating both sources through ScriptEditorService.UpdateSourceAsync corrected that. Backup: ServerStorage.BladeStrikersArchive.BeforeNewHold20261031 and exports/qa/backups/pre-new-hold-2026-10-31.json. Two sources compiled and matched disk.

One-client presentation probe: uploaded hold loaded at 0.800000012 seconds, played during charging, old sampler wrote zero joints, stopped for the swing, and remained stopped after recovery. The probe refreshed the local charging attribute throughout its sample; an earlier one-time attribute probe was interrupted and failed. This is a presentation test, not a ball/controls integration or multiplayer test. Evidence: exports/qa/new-hold-live-2026-10-31.json. Visual review remains with the user. The uploaded asset includes weighted leg and sword poses, so running-leg blending and sword trajectory require visual review; native playback preserves the user's authored clip. No multiplayer launched. No publish or cloud-save claim.
