# Opponent-blocking ice and expanded Heavenfall Pulse â€” 5 November 2026

The user requested Frost Barrier to block opponents, a larger Heavenfall Pulse
range, and loss of held possession when the beam hits an opponent.

## Installed behaviour

Frost Barrier keeps its existing three-second lifetime, eight-stud wall height,
curved geometry, ground pattern, wind and loose/struck-ball rebound.
The caster and teammates can pass through; opponents collide with the ice while
walking or dashing. It remains a finite physical wall rather than an infinite
vertical blocker. Existing owner death/leave/round cleanup remains, with removal
also applied when the caster changes team.

TeamCollisions uses two character groups and two team-owned ice groups.
Character groups still ignore balls and each other, meet the ordinary player
court boards, and ignore the upper ball-containment cage. Authoritative membership
selects the group; player respawns/new body parts and bot team updates refresh it.
Player dash obstruction and bot dash planning use the actor's collision group,
so friendly ice is passable and enemy ice stops a dash.

Heavenfall Pulse's prototype radius increases from10 to18studs. Its ground VFX
scale increases from0.08 to0.144 to match that expansion. The upright column
scale0.08, height settings, push speed65, duration and cooldown are unchanged.
An affected opponent's held ball drops loose; possession never transfers to the
caster. Friendly/self possession and carriers outside the circle are preserved.
The ball is released before taking server ownership for the push, because
ordinary player-ball release can restore automatic character ownership.

Native Backpack skill descriptions were updated, with their original labels
and layout retained. Original imported VFX/meshes and release animations remain.

## Files and backup

Changed: src/Shared/SkillConfig.luau; src/Server/PlayerService.luau,
PracticeBots.luau, FrostBarrierService.luau and SkillService.luau.
New: src/Server/TeamCollisions.luau. tools/build_court_ball_blockers.luau also
excludes the team character/ice groups for future court generation.
The preparation helper tools/prepare_frost_beam.py is session-specific and must
not replace future live work without a fresh capture/merge.

Five original modules were captured from the newest live Edit source, matched
to disk and backed up in ServerStorage.BladeStrikersArchive.FrostBeam20261105.
BeforeDescriptionUpdate holds the prior Config and two native description labels.
Disk baseline: exports/qa/backups/frost-beam-live-20261105.json.
All137 inspected active sources compiled without errors; final six-source
readback matched. The original VFX library retains3,839 descendants.

## Actual verification

One Studio client with two incrementally spawned registered avatars passed69
assertions against the actual running services and native physics:

- Both teams' opponents stopped at the ice; allies walked through. Opponent
  final Z was about-6.25/-6.26, versus friendly travel to about-20.85/-21.12.
- Both teams' hostile dashes stopped; friendly dashes crossed. Enemy final Z
  about-3.41/-4.71 versus allies-16.73/-17.71.
- Real loose balls rebounded from both wall groups. The wall expired at its
  original three-second deadline. Ball/player-board/cage collision exclusions
  passed for both character groups.
- Actual beam activation pushed the real human carrier at16studs, outside the
  previous radius. The dribble joint disappeared, possession cleared, normal
  free-ball properties returned, and both loose ball and active push remained
  server-owned. One target/ball was counted once.
- A20-stud carrier was unaffected; a nearby teammate and the caster retained
  their own held ball. Column scale and push force remained unchanged.
- Native early/mid/late0.06/0.22/0.48s beam VFX were frozen and visually reviewed:
  expanded ground cracks and the upright column. Capture:
  expanded-heavenfall-phases-final. The preview used disposable client copies.

Initial walk probes failed because a newly cloned friendly Humanoid remained
in FallingDown; the fixture now waits for spawn settling, separates characters
and refreshes their normal movement speed. Passing thresholds were not relaxed.
The initial private visual preview was distance-culled before its camera moved;
setting that camera before emission corrected the preview, without changing
production culling. One dash-check attempt was not executed after usage-limit
approval review failed; it executed normally after the user requested continue.

Evidence: exports/qa/frost-beam-evidence.json. The prior walking/beam checkpoint
is frost-beam-before-dash-check.json. Fixture: tools/qa/FrostBeam.server.luau;
visual helper: tools/qa/BeamRangePreview.client.luau.

Temporary scripts, preview copies, frozen effects and camera override were
removed; camera restored. Final Studio is Play/Waiting with bots off. No profile,
inventory, coins, wins, saved settings or human skill unlocks were granted/reset.
No multiple clients, publication or completed cloud-place-save claim.
Real multiplayer concurrency and broader competitive balance remain unverified.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
