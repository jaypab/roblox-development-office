# Dribble dash/jump retention - 7 November 2026

User reported possession slipping away during dash/jump. Reproduced in native
one-client Studio: landing compressed root Y to 8.9668 and the welded ball center
to 6.8028 (vertical velocity -62.71). BallMotion.Contain treated this held ball
as loose floor penetration and called SetOwner(nil), destroying BSDribbleJoint.
This was an automatic physics release, not a shot or opponent steal.

BallService.DribbleOffset now raises the massless ball's local joint offset when
landing compression puts it below SurfaceY + BallRadius + DribbleClearance.
Heartbeat updates the Weld.C0, never teleports a welded character assembly.
BallMotion.Contain now skips held balls, consistent with existing Sweep/Limit
guards. Actor validation and real wall/obstacle sweeps still govern possession;
shots, opponent controls and approved skill impulses remain unchanged.

Fresh live BallService, BallMotion and PlayerService were inspected; only the
two ball modules changed. Concurrent ArenaTravel behavior in PlayerService was
preserved. Original sources archived at
ServerStorage.BladeStrikersArchive.DribbleLanding20261107. Final source snapshots
are exports/qa/dribble-retention/final-sources.json. The earlier sources.json is
the initial staging checkpoint, before the held-containment guard correction.

## Verification

Native keyboard checks after installation: moving jump + midair dash + landing,
ground dash, and repeated jumps retained the same human owner and live dribble
joint. Landing ball Y settled at 7.31. Logged SetOwner(nil) calls after the fix
were only deliberate test-case resets. Actual mouse tap released possession and
removed the dribble joint normally. Bots were disabled to exclude steals.

Isolated Edit tests using production modules and real query geometry passed:
landing clearance, airborne follow height, no held containment rewrite, actual
wall Spherecast detection and possession release, loose-ball floor recovery,
and landing clearance with private-practice SurfaceY300. Both final modules
compile and match staged sources. QA scene, clones and script removed after Play.
Tests: tools/qa/DribbleRetentionProbe.server.luau and verify_dribble_retention.luau.
No multiple clients, purchases, inventory grants or publication. Real latency and
multi-player ownership handoff remain untested.
