# F control, block and steal — 1 November 2026

The user explicitly confirmed automatic targeted-pass receiving, then clarified:
"F is dribble also to block or steal to the enemy or teammate."

F now directly claims an eligible opponent-held or teammate-held ball, applying
the existing control range, facing, obstruction, position validation and cooldown.
It starts the normal front dribble and clears prior targeted receiving intent.
Pressing F while already owning the ball does not release it. Loose/incoming ball
control remains; sword challenges still knock loose without automatically claiming.
Targeted passes automatically receive only on reaching the selected teammate.

BallService removes the blanket owned-ball rejection; no team filter is added.
The HUD hints now mention stealing. No damage/stun, movement advantage or separate
tackle key was introduced. Existing tuning remains prototype data.

## Checks

- 39 production ball fixtures pass, including direct opponent/teammate steals,
  cooldown, range, facing, wall and non-live rejection, prior pass-intent cleanup,
  dribbling, sword challenges, power, escape/reset and charge expiry.
- 45 targeted automatic-receive fixtures pass with fresh settings source.
  The first regression dispatch used a stale required settings module and failed
  with a missing receive duration; that attempt is retained and not counted.
- 10 real Match/Ball cleanup fixtures pass: every lifecycle phase, timed free-play
  return, exit and golden goal clear the prior receiving intent.
- Both affected scripts compile and match disk after line-ending normalization;
  VFX count remains 3,839 and isolated fixture folders were removed.

Evidence: exports/qa/f-control-steal-2026-11-01.json. Backups:
exports/qa/backups/pre-f-control-steal.json and archive scripts
BeforeFDirectSteal20261101 / BeforeFStealHints20261101. Concurrent auto-receive and
SpawnOnly changes were preserved. These are Edit-only checks: live stealing feel,
HUD rendering and real-network races/latency remain unverified. No Play start,
cloud-save completion or publish is claimed. Studio stays Edit per user direction.
