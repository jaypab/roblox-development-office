---
type: guide
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-31
tags:
  - roblox
  - project/blade-strikers
---

# Blade Strikers — first playable verification handover

Build **0.1.8**, existing place **98732023665160**, 30 October 2026.
**Validation incomplete. This is not a completed-game or release sign-off.**
The GDD's first playable milestone remains the scope. No later economy/content
milestone is silently included or declared complete here.

## Evidence matrix

| Required element | Recorded measurement / scope | Not verified |
| --- | --- | --- |
| Lobby, field, goals and audience | Installed 300 × 176 stud pitch, four covered stands, separate lobby; runtime captures in prototype notes | UNTESTED: final arena/game-feel review and lower-end devices |
| 3v3 vote, random whole-server selection, equal teams, waiting surplus | 59 copied-source match checks on 0.1.8 include 3v3, unique identities and waiting eligibility | UNTESTED: six real playing clients plus waiting/late clients |
| 5v5 equivalent | Same recorded suite explicitly exercises 5v5 with its own ten-player fixture | UNTESTED: ten real playing clients plus waiting/late clients |
| Four-minute regulation, goal reset and winner | 59 checks include 240-second setting, paused/resumed clock, leader result, zero at expiry and fresh next vote; 32 ball checks recorded on 0.1.7 | UNTESTED: 0.1.8 rendered HUD result/lobby/vote sequence and real-team round |
| Uncapped first-goal overtime | Current suite covers tied expiry, centre restart and immediate golden-goal result | UNTESTED: real teams through overtime |
| Two complete consecutive rounds | Controlled suite covers return to Waiting/next vote for both modes | UNTESTED: two full player-driven rounds in the assembled game |
| Sword tap pass / held shot | Earlier one-client play recorded launches near 55 / 125 studs per second; current-source ball regressions in 0.1.7 | UNTESTED: competitive input/latency fairness and final timing |
| F control / automatic dribble / sword challenge | 32 ball checks include press-once claim, repeat F, teammate handling, knock-loose, wall checks and escapes | UNTESTED: simultaneous real-client possession contests and fast incoming-shot feel |
| Directional dash and cooldown | 22 actor checks from 0.1.7 include input direction, cooldown, freeze and recovery; earlier one-client Q evidence | UNTESTED: human review of all movement directions under latency |
| Shift Lock | Earlier live one-client toggle and character-facing checks recorded | UNTESTED: complete focus/menu interaction on current build |
| Menu and focus charge interruption | 0.1.6 native menu opened with active charge; cleared about 46 ms later, no later strike/cooldown change | UNTESTED: actual focus-loss cancellation; attempted switch expired first |
| Character removal / respawn | 22 controlled actor checks; 12 actual single-client respawn checks on 0.1.6 | UNTESTED: concurrent real-client respawns/replication |
| Starter Fire selection and actions | 0.1.1 real selection/action evidence; 41 client FX checks and 21 server style-route checks recorded on 0.1.6 | UNTESTED: full current-build visual/timing review of strike, control, dash and aura through player inputs |
| Starter Water selection and actions | Same suites contain explicit Water cases and nine action events were received by one client across all three styles; Water strike capture inspected | UNTESTED: full current-build player-input visual review |
| Starter Beast selection and actions | Same suites contain explicit Beast cases; Beast dash render inspected | UNTESTED: full current-build player-input visual review |
| Starter sword held geometry | One source cosmetic sword equips; idempotent equip/respawn checks pass; sword bind unchanged in animation checks | UNTESTED: measured handle-to-hand/floor clearances and close mid-swing grip review |
| Body action presentation | 13 live checks on 0.1.4 observed R15 and R6 offsets/recovery for strike/control/dash/charge | UNTESTED: final choreography, actual multi-client animation and current sword/pose quality |
| Locomotion | 0.1.1 measured running at 32 studs/s; clip 913376220 length .625 s, playback about 1.333×; bot joint motion observed | UNTESTED: full stand/walk/run/jump/land review on each supported avatar rig |
| Match HUD screens and dynamic values | Earlier runtime captures show lobby/practice, scores, style, possession and charge; clock source bug fixed in 0.1.8 | UNTESTED: every phase on real playing/waiting clients and new clock rendering |
| Invalid motion and action validation | 25 isolated spatial checks; original NaN-acceptance reproduction fails after fix; 80 finite normal-practice samples with two bots | UNTESTED: exhaustive exploit/security or long-session testing |
| Source/asset preservation | 16 current sources compiled/matched; current inspection retains 3,839 VFX descendants, 48 swords and BSSwingPreviewRig | UNTESTED: full byte-level original-asset re-audit beyond recorded intake/backups |
| Save / publishing | Save shortcut dispatched on this pass; Studio tab returned to plain Blade Strikers; no Publish or Play/Stop action | UNTESTED: independent cloud reopen/persistence; no public release authorized |

