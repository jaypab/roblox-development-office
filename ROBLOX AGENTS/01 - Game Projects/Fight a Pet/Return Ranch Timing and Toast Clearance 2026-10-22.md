---
project: Fight a Pet
type: implementation
status: verified-targeted
updated: 2026-10-22
---

# Return Ranch timing and toast clearance

User reported toast overlap on Return to Ranch and requested a1second return channel.

StageConfig.ExtractSeconds changed3to1. DungeonEngine.Extract already uses this shared value for both the replicated ExtractAt deadline and task.delay completion. Client countdown derives from ExtractAt, so gameplay and displayed timing agree. No change to bank/save, death, session or token guards.

ToastNotifications.GetLayout now accepts a blocked rectangle. The actual ReturnToRanch button supplies AbsolutePosition/AbsoluteSize when visible. Toasts that intersect its horizontal span move below it with12px clearance (or above if necessary), including the8px entry-slide allowance. Visibility/size/position observers trigger reflow, so hover/resizing and a button appearing during entry are handled. Shared motion tween cancellation/replacement prevents the original entry animation returning to the overlapping position.

Isolated production DungeonEngine clone with local dependency stubs passed10checks: config1, Extracting state, correct replicated deadline, not finished at.5s, completion1.0094s, stale-session/token/dead-mount cancellation, failed-finish state restoration to Fighting/Cleared. No real player profile, session, inventory or DataStore changed by this test.

Production layout plus live UI reflow test passed10checks across desktop/landscape/portrait measurements. A temporary client-only visible-button pin tested a Return button appearing while a toast entered, then moving downward. Live final gap11px after pixel rounding; original button position/visibility restored and pin disconnected. No Return RPC or gameplay session change submitted by that UI fixture. Evidence: tests/one_second_extract.server.luau, tests/return_toast_clearance.client.luau and tests/return-ranch-toast-results.json. Actual full-player extraction/banking was not re-run by this task.

Updated the legacy runtime acceptance test's early-extraction assertion from1second to.5second to remain valid under the new requirement; broad legacy acceptance suite was not executed.96sources packaged; separate build/fightApet-current.rbxl refreshed (16617instances). Saved565-node HUD template unchanged;22748decoded GUI assertions pass. Two changed runtime sources match the current Play replicas of the saved sources; current config reports1second. No root-place overwrite or publishing; normal passive Play progress occurred during local review. Temporary fixtures ended with Play stop. Studio was subsequently observed in Play and that current session was left running.
