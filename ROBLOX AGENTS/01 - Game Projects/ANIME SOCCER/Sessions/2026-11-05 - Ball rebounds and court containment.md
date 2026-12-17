# Ball rebounds and court containment — 5 November 2026

The user reported abnormal ball bounce, requested skill-compatible ball handling, and explicitly replaced ordinary out-of-play centre respawns with rebounds. Goal/kickoff/round resets remain part of normal match flow.

## Findings and resulting behaviour

The old BallService reset any whole-ball sideline escape beyond FieldHalfWidth + BallRadius + 0.1. With the live 88-stud half-width, that was about 89.25 studs. Existing side boards were centred at ±91.3846 with thickness 1.6923, leaving their inner face at about 90.54; the reset plane was reached before the physical wall. Existing side/end boards were only eight/nine studs high and skill-launched balls could clear them. The old loop also had no general loose-ball swept collision fallback. Decorative net threads were individually collidable.

The installed ball now uses native physics with a server swept-collision fallback for missed contacts. Normal boundary escapes return to the nearest court edge with an inward reflected velocity; they do not invoke Ball:Reset or move to centre. Corners repair both axes. Invalid motion recovers to the most recent safe position. Startup has a centre fallback only if no finite safe position exists. Scoring is checked after collision repair and before containment, preserving the whole-ball goal crossing and partial entry through the open mouth.

BallMotion limits unexpected free-ball speed/spin, damps rolling with the existing 0.32 coefficient, and settles tiny vertical floor chatter. It does not write a controlled character's welded assembly velocity. Explicit floor restitution reduces repetitive hops; native collisions which already reflected outward are not reflected twice. Fresh release resets the sweep start, preventing a stale controlled-ball segment from being treated as free flight. Shot/pass/skill power registries, aiming, cooldowns, ownership, charge/contact timing and target selection remain unchanged.

New BallContainment in Workspace.BladeStrikersWorld has nine editable parts: two sides, four end sections, two above-goal sections and an invisible ceiling. Blockers are four studs thick, with a floor-relative containment height of 64 studs (ceiling Y70 in this court). Both 26-stud goal mouths remain open. BSCourtBall collides with BSBall, not characters; existing low glass boards still block characters. Their visuals/rails align with the court edge, while BSCourtBoards excludes ball collision to avoid duplicate board contacts. NetThread geometry is retained but is no longer an independent collision obstacle. Goal posts, crossbars, solid goal sides/back and goal floors remain in place.

Prototype physics tuning is explicit in BallPhysicsConfig: density0.65/friction0.25/ball restitution0.35, supporting floor restitution0.20, wall0.72, ceiling0.55, maximum speed150 and angular speed140. These are prototype defaults, not final competitive balance or a measured performance guarantee. All blockers remain theme-independent; existing ArenaThemeService material/colour changes continue to work.

FrostBarrierService retains its own ball-only swept rebound, which BallMotion excludes from its general sweep to avoid competing corrections. Actual skill contact tests preserve Resonant Slash and Meteor Burst impulse vectors and ice rebounds. A final native pass test caught and corrected an integration regression: supporting-floor hits must preserve the intended pass recipient; wall/ceiling impacts cancel it. After the fix, an actual rolling targeted pass was received automatically in about0.777 seconds. No reception bypass or client authority was introduced.

## Files and backup

Changed existing runtime source: src/Server/BallService.luau, merged from the newest live baseline. New: src/Server/BallMotion.luau, src/Shared/BallPhysicsConfig.luau and BallPhysicsRules.luau. BallPhysicsRules uses pure scalar calculations. No Game, MatchService, SkillService, FrostBarrierService, progression, input, UI, VFX or animation sources were replaced. The newer lobby-bot functionality remains intact.

Edit-time builder: tools/build_court_ball_blockers.luau. It accepts the existing world, actual field settings and BallPhysicsConfig; use it after creating a fresh world rather than running the old map builder alone. Preparation: tools/prepare_ball_boundaries.py; source diff in exports/qa/ball-boundaries-source.diff. It is a session-specific staged merge and must not replace a newer future live source without another capture/merge.

Backup: ServerStorage.BladeStrikersArchive.BeforeBallBoundaries20261105 includes the original BallService, Pitch and MatchBall, plus the initial BallMotion before the floor-receive correction. Fresh originals: exports/qa/backups/ball-boundaries-live-20261105.json. Installation and correction used fresh source comparisons and compilation before writing. Final source readback matches all four disk files. All3,839 original VFX descendants are retained.

## Actual verification

-68 private real-part court assertions passed: normal/skill speeds32–150, wall energy loss, side/end/corner/ceiling returns, no duplicate native bounce, low floor settling, partial goal entry and whole-ball scoring both ends, local recovery and skill impulse validation. The final extra assertion checks floor-contact receipt preservation.
-29 existing targeted-pass assertions,45 receiving assertions and39 possession/control/swing/goal assertions passed against the proposed BallService. Existing adapters were updated for current charge contexts, eligibility, normal tap speed and the newly requested edge-return expectations. Normal shot/pass mechanics were not changed to make a test pass.
-11 private actual SkillService/FrostBarrierService integration assertions passed: real ice wall spawn/rebound, no double reflection, Meteor Burst launches, Resonant Slash consumes one contact, and the resulting ball impulses survive BallMotion.
-One-client native-physics probe used nine private elevated test balls for4.003seconds/149heartbeat samples. All43 assertions passed: native side/corner/ceiling rebounds, contained free flight, speed bounds, no invalid recoveries, floor settling and exactly one open-goal score. Largest observed heartbeat interval0.0866seconds is an uncontrolled sample, not a device performance benchmark.
-Separate native rolling-pass probe initially exposed the floor-receipt regression, then passed after correction:41samples/~0.777seconds until the intended recipient claimed the ball. The initial failure and QA dependency setup errors are diagnostic results, not acceptance evidence. The corrected production source and permanent assertion are installed.
-134 active sources compile with zero errors. Final readback has zero mismatches. Final Play has all nine blockers, zero test helpers and no new ball runtime error in the inspected console. Existing Donate/FreeSpin startup waits remain outside this task.

Tests used private geometry and production modules in one Studio client; they did not inject a result, mutate a live player's profile or launch multiple clients. User/admin bot activity started during the session and was not used as proof of a completed natural match. Restarts were required for installation/correction/cleanup; final Studio is fresh Play in Waiting with bots off. No coins, wins, skills, inventory or settings were granted/reset. No publication or completed cloud place-save claim. Published-client/network concurrency and human judgement of the final bounce feel remain unverified.

Evidence: exports/qa/ball-boundaries-final-evidence.json and ball-boundaries-final-state.json. The earlier ball-boundaries-20261105.json is the pre-final floor-receive checkpoint. QA sources: verify_ball_boundaries.luau, verify_ball_skill_contacts.luau, prepare_ball_regression_fixtures.py, qa/BallBoundaryPhysicsProbe.server.luau and qa/BallPassPhysicsProbe.server.luau. All private scenes/scripts/modules were removed from the active place.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
