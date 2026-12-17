---
type: session
scope: project
project: Blade Strikers
created: 2026-11-03
updated: 2026-11-03
status: implemented
---

# Sword holding idle only — 3 November 2026

Final scope follows the user's correction: **add a standing sword-holding idle;
preserve the existing swing, swing hold, run, jump and dash.** The earlier attempt
to move the sword to the left hand and mirror action poses exceeded this scope.
Those changes were reverted. They are not the installed final implementation.

The final idle keeps the original right-hand attachment and holds the blade low
across toward the left waist. It has a small breathing loop, eight upper-body
targets and no root/hip/knee/ankle targets. It is applied only while stationary,
grounded, equipped and free of actions/charge recovery. Movement, charge, swing,
jump and dash disable the new layer. Returning to idle blends it in over .22s.
The pose is a right-hand adaptation of the references, not the rejected
left-handed carry. Further waist-position refinements must remain idle-only.

## Final installed sources and editable clip

- New `src/Client/SwordIdle.luau` / PlayerScripts `BladeStrikersSwordIdle`.
- Modified `src/Client/ActionAnimation.luau`: idle binding, idle diagnostic fields
  and stationary-only application. **Removing those three additions reproduces
  the pre-task action source exactly.** Original action blends are restored.
- Modified `src/Shared/AnimationConfig.luau`: additive Idle entry only.
- `ReplicatedStorage.BladeStrikersAssets.CharacterAnimations.BladeStriker_SwordIdle`:
  editable 2.4-second looping KeyframeSequence, five authored upper-body keys.

PlayerService exactly matches its pre-task backup. Original server right-hand
grip, SwordProfiles, imported meshes/effects, equipment and soccer contact remain
unchanged. RunAnimation, SwingHold, SwingUpperBody, DashPose and JumpPose are
unchanged and match disk/live. Existing uploaded IDs remain run 80176258903717,
swing 89947961010390, hold 107904679059844. No new permanent asset ID was uploaded
or invented; the idle runtime uses authored pose data, like the existing action
samplers. The editable clip uses native Cubic easing; runtime breathing uses
smoothstep between its keys. A future published replacement needs its sampler
updated or a separately validated track integration.

Rejected mirroring sources/clip are archived under
`ServerStorage.BladeStrikersArchive.RejectedMirroredCarry20261103`.
Pre-task backups are in `BeforeWaistReady20261103` and
`exports/qa/backups/waist-before-*.luau`. The unused handedness module is removed
from StarterPlayer and retained only as rejected material on disk/in the archive.
Do not reinstall that rejected approach.

## Evidence and limits

Final one-client practice passed **28 checks**: original right-hand grip, low
idle, blade toward the left waist, run track and 20 changing leg samples,
20 attached running samples, real server BeginCharge/Strike/Dash requests,
unchanged right-shoulder hold target, running legs during hold/swing, jump/land,
and returns to idle. Idle weight was zero during running/hold/swing/dash and
airborne movement. Humanoid ChangeState exercised jump in the final fixture;
an earlier hum.Jump-only fixture failed to enter jump and is retained as failed
evidence, not counted as a pass. No bots were needed; previous bot default restored.

Nine current source strings match disk, and no mirrored-helper module remains
active. Source comparison proves PlayerService is restored exactly and the action
source differs only by the three idle additions. New sources parsed before
installation. A temporary clip registration loaded the 2.4s key layout; it is
not a published ID. The pure sampler harness passed 2,477 assertions for upper
keys/zero translations/loop/blend behavior before the final scope correction;
this is structural evidence, not human approval of the final pose.

The exact FK chain was probed from the current R15 AnimationConstraints.
Blender baked 196 two-view frames to Actions and checked joint anchors and
unchanged feet. Final right-hand pose renders completed with exit 0 using the
verified-success headless exit option. A preceding successful render encountered
an Intel graphics-driver teardown crash; the log is retained. Assertions and
artifact verification run before that exit option, and Python errors remain fatal.
GIFs were encoded and decoded; the final native avatar screenshot was reviewed.

Assets/spec: `assets/animations/WaistReady/idle.json`, `rig.json`,
`idle.gif`, `reference-comparison.png`, `render-report.json`.
Tools: `author_waist_ready.py`, `render_waist_ready.py`, `encode_waist_ready.py`,
`prepare_waist_ready.py`, `tools/qa/WaistReadyClient.client.luau`.
Evidence: `exports/qa/idle-only-evidence.json`,
`exports/qa/idle-only-original-actions.jpg`.

The full side-view reference was originally closer to the rejected left-hand
approach. The final scope correction preserves existing action handedness and
adapts only the idle; user approval of that final placement remains pending.
Only the current R15 avatar/Wooden Sword received native visual review. Other
sword silhouettes, other avatars, real-client networking, lower-end performance
and cloud saving remain unverified. No gameplay tuning, progression grant,
multiple clients, Studio API enablement or publish occurred. Studio was externally
stopped before installation; no earlier memory inventory was silently restored.
Final QA controls/camera were restored and practice returned to the lobby.

Primary references checked: practitioner carry protocol
https://ny-jss.org/iaido/JSS_Iaido_Reiho_and_Protocol.pdf and Roblox scheduler
https://create.roblox.com/docs/performance-optimization/microprofiler/task-scheduler.

## Superseded by latest clarification
The sword is not held while standing. The body holding-pose implementation above was removed/archived; active cosmetic waist-rest/draw behavior is documented in [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Sword rests at left waist then draws]]. Original action/config/equipment sources are fully restored.
