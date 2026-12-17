# One-client verification resumed — 1 November 2026

The user explicitly resumed one-client testing, superseding the earlier keep-Edit
restriction for this test pass. No extra clients were launched. Five affected
production sources compiled and matched disk before Play. No production source
was edited during these tests.

## Completed evidence

- 37 live timed-practice integration checks passed across 3v3 and 5v5 with five/
  nine incrementally spawned avatars: real kickoff, active actors, official player
  count still one, roster/arena locks, goal/reset, overtime, results and free-play
  return. Regulation and result deadlines were shortened for transition checks;
  this is not a natural four-minute match. Goals used the production Goal method.
- The first HUD observer missed instantaneous overtime/results transitions. A
  rerun held both states for one second. Ten settled client HUD checks passed:
  kickoff 04:00, live regulation, paused goal-reset time, OT and results 00:00 in
  each format. Both setup buttons exist. This checks rendered GUI text properties,
  not a screenshot or a mouse click on the setup controls.
- 15 live control/receiving checks passed using the actual client action remote:
  human F steals from an opponent and teammate, owner attributes/dribble weld
  transfer, targeted-pass launch remains loose before arrival, physical arrival
  automatically receives on the selected avatar, and receiving intent is consumed.
- A separate Studio keyboard-input run successfully exercised the Controller's F
  input for both team types, with the real dribble joint attached to the human.
  Its later mouse-pass portion did not complete; the overall run is not a pass.

## Retained failures and limits

The initial control fixture failed at opponent stealing. The retry explicitly set
the bot's physical turn target after controlled placement and passed. This does
not establish a gameplay defect from the initial failure.

Right-mouse selection was not confirmed by automation in this run. A mouse probe observed an
unprocessed right-button event with human possession, but no pass followed; the
camera was Custom afterward despite a preceding Scriptable setup. This is an
unresolved input/camera/focus observation, not proof of its cause. The separately
tested remote and receiving paths passed. Human confirmation was requested in the
running practice session. The subsequent human confirmation below closes the local
usability gate; it does not turn the unsuccessful automated attempt into a pass.

Raw results, attempts and samples: exports/qa/one-client-resume-2026-11-01.json.
Real 6/10-player concurrency, latency races, natural-duration rounds, lower-end/
long-session performance and cloud save/reopen remain unverified. No publishing.

Completed server runners/results and client observer folders were removed after
collection. The mouse event connection had finished before cleanup. One-client
Play remains in Spawn only free practice with two stationary teammates and human
possession for the requested manual review. This is deliberately not an AI match.
Cleanup state: exports/qa/one-client-cleanup-2026-11-01.json.

## Human confirmation

On 1 November 2026 the user answered **"Yes, it works"** to the complete sequence:
holding right-click over a teammate highlights them, releasing passes the ball,
and the teammate automatically starts dribbling when it arrives. This confirms
the local manual selection/pass/receive flow in the reviewed practice session.
No further gameplay change or Play action was needed. Remote-player networking,
latency, broader device performance and natural-duration rounds remain open.
