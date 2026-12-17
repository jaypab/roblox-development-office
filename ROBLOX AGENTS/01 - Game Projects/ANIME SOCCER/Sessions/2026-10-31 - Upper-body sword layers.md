---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-31
updated: 2026-10-31
---

# Running during hold and swing â€” 31 October 2026

User visually approved the final result in chat: "this look so goods noww". This confirms the local visual review; it does not verify multiplayer or cloud saving. All four affected production sources subsequently compiled and exactly matched local payloads. Studio was left in one-client Play.

The user reported feet freezing while running with the held sword, then requested running feet during swing too. The full-body uploaded hold masked locomotion at Action priority. Final presentation now samples only upper-body joint transforms from the user's assets; root, hips, knees and ankles remain owned by locomotion.

Hold **107904679059844**: ready pose at 0.392916679 seconds, seven authored upper-body joints. It stays held until release/cancel with the existing entry/recovery blending. This replaces the temporary full-body frozen AnimationTrack from docs/UPLOADED-HOLD.md. Swing **89947961010390**: seven source keyframes, eight upper-body joints, authored linear interpolation, blended over movement with 0.04-second entry and 0.05-second exit. The previous hold fades into the swing. Original uploaded assets, run **80176258903717**, dash, ball rules, powers and authoritative contact timing remain unchanged.

Changed src/Shared/AnimationConfig.luau, src/Client/SwingHold.luau, src/Client/ActionAnimation.luau; added src/Client/SwingUpperBody.luau and matching Studio ModuleScript BladeStrikersSwingUpperBody. Runtime selectors are Hold=PoseSampler and Swing=PoseSamplerUpperBody. These baked upper-body data modules correspond to the recorded asset IDs; a future ID replacement also needs its sampled data refreshed. Client action events drive each viewer's sampler; real network concurrency remains unverified. Native cosmetic Contact marker observation is not used in sampler mode; server ball contact remains independent.

Guarded live-source comparisons, pre-edit local and ServerStorage.BladeStrikersArchive backups, compile checks and editor-buffer synchronization were used. Backups: BeforeUpperBodyHold20261031 and BeforeUpperBodySwing20261031. Source payloads: exports/qa/upper-body-hold-sources-2026-10-31.json and upper-body-swing-sources-2026-10-31.json.

One-client Studio movement presentation check passed: run track active on 41 sampled frames, 66 hip-transform changes during hold and 28 during swing, two hip joints found, zero lower-body keys in action layers. Upper-body swing active at 0.15 seconds and cleared after recovery. Evidence exports/qa/moving-sword-layers-2026-10-31.json. The first probe waited for an absent PlayerModule; the next used movement injection but looked only for Motor6Ds. The final probe also handled this character's AnimationConstraints and passed. Physical mouse/ball gameplay and human visual review are not claimed by these probes. Existing four-second charge cancellation remains. No multiple clients, publishing or cloud-save claim.
