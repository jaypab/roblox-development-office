# Timed AI practice — 1 November 2026

Continued development with optional timed bot matches. In practice setup, spawn a
balanced 3v3 or 5v5 roster, then choose Start timed match. Incomplete rosters and
requests outside free practice are rejected by the server.

The existing round lifecycle provides kickoff, four-minute regulation, clock
pauses during goal resets, uncapped first-goal-wins overtime and results. A high
score does not end regulation. Results return to free practice with scores and
clock reset and the roster retained. Return to free play can cancel a practice
round; Leave practice returns to Waiting. Arena/roster changes are locked during
the timed lifecycle. Bots remain practice-only and never count as connected
Players, official votes, minimums or random-selection candidates.

## Actual checks

- 44 fake-clock production Match checks passed across both formats: guards,
  balanced roster, kickoff/action eligibility, four-minute clock, goal pause and
  resume, regulation result, golden goal, retained/frozen result roster, free-play
  return/restart and exit. The first fixture lacked a script environment and failed
  before assertions; corrected checks alone count.
- 59 existing official match regressions passed against installed source.
- 27 project scripts compiled at the checkpoint. Final five affected sources
  compiled and matched disk after line-ending normalization. A separate check
  confirmed timed practice rejects SpawnOnly roster changes. Original VFX count
  remains 3,839.
- UI regenerated from the JSON generator; preview inspected; strict layout check
  returned zero failures/warnings. Real rendering/input remains pending.

The one-client avatar integration was interrupted when Studio returned to Edit
before result collection. No live pass or natural four-minute round is claimed.
The user subsequently requested keeping Studio in Edit. Final observed mode is
Edit, no runtime QA runner remains, and further Play tests await a changed user
direction. Live checks must cover both formats and the rendered clock/input.

Backups: exports/qa/backups/pre-timed-practice-2026-11-01.json and
ServerStorage.BladeStrikersArchive.BeforeTimedPractice20261101. Evidence:
exports/qa/timed-practice-final-2026-11-01.json, superseding the earlier inconclusive
source-recheck artifact. Newer concurrent SpawnOnly bot/controller edits were
inspected and preserved; the final source check includes them.

No cloud save/reopen, publication, real networking or release signoff is claimed.
Rojo/Lune/Selene/StyLua gates remain unavailable as previously recorded. Currency,
shops, crates, inventory and persistence remain deferred.

## Results recovery follow-up

An added spectator-order fixture reproduced a stuck Results state: automatic
return selected the first connected player as the authorization identity, which
could be a waiting late arrival. Results now calls an internal transition directly;
the player-requested free-play action still validates participation. Waiting
spectators remain unassigned and cannot cancel or act in the round.

The expanded timed suite passes 60 checks across both formats, including the
previously failing spectator case, zero-human shutdown and transition to official
voting when six real humans connect. All 59 official regressions pass again.
The changed MatchService compiled and matched disk; VFX count remains 3,839.
Evidence: exports/qa/timed-practice-spectator-fix-2026-11-01.json. Backup:
ServerStorage.BladeStrikersArchive.BeforePracticeResultSpectator20261101 and
exports/qa/backups/pre-practice-spectator-fix.json. These are Edit-only fixtures;
live tests remain pending and no Play start occurred in this follow-up.
