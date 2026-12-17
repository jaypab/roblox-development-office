---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-31
updated: 2026-10-31
tags:
  - roblox
  - project/blade-strikers
---

# Slash facing and bounded practice sample — 31 October 2026

The user reported backward slash VFX, initially identified all three starter
styles, and explicitly asked that future styles/breathings receive the same check.
The first correction rotated all slash carriers 180 degrees. The user then reported
that Beast still looked backward. The implementation now has per-style yaw:
Fire/Water 180 degrees, Beast zero. The user confirmed: "Yes, Beast looks correct."
Do not claim that mathematical transform checks approve the visible particle arc.

## Implementation and preservation

src/Client/Effects.luau routes carrier placement through
Effects.Placement(action, frame, style). The frame first offsets the carrier one
stud down and two studs forward, then applies that style's local Y rotation for
Strike only. The event frame, accent arc, control and dash keep their original
orientation. No shot physics, aim, cooldown or animation source was changed.

Original effects were inspected and exactly guarded before installation. Studio
backups: ServerStorage.BladeStrikersArchive.BeforeSlashFacing20261031 and
BeforeBeastFacingCorrection20261031. Disk backups are under exports/qa/backups.
The imported VFX pack remains intact. AGENTS.md and the GDD now require a separate
visual facing check for every newly introduced style; no universal template axis
is assumed.

The initial shared-yaw fixture passed 78 geometric/clone/cleanup assertions, but
that did not establish visual correctness: user feedback required a Beast-specific
setting. An earlier fixture run selected the last same-name clone during concurrent
effects and failed at Water yaw 180. The retry records every candidate and searches
for the requested pose; its pass and the initial failure are both retained. The
first attempted client compile check also encountered unavailable client loadstring;
it made no production change. All 20 actual sources later compiled in Edit.

Prior review attempts are in exports/qa/vfx-visual-attempt-2026-10-31.json. The
official screenshot tool returned a blank viewport twice, so no effect was marked
visually approved. The first preview was distance-culled; the closer simultaneous
sheet also shared the production root cap. That preview stage/adapter and its
incomplete local builder were removed; only the actual game effects remain.

## Bounded practice sample

exports/qa/practice-profile-2026-10-31.json preserves the completed 180-second
one-client sample: 15 seconds baseline, 90 practice, 45 effect pressure and 30
recovery. Pressure requested each of the nine style/action combinations 42 times.
All nine created clones; all transient roots/descendants returned to zero after
recovery. Server observations recorded 866 finite-motion samples, five goals and
bot control, charge and strike activity.

Interpretation is deliberately limited: actual peak bot count was five despite
requested two-bot phases, focus changed, and live gameplay effects occurred during
baseline/recovery. Those phases were not quiet controlled baselines. Two-bot-labeled
practice client median/p95 frame times were 19.66/35.34 ms; pressure was 21.54/36.03
ms, with a 939 ms maximum stall. Recovery median was 63.07 ms after a focus change.
Total observed memory moved from 283.75 MB initially to 242.62 MB after recovery;
this is not proof of a leak-free game or a causal effect-cost comparison. The
sample does not certify lower-end devices, long sessions or real networking.

Completed profile observers disconnected themselves. Their runtime scripts/remote
were removed on resume once approval review was available. Usage-limit review
failures had prevented the first attempted cleanup and slash installation; no
alternative route bypassed that review. Native UI control and cloud save were not
retried. No publish action occurred.

## Final scoped verification

The per-style live fixture was interrupted when Play ended; no final result was
available, so it is not counted as passed. The installed production source then
passed 76 isolated Edit assertions covering eight actor headings, all three style
yaw settings, unchanged control/dash orientation and 18 actual template clones.
The QA adapter changed only the output folder name. Fixtures were explicitly
removed between cases; these checks do not claim normal-lifetime verification.
Earlier shared-yaw tests and the bounded sample retain their separate scopes.

The user's visual confirmation establishes Beast's facing in the observed Play
session. It does not sign off every effect phase, style readability, gameplay or
multiplayer replication. Normal play ended and Edit is preserved for their work.

## Next validation

Keep future
style template axes explicit. Human game feel, real 3v3/5v5 with separate clients,
other-client animation visibility, latency fairness, long-session/device profiling
and cloud persistence remain open. Shops/crates/economy remain deferred.

Vault sources read: AI Instructions, Home, Master Index, recent Development Log, maintenance workflow, session and decision templates, project README/CURRENT STATE, gameplay, VFX catalog, systems, implementation, issues, backlog, decisions, plus Decision Log. Source provenance: user reports and feedback in this chat; inspected local/Studio sources and recorded QA.

Related: [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]]; [[01 - Game Projects/ANIME SOCCER/KNOWN ISSUES]]; [[01 - Game Projects/ANIME SOCCER/PROTOTYPE BACKLOG]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-31 - Verify slash facing separately for every style]].
