# Live sword VFX in crate rolls — 2 November 2026

The user requested sword effects in addition to the actual sword/name roll cards.
Roll now has an editable SwordEffectPreview pane, LiveSword slot and SwordName in
StarterGui.BladeStrikersRoll. The highlighted candidate gets an actual Workspace
sword clone with its original emitters, beams, textures and lights. Other cards
retain static mesh/name previews. Only one native-effects model is active; changes
are throttled to 0.25s. This is a focus preview, not particle rendering inside all
reel ViewportFrames. Final confirmed rewards retain their native-effects display.

RollReveal.luau and SwordShowcase.luau changed. Both parsed in Studio Edit and
exactly match live sources. Showcases support an optional native PreviewZoom
attribute (2.5 on the new slot, default 1 elsewhere). Enabled original emitters
are primed after placement for an immediately visible first preview. Native
parameters/textures and imported originals remain preserved. Roll blur is cleared
so world-space effects stay visible. Opening/closing the pane does not change
odds, prices, rewards, inventory, soccer controls or style-facing corrections.

Actual single-client replay used a historical Azure reward without any purchase
remote or item grant. During a roll the focus name/model changed and one active
stage was observed with original enabled emitters. A held Azure Sovereign preview
was visually reviewed showing its original blue glow/particles. Enabled counts
are inventory evidence, not visual approval of every sword. Frozen review used a
runtime-only fixture, removed afterward. Cleanup confirmed no remaining stage,
Custom camera, roll disabled and normal timing restored. All 48 swords, weak-PC
performance, device layouts and real network clients were not exhaustively tested.
No performance improvement is claimed merely from the model cap.

Live-source backup: exports/qa/backups/pre-roll-sword-vfx-2026-11-02.json.
Native/source instances: ServerStorage.BladeStrikersArchive.BeforeRollSwordVFX20261102.
Existing slot transforms remain editable. No original imported model/VFX library
was changed. Studio was already in Edit before installation, so there was no
running purchase session to restore in this phase; no temporary currency/profile
writes were made. A preview-only fresh Studio session remained at 50,000 temporary
coins. No publishing, API setting, cloud-save or persistence verification.
