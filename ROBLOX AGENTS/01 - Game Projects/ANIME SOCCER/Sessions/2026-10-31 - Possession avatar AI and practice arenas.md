---
type: session
project: Blade Strikers
created: 2026-10-31
updated: 2026-10-31
---

# Possession, avatar AI and practice arenas — 31 October 2026

The user reported center-ball control sticking, inaccurate following during dash
and jump, and requested their avatar as smarter team-colored AI. They then asked
for explicit bot spawning for 3v3/5v5 practice and arena selection.

## Implemented behavior

CenterEmblem, CenterKickMarker and all twelve TurfStripe decorations become
non-colliding/non-querying at ball initialization. They remain visible. The prior
solid center marker and stripes could obstruct possession sweeps. Imported archive
and VFX originals are preserved.

F retains press-once possession. A controlled ball is non-colliding, massless and
joined at a fixed front/foot offset to the actor root. It follows the same physical
assembly through running, turning, directional dash and jump. It does not anchor
the character or teleport that assembly every Heartbeat. Human assembly ownership
remains automatic; NPC assemblies remain server-owned. Loose-ball physics return
when releasing, challenging, resetting or losing eligibility. Existing range,
facing, cooldown, position, goal and server contact checks remain. Obstruction
sweeps exclude supporting turf/grass and every participant rig, while retaining
walls/posts/barriers. Landing compression can briefly put the non-colliding ball
slightly into the surface; it no longer counts as losing control.

Practice bots clone a cached appearance of the connected user avatar
**11762459807 / jayycreation**, preserving head/body/accessories and pants, with
plain red/blue torso and sleeve colors. Shirt/jacket layers that hide those colors
are removed from the copies only. Original player appearance is unchanged. Bots
use the existing R15 run, sword layers, directional dash and jump presentation.
The source avatar must be connected and appearance-loaded for this local practice
setup; no avatar web lookup or uploaded clothing asset is introduced.

AI now predicts loose-ball/carrier interception, assigns the nearest teammate to
press, covers space toward its own goal, supports a friendly carrier, checks pass
lanes, chooses forward/open passes under pressure, charges shots, holds its aim
through contact, dashes on clear closing/escape paths and jumps for elevated balls
or pressure. These are prototype rule-based opponents, not a claim of human skill
or completed competitive balance. Decisions run every 0.15 seconds.

Click **AI / ARENA SETUP** in Studio practice. Choose AI off, 2 bots,
**Spawn 3v3** or **Spawn 5v5**. With one human those formats create five or nine
bots and equal teams of three or five. Avatars spawn at most one per Heartbeat.
The default remains two bots; the larger rosters are opt-in. Humans joining a
practice roster cause bot capacity to be recomputed. Bots never count as connected
players, official eligible voters or official random-selection candidates.

The same panel selects Stadium, Glacier, Shrine or Caldera. These currently apply
lighting/material/scenery themes to the shared arena geometry; they are not four
new pitch layouts. Practice selection applies immediately. Official arena voting
still happens during the real-player voting phase; the winning connected-player
vote applies at kickoff. Invalid/disconnected/bot requests are rejected. Existing
random tie selection remains prototype behavior. Bot formats remain free practice,
not a simulated official timed match or evidence of real 3v3/5v5 networking.

## Verification

- All **26** project sources compiled in Edit. All **seven** changed/new sources
  exactly matched disk in the final running Server observation.
- Final production-module regressions passed **157** assertions: ball 32, match
  59, spatial 25, contact timing 17, charge intent 16 and moving challenges 8.
- Final fresh-boot practice integration passed **56** checks: four center-facing
  claims, real R15 avatar/uniforms, running/dash/jump following, released shot
  physics, 3v3/5v5 team counts, arena routes and AI pass/dash/jump decisions.
  Measured relative-follow error was zero during those samples; jump rose about
  10.13 studs without losing possession. This is a scoped sample, not all-device
  accuracy or latency certification.
- Actual human-client Control/Dash remote requests plus a Humanoid jump retained
  possession: zero measured follow error, about 7.23 studs observed jump rise,
  YOUR POSSESSION HUD, automatic ownership and network owner 11762459807. The
  player's prior pose/camera and two-bot setup were restored. No physical keyboard
  automation is claimed.
- Real client requests spawned 5/9 bots and switched to Frost with the connected
  population still one. Twelve controlled official arena-vote checks passed;
  those use actor adapters and do not establish network concurrency.
- The generated practice menu passed layout checks with zero failures/warnings
  and the dynamic-label binding check. Its PNG was inspected and actual client
  buttons/bound roster text were observed. Full mobile gameplay remains deferred.

The first landing attempts failed and are retained. Instrumentation identified
TurfStripe as the remaining collision. A temporary floor-height-adjusted weld
also introduced a one-frame offset, so the final implementation retains a fixed
front offset and ignores supporting pitch surfaces during its obstruction sweeps.
An initial Caldera check used exact ClockTime equality; Roblox stored 18.2 as
18.200000762939454. The corrected property check uses 0.001 tolerance; gameplay
was not changed for that fixture precision issue. Optional missing BS_ ConfigService
values produced warnings during fixtures; defaults still apply.

Evidence: exports/qa/possession-avatar-practice-2026-10-31.json and retained
diagnostic attempts. Backup: exports/qa/backups/pre-possession-bots-2026-10-31.json
and ServerStorage.BladeStrikersArchive.BeforePossessionBots20261031_1793439928,
with later landing variants also preserved. Temporary QA scripts/results were
removed. Original VFX count remains 3,839. Cleanup restored two bots and Stadium;
a later observation found 5v5 selected with nine bots while practice remained
active. That current selection was preserved. No publication or cloud save/reopen claim.

## Remaining gates

Human review of dribble feel, AI difficulty and menu appearance; performance on
this PC with opt-in nine bots; real-client latency and other-viewer animation
tests; independent save/reopen. Shops, crates, progression and persistence remain
later milestones. The Word GDD was not regenerated.
