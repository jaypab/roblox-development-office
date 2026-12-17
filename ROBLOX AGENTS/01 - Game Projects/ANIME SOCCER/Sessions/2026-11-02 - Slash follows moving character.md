---
type: session
scope: project
project: Blade Strikers
created: 2026-11-02
updated: 2026-11-02
status: active
---

# Slash VFX follows character movement

The user reported that slashes remained at the clicked location when running,
jumping or dashing. The existing Strike carrier and nine front accents were
anchored at the contact event frame, and emitted particles were not locked to
their carrier.

src/Client/Effects.luau now tracks each Strike carrier and accent relative to the
visible actor root, updates them at Last render priority, and sets LockedToPart
on runtime Strike particles. The event position is rebased to the currently
visible root while preserving its orientation. This handles movement between
server contact and local receipt without changing aim. Effects.Placement still
applies the front offset before each style's own yaw. All style multipliers,
texture overrides, emission counts and lifetimes remain intact. Imported originals
and the VFX library are unchanged. No cosmetic part joins character physics.

Expired objects leave the tracking table. Death or removal destroys associated
slash/accent objects. Existing Dash/JumpTrails weld following, static Control and
explicit detached preview frames retain their behavior. BallService still owns
contact, shot power, possession and ball physics; no server source changed.

## Actual checks

Active place98732023665160. Live Effects matched disk before the edit. Backup:
ServerStorage.BladeStrikersArchive.BeforeFollowingSlash20261102; source snapshot:
exports/qa/backups/pre-following-slash-2026-11-02.json. Changed source parsed in
Edit, was installed with exact old-source guards, and matched disk on readback.

tools/verify_moving_slash.client.luau ran in one Studio client using a private,
local root/humanoid dummy; no real player or competitive actor was moved. All
15 styles passed812 checks, including150 object observations per movement phase
(horizontal, vertical, dash-length translation plus turn), stale contact position
rebasing, original placement/yaw, locked particle properties, anchored collisionless
carriers, no slash welds, static Control/detached previews, actor removal/death and
normal Debris cleanup. Data: exports/qa/moving-slash-2026-11-02.json. These are
engine/runtime movement checks, not human input, visual texture approval, FPS or
real multiplayer evidence. The fixture cleaned its local objects and callback.

A separate original-source regression helper and frozen-avatar visual helper
initially failed because normal LocalScripts cannot assign ModuleScript.Source.
No production source was changed by these failures. Temporary GUI states were
restored; the isolated adapters were then staged through the plugin. Studio was
stopped externally before the corrected visual capture finished. No visual
approval or completed original-source regression test is claimed. Runtime helper
objects were discarded by Stop. Installed Edit source and archived backup were
confirmed afterward; no QA stage persisted in Edit.

No profile restore, purchase/grant, publishing or cloud save was dispatched for
this change. The session began in Edit, so an older memory-only inventory was not
restored. Other gameplay continued during checks and Studio was externally stopped;
do not interpret live purchase/practice changes as fixture progression writes.

Next: an uninterrupted native visual check, plus user review while performing
actual run/jump/dash swings. Existing style-facing human-review limits remain.

Reference checked2026-11-02: Roblox ParticleEmitter LockedToPart documentation
describes active particles moving with their source:
https://create.roblox.com/docs/reference/engine/classes/ParticleEmitter#LockedToPart

## Visual retry and final state

The user said they would leave Studio controls alone for the visual check. One
new single-client run was started. The phase-frozen helper completed its timed
cleanup (Ready/Complete true, stage absent, camera Custom). The Studio screenshot
request stalled and was cancelled; no valid slash image was returned. The helper
also needed its preview camera set before Play to avoid distance culling effects
at the high staging position; that correction was prepared but was not tested.
Computer-use fallback showed Studio had again returned to Edit during the retry,
with native UI editing visible. No further Play/Stop command was sent. A final
Edit check reconfirmed exact source match/parse, no persisted private scripts or
preview stage/effects, and Edit mode. The screenshot fallback depicts Edit UI,
not the slash preview, and is not claimed as slash evidence. Actual human-input
and visual review therefore remain pending. No claim of original-source red-test
completion or network/performance verification is made.
