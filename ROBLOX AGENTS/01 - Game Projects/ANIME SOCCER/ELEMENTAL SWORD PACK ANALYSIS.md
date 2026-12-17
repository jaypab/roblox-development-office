---
type: source-analysis
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# ELEMENTAL SWORD PACK ANALYSIS

## Outcome
Useful **VFX source library**, not a working sword combat/soccer kit. Main assets can be candidates for Blade Strikers presentation, but a full active showroom copy is not recommended. No source or destination game content was changed; no transfer was performed.

## Source identity and preservation
- Catalog ID: **ASSET-001**. Filename/format: `Elemental_Sword_Combat_VFX_Pack_STAFF-1485449218242908200.rbxl` (.rbxl binary Roblox place).
- Original location: `C:\roblox stuff\assets\Elemental_Sword_Combat_VFX_Pack_STAFF-1485449218242908200.rbxl`; size 265,109 bytes; SHA-256 `e767a25ac389edd4d62ebde757424b1ae4a2e420082060f50ed0a7b26be5f283`.
- Unchanged preserved disk copy: [[Raw Sources/Models and Assets/Blade Strikers/2026-10-30 - Elemental sword pack/Elemental_Sword_Combat_VFX_Pack_STAFF-1485449218242908200.rbxl]]. This is a disk snapshot, not a fresh Studio save. Live unsaved state may differ; the inspection describes the connected Studio state.
- User explicitly identified this as our project asset source in chat, 2026-10-30 (Asia/Manila). Author, source marketplace/version/license details unknown; target content availability not independently checked.
- Source Studio session `02c5b290-233c-4057-b2d9-b7fb363e7049`, game.PlaceId `0`, Edit mode. Destination Blade Strikers place `98732023665160`, session `4275056d-3254-493a-b39c-0ab5f47ad361`, Edit mode.

## What was actually inspected
Read-only service/hierarchy/property scans: Workspace, ReplicatedStorage, ReplicatedFirst, ServerStorage, ServerScriptService, StarterPlayer, StarterPack, StarterGui, SoundService and Lighting. Main root `Workspace.VFX-STRXPE` inspected across all descendants, 41 direct groups and 192 BasePart records. Target content itself was not inventoried. No preview module was required/executed, no authored scripts were executed, no particles were emitted manually and no Play session was started. Screen captures use existing edit-time effects with temporary camera framing, not a new gameplay preview.

## Observed structure
| Scope | Count / observation |
| --- | --- |
| Main library descendants | 3,839 (excludes root itself) |
| Main direct groups | 41: 16 Folders, 2 Models, 20 Parts, 3 MeshParts |
| Main particles / trails / attachments | 3,095 / 19 / 437 |
| Main BaseParts / lights | 192 (181 Parts + 11 MeshParts) / 18 PointLights |
| Main welds | 22 Welds + 1 WeldConstraint |
| All scanned content particles | 3,224, including outside showroom/support effects and one Lighting emitter |
| LuaSourceContainer / Tool / Animation / KeyframeSequence / Sound / RemoteEvent / RemoteFunction / Humanoid / AnimationController | None found in the scanned content services |
| Main BasePart flags | All 192 anchored; none collidable. Query/touch flags recorded per part in units.json |
| Main emitter flags | All 3,095 Enabled=true; 119 have Rate=0. Enabled does not mean every effect is visibly emitting at every instant |

There are blade-shaped mesh/carrier objects (`BladeSwing`, `SoundBreathing.Performance.blade`) and a six-MeshPart `DeadDemon`, but no equip-ready Tool, animated character controller or animation source was found. Two SleepingBubble BillboardGuis use Roblox's placeholder image; these are not a completed HUD.

## Main styles and reusable presentation
Actual source names include `WaterBreathing`, `FlameBreathing`, `ThunderBreathing`, `Lightningreathing` (original spelling), `MistBreathing`, `MoonStyle`, `IceStyle`, `InsectStyle`, `BeastStyle`, `BloodStyle`, `ButterBreathing`, `SicklesBDA`, `SoundBreathing`, `Shockwave`, `Clashes` and `Finishers`. Do not merge Lightningreathing with ThunderBreathing on name similarity. MoonStyle has four `OLDM1-*` and four `M1-*` objects; OLD names do not prove one set is invalid or safe to discard.

[[01 - Game Projects/ANIME SOCCER/ELEMENTAL SWORD ASSET INVENTORY]] lists all 41 groups, their counts, source paths and proposed use, plus individual parts and all dependency strings. Names do not approve elemental player styles, damage, execution/finisher rules or a skill roster.

