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

# Permanent animation integration — 31 October 2026

The user supplied run **120898143155843**, swing **99983066858791** and hold
**106147365412395** in this chat. AnimationConfig now uses the permanent run and
swing IDs. All three are recorded in assets/animations/ReferenceSet/animation_ids.json.
The hold retains its verified eight-joint FK sampler in gameplay; its uploaded ID
is registered for export/preview. This preserves the running legs and swing blend.

Only src/Shared/AnimationConfig.luau changed in production. Installation compared
the live source exactly, compiled the replacement and backed up the original to
ServerStorage.BladeStrikersArchive.BeforePublishedAnimationIDs20261031 and
exports/qa/backups/pre-published-animation-config.json. No reauthoring or retuning.

## Verification

All three assets loaded through the production CharacterClips loader on the actual
R15 client. Lengths: run 0.533333 s, swing 0.600000 s, hold 0.800000 s. Ten access
and identity assertions passed with permanent rbxassetid content IDs.

The uploaded run/swing passed 18 playback assertions: loop, priorities, swing over
running, no stacked procedural strike, recovery, grip, actual Contact marker,
control/dash interruption and jump/landing. Sampled run grip error stayed below
0.00000214 studs. Hold passed 22 real charge/cancel/release assertions using the
permanent swing. Seventeen controlled server-contact assertions passed.

A clean no-bot one-client gameplay check passed 20 assertions for possession,
delayed contact, tap/full-power release and directional dash. Observed pass/shot
horizontal speeds: 54.49/124.21 studs/s with ground drag. Actual held time: 1.232 s.

Initial attempts are preserved in the evidence: one gameplay release was rejected
without its reason captured; one playback attempt did not observe running while
bots/restarts were active. A diagnostic gameplay retry and the clean baseline each
passed 20 checks. The fixture now records elapsed hold, rejection reason, phase
changes and real requests; it observed one BeginCharge request in the clean run.
Initial causes remain unconfirmed and are not attributed to a production bug or
to the user. These failures are not counted as successful runs.

After Play, all 20 sources compile, temporary QA fixtures are absent from Edit,
and VFX descendants remain 3,839. The previous integration evidence separately
records 171 controlled and 85 runtime assertions plus actual focus-loss cancellation
in 104 ms. Those older tests were not all rerun in this upload pass.

## Files and limits

Evidence: exports/qa/published-animation-integration-2026-10-31.json. New fixture:
tools/qa/PublishedClipsClient.client.luau. Improved diagnostic fixture:
tools/qa/ReferenceGameplayServer.server.luau. ID records under ReferenceSet and
SwingHold were updated. Production change is the animation registry only.

No native UI action or publish occurred after the earlier physical Escape stop.
Registry changes are installed in Edit and on disk; cloud save/reopen is unverified.
Real 6/10-player transport, late/surplus players, latency fairness, other-client
animation visibility, human arena/effect/game-feel review and device profiling
remain open. Shops/crates/economy remain deferred from this first milestone.

Vault sources read: AI Instructions, Home, Master Index, workflow, Vault Guide,
session template, recent Development Log, project README, CURRENT STATE, decisions,
implementation, systems, issues, backlog and handover. A guarded update records
this pass and the preceding integration checks in the existing project folder.
Actual save/link verification is tracked under
exports/qa/animation-integration-vault-update/verification.json.

Previous same-day verification: 171 controlled assertions, 85 one-client runtime assertions and actual focus-loss cancellation (~104 ms). The rendered HUD showed overtime, zero-time results, fresh four-minute lobby and waiting-player message. See local docs/ANIMATION-INTEGRATION-2026-10-31.md and its JSON evidence.

Related project state: [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]]; [[01 - Game Projects/ANIME SOCCER/PROTOTYPE BACKLOG]]; [[01 - Game Projects/ANIME SOCCER/KNOWN ISSUES]]; [[01 - Game Projects/ANIME SOCCER/VERIFICATION HANDOVER]].
