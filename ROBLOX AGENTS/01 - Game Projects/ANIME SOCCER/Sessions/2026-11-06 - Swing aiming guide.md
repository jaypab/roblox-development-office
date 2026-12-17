# Swing aiming guide — 6 November 2026

User requested the reference-style dotted ball direction guide during held/released
swings. Added BladeStrikersAimGuide client module with18 reused noncolliding markers
(or10 with reduced effects), a gold endpoint triangle and a0.22second follow-through.
Only the local client creates it. No remotes, ball writes or gameplay strength changes.
Shows only for live participants near a reachable ball; hides on cancel, death,
menus, lost focus, waiting/phase changes and respawn. Custom shot/pass bindings remain.
Target passes aim toward the selected teammate; ordinary swings use character facing,
as the server does. Charge uses the server's tap-offset power formula. Match state
now exposes the existing shot tunables, without changing any server shot behavior.

Forecast uses initial server speed/lift, gravity, floor bounce/drag, bounded distance
and collision spherecasts stopping at a wall. It is an approximate initial path,
not a promised final landing location: moving actors, contact-time movement,
interceptions, skill effects and later rebounds may change the actual ball path.
Updates at20Hz with a fixed pool of19parts, no per-frame instance creation.

13 pure trajectory checks passed;163 active sources compile. Edit fixture confirmed
visible dotted guide and endpoint, follow-through, hide/cancel, noncolliding parts;
static screenshot reviewed. Initial exact floating-point equality in the fixture
was corrected to a tolerance; no failed check is counted as a pass. Native moving
swing/target-pass test remains for the user. No Play launch, multiple clients,
publishing or profile changes. Temporary visual fixture removed, Studio left Edit.
Backup ServerStorage.BladeStrikersArchive.SwingAimGuide20261106. Evidence in
exports/qa/aim-guide/verification.json; tunables in AimGuideConfig.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
