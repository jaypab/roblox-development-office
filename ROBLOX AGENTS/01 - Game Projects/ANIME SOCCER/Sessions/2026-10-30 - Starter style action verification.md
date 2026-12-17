---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# Starter style verification — build 0.1.6

30 October 2026. Validation pass on the installed build; no production source edit
and no new build number. Only one Studio client was launched.

## Results

41 client presentation checks passed. All nine source mappings resolve to BaseParts,
create the expected action clone with matching colored accents, and remove the
clone after playback. Cloned carriers are anchored and have collision/touch/query
disabled; emitters are disabled at zero continuous rate with short burst lifetimes.
Fire, Water and Beast each replace the ball's dribble aura with one matching emitter
and highlight; releasing possession removes that aura. Sequential isolated checks
leave zero transient effect roots. The check temporarily disabled bots to isolate
cleanup from their independent actions.

21 server routing checks passed using isolated real parts with the production
PlayerService and BallService. Each starter style controls and dribbles with the
correct OwnerStyle, starts a charge, strikes and dashes. All nine actual Effect
RemoteEvents were received by the single client with the expected action/style.
Equal-charge shot speeds were identical at 85.68949 studs/second for all three
styles. An official selected participant cannot change style mid-match, and an
unknown style is rejected. The fake actor never entered the real official roster.

These tests establish production-module routing and one-client event receipt. They
do not prove end-to-end physical mouse/keyboard actions or multi-client transport.
The presentation checks call Effects.Play directly; the server checks call production
actions on an isolated adapter. Body animation on the actual player/bot has separate
0.1.4 evidence.

## Render inspection and limits

Inspected captures showed Fire's orange strike arc and control flame/ring motifs,
Water's blue/white strike wave, and Beast's pale dash wind ring. Some Water geometry
was covered by the HUD at the captured angle. Studio's execute_luau tooling reset
the preview's Scriptable camera to Custom, so this was not a fixed-camera comparison.
Visual quality, timing and field readability still need player feedback; there is
no claim that all nine effects received a complete visual-quality pass.

The verifier initially rejected a 1.2-second particle lifetime because the engine
stored a slightly larger float. Its tolerance was corrected to 1.201 and the
runtime-only probe recreated before the successful run. This was a verifier issue,
not a production lifetime change. Some attempted early captures overlapped successive
previews and were not used as evidence of a distinct Beast strike.

## Cleanup and preservation

The camera returned to Custom, starter selection was restored to Fire, and two bots
were requested before ending Play. The local probe, event listener, aura fixture and
server fixture were removed. Studio is now Edit. Final checks show the Effects and
DesignConstants sources unchanged; the VFX library still has 3,839 descendants and
the archive still has 48 swords. No public release or new cloud save was requested
because this pass changed only local QA and documentation.

Files: tools/qa/StyleEffectsClient.client.luau, tools/verify_style_routes.luau and
exports/qa/starter-style-verification-0.1.6.json. These QA drivers are not installed
in Edit or the runtime game.

See [prototype readiness](PROTOTYPE-READINESS.md) for the remaining milestone gates.


# First playable milestone — current verification

30 October 2026, build 0.1.6. The agreed first playable milestone is implemented,
but validation is incomplete. This is not a release-readiness or full multiplayer
completion claim. GDD 0.1 remains the design authority, with shops, crates, economy,
inventory, persistence, finished art and mobile/gamepad controls deferred.

| GDD requirement | Current evidence | Still needed |
| --- | --- | --- |
| Lobby, field, goals and audience arena | Installed 300 × 176 stud pitch, four covered stands, independent lobby; runtime captures in 0.1.1 and subsequent play | Human assessment of arena scale and movement feel; finished environment art is later |
| Vote 3v3/5v5, whole-server random equal teams, unselected players wait | Current 49 production-module match checks cover both modes, unique whole-pool selection and surplus waiting; 22 actor checks cover lobby isolation | Real separate clients at 6/10 players plus surplus and late joiners |
| Four-minute regulation, goals/reset, golden-goal overtime, next-round cycle | 49 match checks and 31 ball checks cover both timers, resets, score bounds, leader result, uncapped tie and first goal | End-to-end round play with real teams and variable latency |
| Server-validated passes/shots, F control/dribble, possession challenges | 31 ball checks cover tap/full power, eligibility, wall occlusion, challenge release, expired charge, swept goals and escapes | Human input timing, contests and latency fairness |
| Directional dash, Shift Lock, faster animated running, PC bindings | Prior one-client input/run checks; current 22 actor checks cover directional dash, cooldown/freeze and movement recovery | Full real menu/focus interruption sequence and human aiming/dash feedback |
| Starter styles and compatible action effects | 41 current client FX checks, 21 style-route checks, nine real event receipts, selected render inspection; initial HUD/run/action evidence in 0.1.1/0.1.4 | Visual timing/readability review of all nine actions during actual play |
| Functional match HUD | Runtime displays vote/waiting, scores, timer, overtime, style, charge and action readiness; earlier scoped captures/checks | All phase transitions and input focus tested with real playing/waiting clients |
| Safe lifecycle and source preservation | 22 actor and 12 actual one-client respawn checks; 15 sources compile/match; VFX/sword archive counts preserved | Independently verify cloud persistence by reopening at a suitable time; long-session/device profiling |

Evidence files under exports/qa: actor-lifecycle-0.1.6.json (current 49 match / 31 ball
regressions and real respawn), starter-style-verification-0.1.6.json,
charge-input-0.1.5.json, action-animation-0.1.4.json and practice-bots-0.1.3.json.
Earlier checks are identified by their original build; they are not silently claimed
as fresh end-to-end verification of unchanged behavior. The Word GDD is still the
initial 0.1 design export.

Do not run multiple local clients on this PC: the user reported severe lag and
explicitly chose bots instead. Practice bots exercise mechanics in one client and
never count toward official voting population or selection. Real-network gates
require an appropriate machine or separate human clients; current bot results do not
satisfy them. No test has been marked passed solely because its source compiles.

The next in-scope checks are real menu/focus charge interruption and full action/HUD
feedback during bot practice. Resolve defects those checks reveal before expanding
into the deferred economy milestone.


Vault read set: AI Instructions, Home, Master Index, recent Development Log, project README, CURRENT STATE, DECISIONS AND CHANGELOG, VFX AND ASSET CATALOG, PROTOTYPE IMPLEMENTATION and KNOWN ISSUES. Local GDD, affected Effects/controller sources and live source mappings were reviewed. New local QA drivers and scoped evidence, style verification/readiness notes, README and the linked vault navigation were updated. Raw Sources and original assets were retained.
