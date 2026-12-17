# Movement and GDD follow-up — 1 November 2026

Resumed the user's bot-movement request and GDD maintenance. The existing physical
turning, continuous steering, eased arrival and smoothed locomotion implementation
is retained. The user previously confirmed "Movement looks smoother."

## Completed natural-practice observation

The observers completed before the pause; this resume uses the saved results in
exports/qa/natural-practice-soak-2026-10-31.json rather than claiming a fresh run.
Both observers were removed at the pause.

- Client: 120.04 seconds, 3,273 frames, median 28.80 ms, p95 68.52 ms,
  p99 82.57 ms, maximum 457.84 ms; six focus changes.
- Nine bots appeared in every client roster snapshot. Peak transient effect
  roots: 29; oldest observed root: 1.10 seconds. Snapshot memory decreased from
  512.89 to 413.61 MB; this does not prove absence of a leak.
- Server: 120.01 seconds, 452 snapshots, zero invalid samples and zero steps
  flagged by that observer's elapsed-time threshold; largest sampled step 18.68
  studs. Phase-placement exclusions were applied by the observer.

This was natural practice, with uncontrolled inputs/camera/focus and no artificial
effect pressure. Frame spikes remain visible in the record. No sustained-FPS,
all-device, long-session, networking or leak-free claim is made.

## Resume reconciliation

Discovered the connected Blade Strikers place 98732023665160 afresh. Studio is
in Play; the client state reports Waiting, Practice=false, one connected player,
and no practice bot container was observed. Preserve that current session rather
than restoring an older nine-bot selection.

Scoped Server inspection found PracticeBots and PrototypeSettings matching their
local files after line-ending normalization and outer-whitespace trimming.
Evidence: exports/qa/movement-resume-live-2026-11-01.json. Newer targeted-pass
settings/backups were observed and preserved. The client PlayerScripts probe
found no RunAnimation source under that name, so no fresh client-source match
or playback claim is made. The earlier 19+56 checks retain their dated scope;
they were not rerun on this resume. No production source was changed.

GDD now records movement acceptance, user approval, the completed observation and
remaining remote-player/device/performance gates. No Play restart, additional
clients, cloud-save or publish action was taken. Next performance work should
reproduce a remaining symptom with comparable focused samples before retuning.
