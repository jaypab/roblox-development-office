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

# Blade Strikers Prototype 0.1.5

30 October 2026. Continues the GDD's first playable milestone. One local client
only, with lightweight practice bots; no additional client launches.

## Charge input recovery

Previously, the HUD kept its own held-charge flag after the server's four-second
expiry, and opening the Roblox menu did not explicitly cancel the charge. A small
ChargeInput module now owns local charge intent and meter time. It rejects a begin
during a known server swing cooldown, preserves fast tap releases while waiting for
replication, and clears an acknowledged charge when the server ends it. It also
cancels when input/match eligibility is lost or the local deadline expires.

The existing controller connects cancellation to Roblox MenuOpened, window focus
loss, text-box focus and CharacterRemoving. A cancelled or expired hold cannot send
a strike on its later release. The server still validates every strike; this module
does not grant possession, range, power or eligibility. PC bindings and power curve
are unchanged.

ChargeTimeoutSeconds replaces the previous repeated literal 4. Its default remains
four seconds, the server publishes it with other match settings, and optional
BS_ChargeTimeoutSeconds config values clamp to 3–8 seconds between rounds. No live
dashboard config or experiment was created. A temporary runtime value of eight
seconds used during a menu test was restored to four and its probe Script removed.

## Evidence

- 16 controlled production ChargeInput checks passed: fast taps, cooldown rejection,
  acknowledgement, expiry, eligibility loss, idempotent cancellation/release and
  meter clamping.
- 49 match checks passed, including both voted team sizes, whole-server selection,
  waiting-player eligibility, regulation, goal restart and uncapped golden goal.
- 31 ball checks passed, including server timeout clearing the charge/pose attribute
  and rejecting an expired release.
- All 15 production sources compiled in Edit before Play. The seven changed/new
  sources exactly matched local files in the running server/client copies.
- Source preservation check: 3,839 original VFX descendants and 48 archived swords.

The live input attempt observed a held charge followed by a cleared meter, without
isolating the cancellation cause. Simulated Escape did not open the CoreGui menu.
A release call initially lacked
coordinates; the later explicit release succeeded, while other Studio interaction
changed the bot/style state. A native input attempt then reported user input in the
window. Therefore menu interruption and that release sequence are **not** claimed
as passing end-to-end checks. Automated app input stopped. The corresponding
controlled state checks pass, and the real menu/focus/respawn sequence remains a
manual integration check.

An additional compile attempt in the running server reported loadstring unavailable;
that was a tool-command error, not a production script failure. Source comparison
was repeated without loadstring. Results and limits are in
exports/qa/charge-input-0.1.5.json. The Edit backup is
ServerStorage.BladeStrikersArchive.Prototype014BeforeChargeInput and a local source
backup is retained under exports/qa/backups.

## Performance observation

Before this input change, a three-second one-client practice sample with two bots
captured 175 frames: mean 17.19 ms (about 58 FPS), median 17.21 ms, 95th percentile
19.50 ms. The current-view scene query reported 60,665 triangles and 78 draw calls,
including 47,733 shadow triangles / 61 shadow calls. These are a short local sample
at one player camera, not a minimum-device result or a before/after optimization
claim. The full replicated source VFX library contributes stored emitter instances;
that count is not a count of effects rendering at once. Original sources were kept.

## Current limits and next check

Studio remains in the user's existing single-client Play session. The test-only
probe is absent, timeout is restored to four, and no public release was made.
This pass has not dispatched Save to Roblox while the user is interacting; current
local sources and installed Edit changes are present, but cloud persistence of
0.1.5 remains unverified. The Word GDD remains the initial 0.1 design export.

Next: verify a held charge interrupted by the real Roblox menu, focus loss and
respawn, then assess shot/receive timing in bot practice. Real multi-player transport
and device profiling remain open; shops/crates/persistence stay in the later scope.

Primary API checked 30 October 2026:
[GuiService menu events](https://create.roblox.com/docs/reference/engine/classes/GuiService).

Read AI Instructions, Home, Master Index, recent Development Log, project README/current state, decisions, Gameplay Mechanics, Systems Index, Known Issues and Prototype Implementation; reviewed local GDD and live affected sources. Changed ChargeInput, Controller, BallService, MatchService, PrototypeSettings, Tuning and DesignConstants. No raw source or original asset edits. Local README/prototype/QA and vault navigation updated.
