---
type: session
project: Blade Strikers
created: 2026-10-31
updated: 2026-10-31
---

# Bot movement smoothing — 31 October 2026

The user reported other actors looking laggy, specifically the avatar bots. The
current nine-bot implementation snapped root facing every 0.15-second AI decision,
made all decisions in a single batch, and used abrupt arrival/run-track thresholds.

## Changes

PracticeBots now separates continuous steering from tactical decisions. Every
active bot receives movement/arrival updates on every server Heartbeat. Movement
speed eases toward the existing normal/carrier limit and slows near its destination.
Facing requests set a target for a physical AlignOrientation, rather than assigning
root CFrame during play. Actors still teleport for explicit spawn/phase placement.
NPC physics stays server-owned; no client proxy rigs or extra clients were added.

The turn controller uses prototype responsiveness 18, a 10-rad/s speed ceiling
and 1,000,000 torque. AI waits until its facing dot reaches 0.97 before charging or
releasing a pass/shot or attempting a near-ball challenge/claim, so smooth turning
does not send shots in the old direction. Existing contact timing and validation
are unchanged. Phase resets clear destinations and reset turn targets at the spawn.

Tactical updates retain a nominal 0.15-second cadence, stagger their initial phases
and use a round-robin budget of at most three decisions per simulation step. The
cursor prevents later bots being starved when a frame runs slowly. All bots still
steer each frame when tactical work is deferred. Steady-state roster reconciliation
runs at most every 0.35 seconds, while pending avatar spawns remain incremental.

Client bot locomotion smooths measured speed and uses separate start/stop thresholds
plus a short idle grace period to avoid restarting the run track for tiny speed
changes. Dash/air states still suspend running. The user's animation IDs and
local human movement controller were not replaced. Changed files are PracticeBots,
PrototypeSettings and client RunAnimation.

## Verification

Three changed sources compiled in Edit and exactly matched disk after installation
and again in Play. Backup: ServerStorage.BladeStrikersArchive.
BeforeBotSteering20261031_1793441943 and
exports/qa/backups/pre-bot-smoothing-2026-10-31.json. No concurrent source was
overwritten: an Edit dispatch refused after Studio entered Play, then a guarded
retry succeeded. No cloud save/reopen or publishing claim.

The final focused integration passed **19 checks**. A controlled 90-degree turn
changed no root CFrame when the facing request was issued, converged above 0.99998
dot, peaked at about 5.18 rad/s and stayed within one stud of its initial position.
Largest sampled turn step was 18.23 degrees in that run. Real forward movement,
arrival-speed limits and controlled-ball following passed; measured ball error
through the turn was zero. Nine-bot sampling observed 1,521 steering calls across
169 Heartbeats, at most three tactical decisions in a frame, and at least 19
decisions for every bot during the three-second window. Teams remained 5/5 with
one connected human.

The updated possession/avatar/team/arena integration passed **56 checks**, including
center claims in four directions, run/dash/jump ball following, release physics,
AI passing/closing/jumping and both practice formats. Its fixture now sets an
explicit steering target for controlled poses and waits for real aiming alignment;
it no longer assumes an instantaneous Face call or overrides only Humanoid.Move
while the continuous controller remains active.

An uncontrolled five-second client sample before the change recorded median/p95
frame times 37.38/50.47 ms and a largest observed heading step of 178.13 degrees.
Afterward, the nine-bot sample recorded 21.15/37.11 ms and 22.83 degrees. The latter
observed the uploaded run track on 1,530 of 1,533 eligible moving samples. These
samples do not match camera, actions, focus, warm-up or phase resets; they support
local observation, not a causal FPS benchmark or all-device guarantee. The first
post-change sampler had a parse error; only the corrected sample is counted.

Evidence: exports/qa/bot-smoothing-2026-10-31.json. Temporary observers/scripts and
result folders were removed. Studio remains in one-client 5v5 practice with nine
bots, preserving the selected format. Original VFX count remains 3,839.

The user reviewed the updated practice session and confirmed: **"Movement looks
smoother."** This closes the qualitative local bot-movement review for the observed
session. Real remote-player interpolation, actual
network concurrency, long sessions and lower-end device performance are not
verified by these NPC checks. Bots remain practice-only; official player voting,
selection/minimums and waiting rules are unchanged.
