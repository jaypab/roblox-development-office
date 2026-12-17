# Random kickoff placement — 6 November 2026

User requested random arena placement/spawn at every kickoff and after goals.
Server-generated layouts now replace the fixed formation slots at match kickoff,
the kickoff following each goal celebration, and the overtime center restart.
Both real participants and registered bots use the same placement plan. Team
membership, team slots, avatar appearances and existing animations are retained.

Each team stays in its own half. Equal teams receive a 180-degree mirrored layout
for equal coverage and distances from the ball; assignment within each team is
shuffled independently. A shuffled grid with bounded positional jitter guarantees
spacing without an unbounded rejection loop. On the existing 300-by-176 pitch,
prototype defaults provide 22 studs of center-line clearance, 14 studs of boundary
inset, at least 22 studs between teammates, and up to 5 studs of jitter.

The plan is cached for the whole kickoff. Repeated Place/PlaceAll calls, character
recovery and countdown completion reuse it rather than drawing more random
positions. Goals keep the existing celebration first, then generate the next
layout when Kickoff starts. Practice bots no longer teleport back to their prior
spawn during GoalReset. Golden-goal results still end the match normally.

Initial untimed free-practice entry retains its existing placement; its post-goal
kickoffs use the new random plan. The ordinary fallback formation remains for
actors without a current kickoff assignment, including incremental practice joins.

## Source changes

* `src/Shared/KickoffPlacement.luau`: pure scalar grid, shuffle, jitter and mirror.
* `src/Shared/PrototypeSettings.luau`: four prototype kickoff distance settings.
* `src/Server/PlayerService.luau`: prepares/caches the plan, faces actors toward
  center, clears old linear/angular velocity, refreshes movement samples, aligns
  bot steering and includes participant practice bots in PlaceAll. Waiting actors
  still go to the lobby.
* `src/Server/MatchService.luau`: generates once at Kickoff/Overtime, clears the
  cache with the roster and removes earlier redundant/old-plan placement calls.
* `src/Server/PracticeBots.luau`: skips the old GoalReset teleport; the repaired
  R15 avatar and animation path remains intact.

All four existing targets were captured from the newest live source before
preparing changes. This preserved newer live NormalStrikeSpeed=28 and
GoalResetSeconds=4 settings absent from the older disk file. All four Edit sources
were compared exactly against that baseline before installation, all proposed
sources compiled, and originals were cloned to
`ServerStorage.BladeStrikersArchive.RandomKickoff20261106` before any write.
Final live readback matches all five disk sources.

## Verification and limits

33,376 isolated checks passed against the proposed production modules. They cover
300 seeded layouts each for 3v3 and 5v5, own-half/center/edge clearance, pairwise
spacing, mirrored fairness, deterministic seeds, changing layouts, empty/unequal
practice counts and 250 downward raycasts on the current actual arena floor.
Controlled 3v3/5v5 lifecycle fixtures verify selected/waiting isolation, one initial
generation, no goal-celebration teleport, one fresh generation after the goal,
stable repeated placement, unchanged teams, upright center-facing transforms,
cleared momentum, paused/resumed match time, overtime generation and lobby cleanup.
Fixtures use fake actors/clocks and isolated character objects; arena theming and
celebration transport are stubbed to avoid changing the live match during checks.

Five proposed sources compiled before installation; afterward all 152 active
sources compiled with zero errors. All five final source comparisons passed.
Rojo/Lune/Selene/StyLua are unavailable on this machine; their gates are not
reported as passed. Machine setup was inspected read-only; no tools installed.

The controlled one-client/two-bot runtime fixture stopped at its fresh-Waiting
precondition because the user had already started practice. It made no match
changes. The user then explicitly chose to test personally, so no additional
goal forcing, repositioning, restart or input was performed. A passive client
observer saw the existing run animation playing (40 frames) but captured no
kickoff window; this does not prove live reset placement. Native state later
reported generation 7 during the user's ongoing Playing session. That counter
and source readback confirm the path is installed, not visual approval.

Controlled live goal-reset/animation acceptance remains with the user. No
multiplayer test or full theme-by-theme native test was performed. Temporary
runtime and observer scripts were removed, and the ongoing user match was left
running. No economy/profile mutations, publication or cloud-save completion claim.

Evidence: `exports/qa/kickoff-placement/evidence.json`, captured source baselines,
`sources.diff`, `tools/qa/KickoffPreflight.luau` and
`tools/qa/KickoffRuntime.server.luau`.

## User check

Start or continue an arena match, note current positions, then score. During the
celebration, actors should stay at their scoring-time locations. At the next
kickoff they should receive new separated positions in their own halves, facing
center. When the countdown ends, the layout should remain stable and normal
movement/run animations should resume. Repeat a goal for the other team.


[[01 - Game Projects/ANIME SOCCER/CURRENT STATE]]
