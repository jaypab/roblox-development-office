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

# Blade Strikers Prototype 0.1.8

30 October 2026. Match-clock transition fix within the first playable milestone.

## Correct clock across round transitions

The old match controller kept the last paused Remaining value when regulation
expired. An isolated reproduction entered Results and then Waiting with 173 seconds
still published. The HUD reads Remaining outside Playing, so it could show an old
nonzero time after the match ended and during the next vote.

Regulation expiry now publishes Remaining = 0, including entry into golden-goal
overtime. An early cancellation during Playing freezes the actual remaining time.
Returning to Waiting restores the agreed four-minute regulation duration for the
next vote. Goal-reset pauses and the uncapped first-goal overtime rule are unchanged.
No new practice mode or gameplay tuning was added; existing bot practice is still
untimed and cannot prove a complete timed match with real teams.

## Verification and installation scope

The expanded controlled suite fails on the old copied MatchService at the new
results-clock assertion. The patched copy passes **59** match checks, covering both
team sizes, goal pauses/resumption, zero clock at results/overtime, four-minute next
vote, early cancellation, waiting eligibility and existing practice rules. These
checks use a fake player provider and clock, not connected multiplayer clients.

The user asked to keep the current Play session running while working separately.
No Play/Stop or native input was issued. Studio subsequently reported Edit mode.
Only then was the verified patch installed, guarded by an Edit-only assertion and
exact comparisons against the previously read MatchService and DesignConstants.
The existing BSSwingPreviewRig was preserved. Both old modules were backed up under
ServerStorage.BladeStrikersArchive.Prototype017BeforeClockFix and the local source
backup is exports/qa/backups/pre-clock-fix-match-source.json.

All 16 installed production sources then compiled and matched local files in Edit.
Only MatchService and the build stamp changed. The temporary copy/fixture folder
was removed. This is logic and source verification; the actual HUD transition in a
new Play session remains **UNTESTED** for this patch. No public release or cloud-save
command was dispatched, so saving the current place remains pending.

Evidence: exports/qa/match-clock-0.1.8.json and source-manifest-0.1.8.json.
Source: src/Server/MatchService.luau, src/Shared/DesignConstants.luau;
regression cases: tools/verify_match_fixtures.luau.

## Next validation

During the next available one-client session, inspect the real HUD across results,
lobby and next vote; retain the four-minute production default. Continue focus-loss
input and human action/game-feel checks. Real separate-client 3v3/5v5 transport remains
unverified and must not be tested by launching more clients on this PC. Shops,
crates, currency, inventory and persistence remain deferred.

Read AI Instructions, Home, Master Index, recent Development Log, project README, CURRENT STATE, PROTOTYPE IMPLEMENTATION and KNOWN ISSUES. Reviewed local AGENTS/HANDOFF/GDD readiness and affected MatchService/Game/controller/bot sources. Current MatchService and DesignConstants plus match fixture changed; docs, README, handoff, readiness and evidence updated. Source backup and concurrent-source guards preserved existing work, including BSSwingPreviewRig. Original assets and Raw Sources were not modified. Newly available roblox-code guidance was read; the missing optional headless toolchain was not installed and no headless gate pass is claimed.
