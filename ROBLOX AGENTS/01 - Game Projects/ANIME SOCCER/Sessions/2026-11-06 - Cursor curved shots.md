# Cursor-directed curved shots — 6 November 2026

User explicitly selected curve BOTH the physical ball and guide toward the mouse
cursor. Cursor aim is captured at swing release; no homing or cursor steering after
release. Shift-lock uses the screen-center ray, normal mode uses mouse position.
Ray projects onto the pitch plane (bounded far-ray fallback). Shared CurveShotRules
calculate launch direction and a bounded yaw turn used by preview and server.

Server rejects malformed, nonfinite and over650stud aim vectors. Existing charge,
contact delay/window, reach/occlusion, ownership, team and actor validation remain.
Only validated normal strikes install a curve; missed/cosmetic lobby swings do not.
The server alone rotates horizontal velocity during the short curve window;
vertical velocity and horizontal speed are retained (no extra power). Initial aim
angle and total bend each capped70degrees. Prototype duration0.45–0.85seconds
based on power; aim-bend ratio1.2. All tunables in CurveShotConfig.

Curves clear on possession changes, new strikes, skill impulses, resets and wall/
ceiling or boundary returns; floor contact can retain the short curve window.
Legacy bot/no-payload swings stay straight. Targeted passes retain existing straight
recipient aiming and automatic receive rather than curving away from teammates.
Guide still previews only the initial bounded path and obstacle stop; interception,
contact-time movement and later rebounds can alter actual travel.

21 private rule/contact integration checks passed, including malicious aim vectors,
curve symmetry/limits, stable speed/vertical velocity, frame-independent turn,
release aim capture, successful server contact, legacy bots and targeted receive.
166active sources compiled. Fixed-target Edit probe visually showed curved dotted
path and endpoint;14dots visible before distance cap. It is static visual evidence,
not proof of a moving native Play shot. User does native testing; no Play launched,
multiple clients, profile changes or publishing. Studio left Edit; fixtures removed
from active trees/Workspace, reusable verifier uses archived private candidates.
Backup: ServerStorage.BladeStrikersArchive.CursorCurve20261106.
Evidence: exports/qa/curve-shot/verification.json.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]


Final session update: user started Play during optional verifier repeat; Edit unavailable, session left running. Earlier21 private passes/166compiles remain evidence. No agent Play launch.
