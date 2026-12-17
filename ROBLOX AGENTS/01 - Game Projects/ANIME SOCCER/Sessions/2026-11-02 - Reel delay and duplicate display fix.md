# Reel display delay and duplicate correction — 2 November 2026

User screenshot showed missing/delayed reel swords and a separate, stale sword
above the cards. The extra focus preview used a separate .25s update timer; it
has been removed from runtime and archived in the native GUI backup. The final
confirmed reward retains its full native VFX showcase. Moving cards show the
actual sword meshes and matching names, not a second world-space preview.

RollReveal now starts geometry/texture preloading asynchronously at initialization.
Before a roll, Preview.Preload waits for the shared warmup (bounded 12s if another
warmup is in progress). An editable PreviewLoading label is shown if needed.
Asset transport cannot be guaranteed on every network; this is not a claim of
zero cold-load time. The reel opens after preparation; model creation uses a
four-card lookahead on each side, rather than creating a model only on entry.
Offscreen models still release. No 50-effect-model population was introduced.

Changed runtime modules: Client/RollReveal.luau and Client/SwordPreview.luau.
Both parsed in Edit and exactly match installed sources. The top
StarterGui.BladeStrikersRoll.SwordEffectPreview was moved to
ServerStorage.BladeStrikersArchive.BeforeReelDelayFix20261102; previous GUI/source
instances are also there. PreviewLoading is a native editable TextLabel.
Inspected live sources and the test profile were saved to
exports/qa/backups/pre-reel-delay-fix-2026-11-02.json.

Single-client Studio replay of the already-owned Candy Cane Scythe receipt made
no purchase request or grant. During the replay all four visible card centers
had matching model instances already present; ten models including lookahead
were active. Native screenshot showed four readable swords with their names and
no extra display above. Final reward VFX/Continue flow completed. Cleanup left
roll disabled, no effects stage, Custom camera and default roll duration. Console
contained no observed application error. Two modules parse/match; no unsupported
whole-tree Server-loadstring pass or multi-client/performance claim is made.

The captured Studio-memory profile was restored only to a guarded fresh memory
record after the necessary restart. Semantic inventory comparison after replay
matched: 48,000 temporary coins, commerce sequence 4, the same five sword entries,
three starter styles and Fire/Wooden loadout. JSON ordering differed, not data.
No cloud profile or permanent test grant changed; no restorer ships in Edit.
Studio remains in one-client Play. Asset failures/very slow networks, every sword
silhouette and device coverage remain unverified. No game publishing or cloud-save
claim. This supersedes the separate live focus display in ROLL-SWORD-VFX.md.
