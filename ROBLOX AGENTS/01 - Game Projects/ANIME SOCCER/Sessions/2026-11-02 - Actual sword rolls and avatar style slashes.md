# Actual sword rolls and player-avatar style previews — 2 November 2026

The user requested real swords with names in crate rolls, plus their own avatar
performing the selected style slash whenever the style menu is viewed.

Implemented in the existing editable StarterGui interfaces. The roll CardTemplate
now contains SwordModel (ViewportFrame) and SwordName. Only cards near the visible
reel own mesh clones; departing cards release them. Final confirmed reward keeps
its existing native-effects showcase. SwordPreview excludes invisible carriers,
normalizes long-axis orientation and refits cameras after opening/resize so a
zero-sized initial slot does not create tiny silhouettes. Original assets and
server reward selection, prices and odds are unchanged.

Owned Styles and the style shop share a named StyleAvatarPane with StyleAvatarSlot
and StyleAvatarName under Menus.CanvasFrame.MenuShell.Face.MenuContent. Lists stay
on the left. Click a style name to preview it without equipping/buying. Equip and
purchase buttons retain their original behavior. The local player's current
character is cloned, scripts/sounds removed, and the existing Swing sampler loops
with that style's existing Strike VFX/contact timing. The real character, loadout
and soccer state are not animated or modified by the preview. Camera/background
masks and clone/effects clear on close or when switching away. The admin preview
helper is reused cosmetically; player menus require no admin role.

Changed runtime files: Client/MenuController.luau, RollReveal.luau,
SwordPreview.luau and AdminLab.luau. All four parsed with Studio's Edit compiler
and exactly match current installed sources. Native screenshot/readback verified
Fire avatar slashes, Water name selection and WaterStrike effects while the real
style remained Fire, as well as reel model/name matches and the existing Azure
reward showcase. Reels were tested through isolated GUI replays of an existing
receipt; no purchase request/reward grant was made for those replays. Initial
clipped/undersized/end-on previews were corrected. Every one of 48 silhouettes
and every style has not received an exhaustive visual pass; cold mesh loading can
still affect first appearance. No second-client, device or performance claim.
A whole-tree loadstring check in Server was unavailable; it was not counted as
passing. Changed modules were individually compiled in Edit and startup inspected.

Concurrent Studio use was detected. The user confirmed another editor, then
confirmed they paused. Source comparisons found only newline representation
changes before subsequent guarded installs. Existing native GUI/source backups
are in ServerStorage.BladeStrikersArchive.BeforeStyleRoll20261102; initial
source/UI/profile snapshots are exports/qa/backups/pre-style-roll-2026-11-02.json.

Two genuine temporary purchase histories straddled the required restarts: the
initial 37,000-coin snapshot (Lightning, Thunder, Azure, Solar) and a fresh test
session's 1,500-coin Elite/Azure purchase. A guarded Studio-memory-only continuity
restore retained both: 35,500 coins, Azure x2, Solar x1, Wooden x1, five styles,
commerce sequence 5. The latter receipt was rebased in this temporary session;
no cloud profile, permanent test grant or production receipt was changed. At that continuity checkpoint the loadout was Fire/Wooden. Later live
interactions changed coins again (33,250 at final menu cleanup); those newer
changes were left intact. No restorer is installed in Edit. Existing snapshots
remain available. Studio stays in one-client Play. No publishing or cloud-save
verification. The other editor can resume after this checkpoint.
