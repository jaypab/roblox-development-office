# Ball skin and collider drift — 5 November 2026

Follow-up to BALL-BOUNDARIES.md after the user reported the abnormal ball again.
The earlier private physics probes used bare spheres and missed a cosmetic-shell
integration defect. Their successful bounce checks did not prove the visible
ball remained aligned during a real match.

## Confirmed cause

Read-only inspection of the running match found the Championship core more than
11 studs from its gameplay collider. The collider itself was near Y7.15 above
the real pitch top at Y6. Its separately welded cosmetic parts were displaced.
An isolated clone reproduced the engine behavior: a ten-stud BasePart.Position
translation changed the shell's relative position by ten studs; the subsequent
CFrame translation changed the relative position by zero.

Position writes alter WeldConstraint offsets. The new swept collision and
containment repairs introduced those writes, as did existing ice-wall and
blocked-dribble repair paths. Repeated repairs therefore accumulated displacement,
even though the single collider stayed within its intended court bounds.

## Fix

BallMotion's sweep/containment, FrostBarrierService's swept rebound and
BallService's blocked-dribble/non-joint fallback now translate CFrame while
preserving rotation. The complete welded shell moves with the collider.
Shot power, cooldowns, skills, scoring, ownership rules and rebound coefficients
are unchanged. Existing corrupted shells need a fresh skin application or a
fresh Play session; translation alone cannot reconstruct already changed offsets.

The three local files matched the freshly captured running sources before edits.
Baseline: exports/qa/backups/ball-weld-live-20261105.json.
Diff/payload: exports/qa/ball-weld-source.diff and ball-weld-payload.json.

## Verification

The private Studio regression uses actual cosmetic models for Classic, Candy,
Frost, Wisteria, Caldera, Duality, Heaven and Hell. All416 checks passed across
40 successive corner repairs per skin, actual wall/ice sweeps, floor/ceiling
returns, last-safe recovery, kickoff, possession claim and blocked-dribble release.
Maximum relative shell-position drift was0.00006376studs.
The test creates its own ball/actors/geometry, never a profile or saved reward.

QA source: tools/qa/BallWeldProbe.server.luau.
Evidence: exports/qa/ball-weld-evidence.json.

Installed in Edit after the user approved a restart. The three newest Edit
baselines matched before writing; originals and the ball are archived in
ServerStorage.BladeStrikersArchive.BallSkinDrift20261105. All135 inspected active
sources compiled, with zero errors. Fresh Play readback matched all three files.

Actual MatchBall checks used one-client free practice with bots off on the real
Wisteria and Classic courts. All15 assertions passed: native floor drops and
125-stud/s side shots, including reflected travel and shell alignment. Across
227 samples taken after the production Ball:Step, minimum collider/core centre
Y was7.13492 (pitch top6); maximum shell-offset drift was0.00001553studs.
Client PreRender independently measured226 frames: minimum core Y7.13552,
and zero core-to-collider offset in all four cases. Thus the rendered visible
core remained above the floor in these checks.

Initial Heartbeat-wait probes sampled before the production correction and
failed the floor threshold, including a raw centre Y5.95717. Those failures are
retained in the evidence. The final probe observes immediately after the actual
production step, and the independent client render probe checks the displayed
result; neither adds an extra ball correction or changes production physics.
This does not claim the engine never transiently penetrates during simulation.

QA sources also include tools/qa/BallWeldLiveVerification.server.luau and
BallRenderAlignment.client.luau. Helpers/private geometry were removed.
Studio is left in Play, Waiting, Classic theme, bots off. No saved coins, wins,
inventory or settings were granted/reset; temporary free practice gives no reward.
The original donation/free-spin startup GUI waits remain outside this fix.
No external Rojo/Lune/Selene/StyLua gate is claimed; those executables are absent.
No multi-client test or publication. Full human match feel remains for user review.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