Evidence files are listed in docs/PROTOTYPE-READINESS.md. Each result retains its
original build and test scope; older runtime observations are not new tests of
0.1.8. The current 59 checks use fake pools/clocks, not real connected teams.

## Scope excluded by the agreed milestone

Style shops, sword crate odds/rarity/inventory, currency, persistence, monetization,
finished environment art and finalized mobile/gamepad mappings remain deferred.
The archived 48-sword library is not an equipped playable inventory. The first
milestone did not define a sound-role bank; no audio pass or unheard sound is
claimed complete. No custom humanoid damage/elimination system is approved.

## Conditions needed for the remaining checks

The no-multi-client rule on this PC is explicit user direction after severe lag.
Bots remain practice-only and cannot verify real player transport, selection or
latency fairness. Six-/ten-player tests need suitable external hardware or separate
human clients. Publishing or inviting others is not authorized by this handover.

The user also asked to keep their Play session running while working separately.
No Play/Stop action has been issued since that request. The local UI/input checks
need a test window that can be used without interrupting that work. Source changes
alone cannot prove those runtime requirements. Starting later milestone features
would not close these first-milestone verification gaps.

The external real-client limitation has persisted across the recorded 0.1.7
handoff, 0.1.8 clock pass and this audit. The next goal step requires test access or
an external test arrangement; do not repeatedly add unrelated code to avoid it.


## [2026-10-31] session | Uploaded animations and core-loop verification
Permanent run **120898143155843** and swing **99983066858791** installed; hold **106147365412395** recorded while the verified gameplay FK sampler is retained. **70 one-client assertions + 17 controlled timing assertions passed** with the uploaded IDs; 20 sources compile/match after normalizing only line endings/trailing whitespace. The preceding same-day pass closed actual focus-loss cancellation and rendered clock/HUD gaps (171 controlled + 85 runtime assertions). Initial failed/inconclusive attempts remain in evidence. Studio Edit, no fixtures, no multi-client test or native UI action in the upload pass. **Cloud save/reopen, real-player transport, human feel/effect review and profiling remain open.** This supersedes earlier pending-ID/focus/clock-render claims at this stated single-client scope. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-31 - Uploaded animations and core loop verification]].


## [2026-10-31] session | Visible starter effects and save follow-up
Ctrl+S dispatched successfully; Studio tab returned to plain Blade Strikers. Independent cloud reopen remains unverified. **Nine staged early/mid/late captures reviewed**, showing all nine starter style/action combinations on light/dark surfaces: visible bursts and fading tails, no persistent late particle cloud. This closes the blank-capture limitation at staged-template scope; moving/crowded gameplay review remains open. All 20 sources compile and exactly match the slash checkpoint; preview fixtures removed, Edit retained, no extra clients or publish. User cannot arrange real-client testers yet and requests continued local checks. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-31 - Visible starter effects and save follow-up]].
