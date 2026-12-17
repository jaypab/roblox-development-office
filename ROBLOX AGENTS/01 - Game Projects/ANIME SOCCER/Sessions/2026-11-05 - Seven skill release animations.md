# Seven skill release animations — 5 November 2026

The user requested release animations for every skill using roblox-animation and
roblox-vfx, then approved reuse of the project's R15 rig and imported skill VFX,
paused controls and authorized the install/restart checks.

## Authored clips

| Skill | Internal ID | Clip length | Existing release cue |
| --- | --- | --- | --- |
| Heart Surge | LoveBoost |0.80s|0.65s charge presentation; boost still starts immediately |
| Stillwater Domain | DeadCalm |0.60s|0.25s existing windup |
| Heavenfall Pulse | BigBeam |0.60s|0.20s existing windup |
| Resonant Slash | TengenSlashes |0.55s|0.20s existing windup |
| Flash Intercept | InterceptLunge |0.40s|Immediate drive |
| Frost Barrier | FrostBarrier |0.55s|Immediate wall; upward follow-through |
| Meteor Burst | BigBoomDrop |0.65s|0.30s existing projectile release |

Each clip has five FK poses, authored at30fps, with segment easing, torso/shoulder
movement, follow-through and recovery. Only eight upper-body joints are posed.
Root/hips/knees/ankles remain under existing locomotion, jump and dash control.
The sword is drawn for Resonant Slash and kept at the waist for other cast gestures.
Existing ordinary swing, hold, run, dash and jump clips/IDs remain unchanged.

The sword-cut intent uses the [BKA beginner guide](https://www.britishkendoassociation.com/wp-content/uploads/2020/11/beginnersbooklet2014.pdf)
as a grip/cutting sanity reference, with exaggerated game timing. Preview review
caught a blade-direction problem; the wrist FK was corrected before final export.
Exact matrices drive both Blender renders and the runtime sampler.

## Runtime and VFX

SkillService emits one Cast message only after a successful, validated activation.
The server supplies StartedAt, ReleaseAt and the character instance. It retains
all existing cooldown, skill power, target, movement, wall, projectile and ball
rules. Client animation markers never determine gameplay contact.

SkillEffects routes Cast/Reset into the existing ActionAnimation writer. That
writer blends sampled upper-body poses after locomotion/jump/dash without adding
a competing joint-writing loop. It samples using synchronized server time,
retimes the anticipation to the existing release cue, ignores stale character
instances, and recovers or yields to a normal action. The legacy generic sword
windup is removed only from Resonant Slash/Meteor Burst skill activation.

SwordCarry receives the same Cast cue: draw for the slash, stow during other
gestures, then resume its existing movement/idle rules. Existing later
SwordGripAlignment changes were present only in live Studio; the merge preserves
them rather than replacing the newer live baseline with older disk code.

Original skill VFX templates and the3,839-descendant original VFX library were
not edited. Existing effects stay on their original approved server events.
Early/mid/late0.06/0.22/0.48s phase-frozen native auditions reviewed all seven on
light/dark ground. The disposable audition copy alone exposes the runtime effect
helper and disables distance culling outside the arena. Those changes never ship.
Initial private-preview export/distance errors were corrected before reviewed
captures. Phase-capture IDs are recorded in the evidence.

## Assets, files and backup

Seven editable KeyframeSequences, Action2 priority, Release/Recovery markers:
ReplicatedStorage.BladeStrikersAssets.SkillAnimations. No uploaded animation IDs
were invented or minted. Runtime uses the saved upper-body pose data replayed by
each viewer from server messages; it does not depend on session-local clip IDs.
Temporary registered IDs were used only to prove native sequence load lengths.

Modified: src/Server/SkillService.luau; src/Client/ActionAnimation.luau,
SkillEffects.luau and SwordCarry.client.luau. New: src/Client/SkillReleasePose.luau.
The unchanged live SwordGripAlignment dependency was also captured to
src/Shared/SwordGripAlignment.luau so the local source includes that newer module.
Specs, rig, exact-matrix sequence builder,266 rendered frames, Blender Actions,
two-angle GIFs, decoded GIF checks and overview live in assets/animations/SkillReleases.
Author/build/render helpers are tools/author_skill_releases.py,
prepare_skill_releases.py, render_skill_releases.py and encode_skill_releases.py.
The preparation script is session-specific and must not overwrite future live
edits without another baseline capture/merge.

Backup: ServerStorage.BladeStrikersArchive.SkillReleases20261105, including
the original four scripts and uploaded CharacterClips. Additional pre-recovery-label
copies preserve the first installed revision. Fresh disk baselines are in
exports/qa/backups/skill-release-edit-20261105.json and skill-release-carry-20261105.json.
Install/correction compared newest sources before writing.136 inspected active
sources compiled without errors; final five-source readback matched.

## Actual checks and limits

- Blender rendered266 frames from two angles, baked to Actions. Maximum joint
  anchor error0.000000123studs; unchanged feet had zero displacement. Contact
  sheets and decoded final GIF frames were reviewed, including the corrected cut.
- All seven real KeyframeSequences loaded in Studio at authored duration with
  Release markers and zero leg poses.
- One-client practice with two incrementally spawned registered avatars passed27
  server assertions: all seven genuine uses, exactly one approved cast cue each,
  unchanged release timings and cooldown denial with no animation cue.
- The viewer observed all seven skill animations and existing VFX. Moving Heart
  Surge/Meteor casts showed leg-angle variation; no leg poses were added by skills.
  One stale DisplaySkill label appeared when Flash Intercept auto-received the
  ball and normal Control superseded it. Clearing that label with the replacement
  action fixed it; the focused retest passed9 server assertions and observed
  skill presentation, leg movement and recovery.
- Native C/Space/W exercise observed the real human's Heart Surge presentation,
  moving/jumping leg variation and recovery. Additional human casts appeared in
  the session; exact input-event counts are not an acceptance claim.
- An initial fixture found Practice instead of its required Waiting phase and
  ran zero skill cases. It is diagnostic setup evidence, not a passed run.

Evidence: exports/qa/skill-release-evidence.json. Observers:
tools/qa/SkillReleaseClient.client.luau and SkillReleaseServer.server.luau.
All temporary observers, stage rigs and copied QA modules are removed. Cleanup
returned to Waiting with bots off; a later session was at Kickoff with two
practice bots on final readback. That session was left running. No saved coins/wins/inventory/settings or
human skill unlocks were granted/reset. Tests changed only temporary bot skill
selection/readiness in free practice, which awards nothing.

No multiple clients, publication or completed cloud-place-save claim. Real
multi-player networking and subjective approval of all animations remain
unverified. R15 is the current project rig; no new R6 skill clips were authored.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
