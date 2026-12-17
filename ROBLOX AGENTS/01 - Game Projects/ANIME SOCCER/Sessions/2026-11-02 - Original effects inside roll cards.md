---
type: session
scope: project
project: Blade Strikers
created: 2026-11-02
updated: 2026-11-02
status: active
---

# Sword effects inside roll cards

User requested the original sword VFX inside the moving reel, with smoother
display. This supersedes the static card meshes described in REEL-DISPLAY-FIX.md;
the obsolete separate sword above the reel remains removed.

## Implementation

- New src/Client/RollEffects.luau renders a client-only world scene behind native
  transparent card windows. Original particles and beams follow their sword,
  with existing texture overrides. Source models remain unchanged. UI particles
  are locked to their moving model and budgeted at min(original rate * .35, 16).
  Originally disabled emitters stay disabled; stationary Trails stay disabled.
- src/Client/RollReveal.luau positions the world models at Last render priority,
  after reel motion. Seven-ish nearby models include two-card overscan; inactive
  models are reused with at most twelve pooled copies, one per key. Opening
  models warm over separate frames while the native loading label is visible.
  Clear restores the camera before the existing final reward effects scene.
- src/Client/SwordPreview.luau preloads original particle/beam textures as well
  as geometry textures. Backpack thumbnails retain their existing renderer.
- StarterGui.BladeStrikersRoll.CardTemplate (under RollSpinner) has transparent
  upper windows and the imported background in its footer. WindowTop/Left/Right
  retain rarity coloring. Native ReelEffectClips has four outside masks. These
  objects remain editable in Studio. No top sword display was added.

Live sources were inspected and guarded against concurrent edits. Original GUI
and replaced sources are archived in ServerStorage.BladeStrikersArchive
.BeforeInCardVFX20261102. Pre-change source/profile snapshot:
exports/qa/backups/pre-in-card-fx-2026-11-02.json.

## Actual evidence and limits

Target place 98732023665160, one-client Studio only. All three changed modules
parsed in Edit and all three installed source strings exactly matched disk after
the final restart. A transition tool returned a reachability failure even though
the module write had completed; later source readback confirmed the desired code.

Native reel review showed sword models and their effects inside named cards,
including Glacier Scythe, Infernal Judicator, Telanthric Blade and Blazefury.
Runtime inspection also found enabled original VFX on Royal Blade, Eclipsion,
Voidbane and Viking Thunder Axe. Swords without enabled source effects remain
mesh-only. Screenshot: exports/qa/in-card-vfx.png. No extra top display appeared.
Final build historical-receipt replay, Skip and Continue completed; the roll
effects stage was gone, roll disabled, camera Custom, duration override removed
and QA scripts removed. Console had no observed application error. The final
reward retained original live effects. The replay made no purchase or grant.

Performance remains open. Before the final opening-warmup refinement, one
uncontrolled roll sample gave 182 frames, mean31.39ms/p9570.75ms/max308.85ms;
a quiet roll sample gave82 frames, mean70.33ms/p9599.93ms/max152.68ms.
A separate quiet lobby sample gave83 frames, mean66.64ms/p9570.87ms/max75.01ms.
These are not paired controlled benchmarks or proof of sustained smoothness.
The final warmup refinement was visually tested, not benchmarked again. Model
reuse, overscan, preloading, particle budgets and render ordering are implemented;
no steady-frame-rate claim is made. All-sword visual, device/mobile, slow-network
and real multiplayer testing remain unverified. No multiple clients ran.

Before required restarts, the latest Studio-memory snapshot was captured and
carried only into a guarded fresh memory record (store nil, sequence0).
Final semantic comparison matched exactly:39,000 coins, sequence6, seven sword
entries, three starter styles, Fire/Wooden loadout and zero wins. No persistent
restorer ships, no cloud persistence was enabled or tested. Studio remains in
one-client Play to preserve temporary testing progress. No publish or cloud-save
completion claim. Gameplay, prices, odds, physics and progression remain intact.

Next: user review of the in-card presentation; separately investigate the low
baseline Studio frame rate before claiming performance resolved.