## Technical findings requiring adaptation
1. **Custom timing metadata without a bundled driver.** Across scanned emitters: EmitCount appears on 3,173; EmitDelay on 2,897; EmitDuration on 1,889; TimeScale_Start/End/Duration on 321; additional Size/Squash/Transparency curves and editor metadata exist. These are attributes, not an included timeline script. Inference from the absent scripts: authored timing must be reconstructed or supplied separately before using the effects as skills. The originating editor/plugin is not established merely by `_lemonadeUniqueId` (2,921 occurrences).
2. **Extreme configured values.** Five Lightningreathing Spark emitters store Rate=15,824,000 each, with a separate Star Hit Circle at 25,555 in each corresponding effect. `Finishers.Tengen1...i3` stores Rate=2,222,222. These are property readings, not measured rendered particle counts or frame cost. Rebuild approved copies with intentional bursts/rates; never assume these showroom settings are a multiplayer budget.
3. **Large layered effects.** SoundBreathing has 699 emitters; Finishers has 927. `Finishers.Giyu1.Front` alone has 757 emitter descendants, summed numeric EmitCount attributes 6,552 and a configured Lifetime.Max of 24.108 seconds. A sum of metadata is not actual burst output and is not a benchmark. SoundBreathing.Performance.FinalSlash has 73 emitters with size-sequence upper values around 120.384 studs. These suggest readability/overdraw review, not a measured performance verdict.
4. **Eight weld placeholders.** Both Part0 and Part1 are nil in the paths listed below. These may be intended runtime binding placeholders rather than corrupted assets; no binder exists in scanned scripts. Rebind only selected copies when character/ball/sword attachment design is approved.
5. **Trails depend on coherent attachment cloning.** All 19 trails had two distinct, non-nil endpoints within their top-level source group. The two WaterBreathing Dash endpoint paths are textually identical due to repeated names, but direct instance comparison proved they are distinct; no false missing-endpoint issue was recorded. Moving a Trail alone can still lose its intended setup.
6. **External asset dependence.** Found 565 distinct kind/string pairs: 537 particle-texture strings, 11 trail-texture strings, 12 mesh strings, 1 mesh-texture string, 3 decal/texture strings and 1 GUI image string. Some use legacy asset URLs; some are built-in placeholders. Not all external references were loaded individually, checked for moderation/permissions or verified under Blade Strikers ownership. Native visual samples verify only what appeared in those frames.
7. **Empty/incomplete reference content.** `Finishers.Akaza1` is empty. Ground/showroom support, sign/shop labels and Lighting effects are not a soccer map or mandatory skill dependency. No sound effects or authored animations are included in scanned services.

### Welds with missing endpoints
- `Workspace.VFX-STRXPE.SoundBreathing.Performance.FinalSlash.Weld` (Part0=nil, Part1=nil)
- `Workspace.VFX-STRXPE.SoundBreathing.Performance.Explosives.Weld` (Part0=nil, Part1=nil)
- `Workspace.VFX-STRXPE.SoundBreathing.Performance.Slashes.Weld` (Part0=nil, Part1=nil)
- `Workspace.VFX-STRXPE.SoundBreathing.Performance.EXPLODE.Weld` (Part0=nil, Part1=nil)
- `Workspace.VFX-STRXPE.SoundBreathing.Performance.BIGBOOM.Weld` (Part0=nil, Part1=nil)
- `Workspace.VFX-STRXPE.SoundBreathing.Performance.Trail1.Weld` (Part0=nil, Part1=nil)
- `Workspace.VFX-STRXPE.SoundBreathing.Performance.blade.Weld` (Part0=nil, Part1=nil)
- `Workspace.VFX-STRXPE.Shockwave.Disorder.DisorderWeld` (Part0=nil, Part1=nil)

## Proposed first-review shortlist — not selected gameplay
| Source template | Inspected components | Possible soccer application | Adaptation/verification needed |
| --- | --- | --- | --- |
| WaterBreathing.M1s.M1-1 | 13 emitters, configured EmitCount sum 25; blue outlined crescent seen | Kick contact or slash-style shot accent | Scale/orient to agreed action, add authored timing and preserve ball visibility |
| FlameBreathing.M1s.M1-1 | 4 emitters, configured EmitCount sum 14; orange/red ring/crescent seen | Brief shot/kick accent | Controlled burst, scale/timing; no burn/damage mechanic implied |
| ThunderBreathing.M1s.M1-1 | 6 emitters, configured EmitCount sum 22; focused screenshot blank | Candidate energetic kick accent | Visual playback unresolved; inspect texture visibility, orientation/alpha and correct timing before selection |
| BladeSwing / FistSwing | 2 trails each | Sword/foot swing path | Move both attachments as a unit; match an approved animation |
| Hit / swordHit / BlockHit | 13 / 6 / 3 emitters | Ball contact or defensive feedback | Agree whether/how ball contests work; avoid importing combat damage rules |
| Dash / DashStart / JumpTrails | 3 / 9 emitters / 3 trails | Movement feedback | Movement mechanics remain undecided; timing and attachment setup needed |

Recommendation: preserve the complete pack as a source library, then review selected small effect units. Defer massive finishers/performance sequences, DeadDemon/LimbCutVFX/KillstreakEffect and showdown scenery from an initial soccer presentation subset. Do not delete them. No shortlist has been approved for transfer or implementation.

