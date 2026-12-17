---
type: session
scope: project
project: Blade Strikers
created: 2026-11-03
updated: 2026-11-03
status: implemented
---

# Sword rests at the waist, then draws — 3 November 2026

User clarification supersedes the earlier holding-pose interpretations: **standing
does not hold the sword. It rests at the avatar's left waist, with the hands free.
Pressing swing/charge brings it into the existing right hand.** Existing swing,
swing hold, run, jump, dash and ball timing remain unchanged.

Implemented as a cosmetic attachment controller, not a new body animation.
No new animation ID is required. The prior SwordIdle body module and editable
clip are archived/inactive. ActionAnimation, AnimationConfig and PlayerService
now exactly match their pre-task sources, with no idle pose or mirroring added.
Uploaded run 80176258903717, swing 89947961010390 and hold 107904679059844 remain.

## Final sources and behavior

New `src/Client/SwordCarry.client.luau` binds as the normal LocalScript
`StarterPlayer.StarterPlayerScripts.BladeStrikersSwordCarry`.
New `src/Shared/SwordCarryConfig.luau` holds cosmetic offsets, .08-second draw,
.18-second stow and .18-second recovery-delay prototype settings.

The saved sword model, original meshes/effects, profile Handle, server grip and
collision/mass settings are preserved. The controller moves only the cosmetic
BladeStrikersGrip.C0 on each viewer, placing its handle relative to LowerTorso
at the left waist. It never poses shoulders, wrists, legs or root. Fully drawn
uses the exact original BSRestC0. Each viewer independently derives placement
from the existing replicated actor/action state; this is not a new authority path.

Standing uses the original relaxed body idle. Movement, jump, dash, control and
charging/swinging use the previous hand-held sword and existing animations.
After the action and recovery, stopping returns the sword to the waist. Local
click prediction starts the cosmetic draw; existing server BSCharging and
StrikeWindup/contact events confirm its lifetime. Aim, power, possession, contact,
validation and soccer results remain exclusively in the existing server code.

Originals/previous attempts are preserved under ServerStorage.BladeStrikersArchive.
The latest rejected body pose and pre-stow source copies are in
`BeforeWaistStow20261103`. Earlier archives remain. Historical WaistReady animation
author/render/install tools describe the superseded holding-pose approach; they
must not be used to reinstall it. The active implementation is the two new carry
files and `exports/qa/install-waist-stow.luau` (one-shot baseline guarded transport).

## Actual evidence

- **20 one-client runtime checks passed:** sword is left of the torso and over
  one stud from the original hand socket while standing; original relaxed arms
  have zero procedural posed joints; movement restores exact BSRestC0; legs run;
  real BeginCharge/Strike requests retain the existing hold/swing; sword is in
  hand at contact; jump, land and dash restore/return the appropriate attachment.
- A **real mouse tap** produced original StrikeWindup and Strike/contact events.
  Both events recorded carry mode Hand, waist weight 0. No new body animation,
  alternate sword hand or replacement swing was needed.
- Native screenshot reviewed: sword rests along the left waist with hands relaxed.
  Measured handle relative to root approximately (-1.14, -.48, -.65), and 2.71
  studs from the resting right-hand socket in the initial lobby observation.
- **10 live sources exactly match disk**, including all preserved action/movement
  modules and the two new carry files. No active SwordIdle body module remains.
  Byte comparisons prove original ActionAnimation, AnimationConfig and PlayerService
  exactly restored. New/restored sources parsed during guarded Edit installation.
- Current Studio-memory profile captured immediately before the restart and restored
  only into a verified fresh memory profile, using actual validated data. A changed
  new profile would have been skipped. No fabricated currency or ownership grant.
  Camera/GUI/input QA restored, practice exited and previous bot default restored.

Evidence: `exports/qa/waist-stow-evidence.json`; native screenshot
`exports/qa/sword-resting-at-left-waist.jpg`; fixture
`tools/qa/SwordCarryClient.client.luau`. One client, no extra bots/local clients.

Only the current R15 avatar/Wooden Sword received native visual review. Other
sword silhouettes/avatars, real remote-client concurrency, longer performance
and cloud save/rejoin remain unverified. Studio profiles stay memory-only.
No publish, permanent upload, Studio API enablement or cloud-save claim occurred.
User visual approval of the new resting placement remains pending.
