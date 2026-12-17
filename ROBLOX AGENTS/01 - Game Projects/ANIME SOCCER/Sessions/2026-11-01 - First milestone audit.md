# First playable milestone audit — 1 November 2026

Existing place **98732023665160**. Design authority: docs/GDD-v0.1.md.
**Implementation exists; milestone completion remains unproven.**

| GDD requirement | Implementation and scoped evidence | Remaining gate |
| --- | --- | --- |
| 1. Lobby, field, goals | Enlarged 300 x 176 prototype arena, covered stands/static audience and separate lobby; polish_arena.luau and PROTOTYPE-0.1.1.md | Human scale/access review; finished art deferred |
| 2. Vote, random selection, equal teams, surplus waiting | MatchRules/MatchService; latest official fixtures pass 59 checks; bots excluded from connected pool | Separate real 6/10-player tests plus surplus, joins and disconnects |
| 3. Regulation, goals/reset, golden-goal overtime | MatchService/BallService; 60 fake-clock, 37 live timed-AI and 10 HUD checks; natural 3v3 completed Red 1-0 with ~240 active seconds | Natural 5v5, setup-button input and real teams |
| 4. Pass/shot, control/dribble, challenges | BallService/PlayerService; 15 live client-remote checks; Studio F steals from both teams; user confirmed complete right-click selection/pass/automatic receive flow | Broader game feel and real contests/latency unverified |
| 5. Directional dash, Shift Lock, PC inputs | Controller, animation/effect modules; uploaded run/swing/hold and authored directional dash/jump | Human action feel, remote-viewer animation and device review |
| 6. Starter styles, VFX, HUD | Fire/Water/Beast, per-style slash axes, own dash/default fallback, HUD and arena/practice controls | Live timed controls/clock, crowded effects, real selected/waiting viewers |
| 7. Scoped tests and preservation | Guarded backups, QA records, latest VFX count 3,839; user approved smoother bots | Cloud reopen, long-session/device performance and external networking |

Disk animation registry: run **80176258903717**, swing **89947961010390**, hold
**107904679059844**. Swing/hold use upper-body sampling. Earlier IDs in historical
notes are superseded. The user approved local bot smoothness; the uncontrolled
two-minute nine-bot observation still recorded frame spikes.

The user subsequently resumed one-client testing. The new completed results are
in ONE-CLIENT-RESUME-2026-11-01.md; the earlier interrupted attempt remains uncounted.
Play is left with stationary teammates for the pending manual passing review.
No multiple local clients or
StudioTestService.ExecuteMultiplayerTestAsync. Default two bots; opt-in 5/9-bot
rosters remain incremental. Bots cannot verify real networking.

The user confirmed automatic targeted-pass receiving and clarified that F can
control/dribble, block and steal from opponents or teammates. The original audit
made no gameplay change; the subsequent F-steal pass is recorded separately in
F-CONTROL-AND-STEAL.md. Currency, shops, crates, inventory, persistence and
finished art remain later milestones. No publication is authorized.

The evidence file exports/qa/first-milestone-audit-2026-11-01.json records 27 disk
source hashes and eight existing evidence paths. These are not fresh Studio
equality, compile, runtime or release proof. Earlier compilation/synchronization
results retain their checkpoint scope; concurrent edits require reconciliation.
Headless Rojo/Lune/Selene/StyLua gates have not run in this legacy workflow.

Subsequent authorized phase: the user supplied the remaining backlog and selected
completed-match coins plus a win bonus. PROGRESSION-FOUNDATION.md records the
implemented profile/rewards/starter inventory foundation and outstanding cloud
verification. Shops, crates and the rest of the backlog are not claimed complete.