## Official technical grounding
Accessed 2026-10-30; live Studio version/build not queried. [Particle emitters](https://create.roblox.com/docs/effects/particle-emitters) documents automatic emission, the effect of attachment orientation, the importance of particle size/layers to GPU cost, engine emission limits and the 20-second lifetime cap. Thus imported numeric Rate/Lifetime settings are not reliable counts of actual rendered output. [ParticleEmitter API](https://create.roblox.com/docs/reference/engine/classes/ParticleEmitter) documents explicit Emit calls and disabled-emitter bursts. [Properties and attributes](https://create.roblox.com/docs/scripting/attributes) distinguishes engine properties from custom metadata. [Trail API](https://create.roblox.com/docs/reference/engine/classes/Trail) specifies its attachment endpoints. These support the adaptation checklist, not a tested implementation or guaranteed performance level.

## Visual inspection evidence and limits
Overview shows many dispersed active-looking showroom effects on a checkerboard with orange/red environment lighting. Focused Water and Flame views show stylized outlined crescents/rings; Thunder's captured target position shows no discernible effect. That blank frame is unresolved visual evidence, not proof the template is broken. No authored burst, swing motion, animation sync, clip timing, target lighting, low-quality setting, mobile or multiplayer performance was tested.

### Source showroom overview
![[Raw Sources/Screenshots and Videos/Blade Strikers/2026-10-30 - Elemental pack inspection/overview.jpg]]
- Scope: Existing edit-time overview camera; no animation timing test.
- SHA-256: `39370c16e59463e9e1609ac415d50480cb69dccbf3940a69e32fec89b268e2bf`.

### WaterBreathing.M1s.M1-1 — visible blue outlined crescent
![[Raw Sources/Screenshots and Videos/Blade Strikers/2026-10-30 - Elemental pack inspection/water-m1.jpg]]
- Scope: Static edit-time continuous showroom appearance; not authored burst playback.
- SHA-256: `f919797bd16227b955c2d86cca52bcd33db84db675d29d1401c9bce15169b6ef`.
- Source: `Workspace.VFX-STRXPE.WaterBreathing.M1s.M1-1`; camera [-32.6115837097168, 20.286595106124878, -403.8473205566406]; look-at [-50.6115837097168, 5.286595106124878, -425.8473205566406].

### FlameBreathing.M1s.M1-1 — visible orange/red ring-crescent
![[Raw Sources/Screenshots and Videos/Blade Strikers/2026-10-30 - Elemental pack inspection/flame-m1.jpg]]
- Scope: Static edit-time continuous showroom appearance; not authored burst playback.
- SHA-256: `54eb6c8312b7bc588b5af9e52d619bbee782bb798aa2cfe008b1dbf022e29a39`.
- Source: `Workspace.VFX-STRXPE.FlameBreathing.M1s.M1-1`; camera [195.8361358642578, 20.286595106124878, -403.8473205566406]; look-at [177.8361358642578, 5.286595106124878, -425.8473205566406].

### ThunderBreathing.M1s.M1-1 — blank at captured position; visual verification unresolved
![[Raw Sources/Screenshots and Videos/Blade Strikers/2026-10-30 - Elemental pack inspection/thunder-m1.jpg]]
- Scope: Static edit-time continuous showroom appearance; not authored burst playback.
- SHA-256: `2e1b1b9f0e464f24489e065f71ad6a1e9b65fdc432c477eb1e9d711587487caf`.
- Source: `Workspace.VFX-STRXPE.ThunderBreathing.M1s.M1-1`; camera [85.87200164794922, 20.285966873168945, -851.73974609375]; look-at [67.87200164794922, 5.285966873168945, -873.73974609375].

## Evidence and remaining work
[[01 - Game Projects/ANIME SOCCER/ELEMENTAL SWORD ASSET INVENTORY]] links all generated JSON snapshots; these are inspection evidence, not the original source file. The unchanged original .rbxl copy and hash are above. Raw .lock was not copied or modified. Studio root/camera names were not used to infer approved gameplay.

Completed: source identification, service-wide class scan, all main group counts, BasePart/attachment/trail/weld checks, burst metadata summaries and four static captures. Remaining: select intended soccer action, verify one authored effect in controlled playback after authorization, check destination content access, then tune selected copies for readability/performance. No game code written, no transfer, no place save/publish, no performance benchmark.

Related: [[01 - Game Projects/ANIME SOCCER/VFX AND ASSET CATALOG]] · [[01 - Game Projects/ANIME SOCCER/REFERENCE MATERIALS]] · [[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]] · [[01 - Game Projects/ANIME SOCCER/GAMEPLAY MECHANICS]] · [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]] · [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Blade Strikers name and asset pack identity]].


## Subsequent user decision — consistent style sets
[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Consistent style across action VFX]] confirms organizing by style, then Kick/SwordSwing/Block/Dash. The earlier water/flame/trail/contact shortlist is for source review across the library. It does not approve mixing unrelated elemental visuals within one style. Each chosen action effect must match its style; missing matches require adaptation before use. Original source hierarchy remains unchanged.
