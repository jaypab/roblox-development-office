# Straight shift-lock and curve alignment — 6 November 2026

User requested all shift-lock swings be straight and better physical ball following
of the curved guide. While the user kept Play running, no installation occurred.
After the user stopped testing and authorized installation, all eight Edit sources
were freshly captured and merged. Play remains stopped for the user to start.

Shift-lock explicitly sends Straight=true, without projecting the offset camera ray.
The guide similarly skips cursor planning and uses character facing. Server accepts
this bounded straight mode without a cursor vector, rejects nonboolean flags and
never attaches a curve to that shot. Targeted passes remain straight to recipients.
Free-cursor aim retains the approved release-locked curve. Release-facing is stored
with the shot so animation/body rotation during contact delay does not change the
reference used to calculate a cursor bend. Normal reach/occlusion checks stay live.

Curve velocity now turns in PreSimulation, before physical integration, rather than
Heartbeat after it. Shared Prepare uses the upcoming interval's midpoint tangent,
accounts for the partial interval crossing the curve end and tracks applied yaw.
The guide integrates the same turning method at1/120s substeps rather than one
coarse turn per visible dot, with one obstacle sweep per visible segment. No extra
physics speed/ball teleporting is introduced. Normal floor corrections preserve
remaining curve and targeted-pass intent; side/end/ceiling repairs cancel them.

33 private checks passed, including earlier curve/contact safety and new shift-lock
intent, malformed flags, pre-physics method, ground/boundary/ceiling correction.
Planar midpoint integration error vs an analytic circular arc:0.00566stud at30Hz,
0.00147at60Hz and0.000267at120Hz. These are isolated yaw math results, NOT native
ball landing/network accuracy. Ground friction, contact-time movement, interception
and collisions still affect the actual path. Native user test is pending.
170active sources compile; fixtures archived outside active script trees. No Play
launch/restart, multi-client test, profile writes or publish by the agent.
Backup: BladeStrikersArchive.StraightCurveAlignment20261106.
Evidence: exports/qa/curve-alignment/verification.json.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
