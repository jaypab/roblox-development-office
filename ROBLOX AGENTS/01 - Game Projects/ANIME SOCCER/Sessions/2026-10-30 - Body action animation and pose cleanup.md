---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# Blade Strikers Prototype 0.1.4

30 October 2026. Continues the first playable scope from GDD 0.1. Testing remains
single-client Studio practice with lightweight bots; no multi-client relaunches.

## Action presentation

The character now participates in the sword action: a short wind-up and follow-through
for strikes, a receiving pose for control, a torso/arm lean for dash and a wind-up
while charging. These are procedural prototype poses layered over ordinary run/idle
animation. They do not move the root or change gameplay ranges, possession or power.
The existing sword-grip motion and matching Fire/Water/Beast effects remain separate.

The layer supports current AnimationConstraint avatar joints and older Motor6D joints.
The actual live R15 avatar has 15 AnimationConstraints and one sword-grip Motor6D;
the simple R6 bots use Motor6Ds. It retries joint discovery while characters load.
Only an actor's own previous presentation offset is restored before Animator runs,
then a new offset is applied during PreSimulation. Completed/cancelled actions recover
instead of accumulating a lasting joint rotation. Distant actors skip pose updates.
Bot running motion remains compatible. No animation asset was uploaded or published.

## Verification

The initial live check caught an incomplete-rig cache; after fixing discovery,
13 one-client presentation checks passed. They covered player Strike/Control/Dash
joint offsets and recovery, server charge state and cancellation, the preserved sword
bind pose, and the same animation layer on a temporary R6 bot fixture. The R15 test
observed six tracked body joints, with four posed for Strike, five for Control and
three for Dash. The R6 fixture tracked three relevant joints and recovered after a
strike. The temporary fixture was removed. This verifies local presentation and
cleanup, not actual multi-client replication or final animation quality.

Ball regression results and final compile/source-match counts are retained in
exports/qa/action-animation-0.1.4.json. Two additional checks cover clearing bot
charge attributes on round changes/removal, preventing a stale wind-up pose.

The baseline 0.1.3 source remains in ServerStorage.BladeStrikersArchive.
Prototype013BeforeActionAnimation and exports/qa/backups. Original source assets
remain intact. The main place remains 98732023665160; no public release was made.

## Still open

Human assessment of sword timing, body poses and ball feel; more complete action
clips and style-specific choreography; suitable-hardware real player networking
tests; final competitive tuning and device profiling. Bots remain 2 by default,
with 5 or off selectable. The later economy/crate/persistence scope is unchanged.

## Primary references

Checked 30 October 2026: [Motor6D timing and avatar joint migration](https://create.roblox.com/docs/reference/engine/classes/Motor6D),
[AnimationConstraint transforms](https://create.roblox.com/docs/reference/engine/classes/AnimationConstraint),
and [RunService animation/simulation phases](https://create.roblox.com/docs/reference/engine/classes/RunService).

Final verification: 28 ball checks passed, 13 live presentation checks passed, and 14 production sources compiled and exactly matched local files. The 49 match checks from 0.1.3 remain the earlier match evidence; they were not rerun for unchanged match logic.

Files changed: src/Client/ActionAnimation.luau, Effects.luau, Controller.client.luau, src/Server/BallService.luau, src/Shared/DesignConstants.luau and tools/package_install.py; local prototype notes, README, action QA and evidence. Original VFX/swords were not modified. Reviewed AI Instructions, Home, Master Index, recent Development Log, Current State, GDD/project guidelines, latest prototype note and affected live sources. Updated session/state/system/mechanics and navigation/log pointers. No publishing; single-client testing only.
