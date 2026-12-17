# Persistent Studio cloud profiles — 3 November 2026

User explicitly requested that Studio connect to cloud storage rather than reset
memory-only progress, with visibility into what cloud saving is doing. Supersedes
the default-memory instructions in earlier progression and QA notes.

## Current configuration

- StudioQAStoreName: **BladeStrikersQA_StudioDevelopment_v1** — stable cloud test
  profiles across normal Studio Play/Stop and fresh one-client sessions.
- Published servers continue using **BladeStrikersProfiles_v1**. Test progress is
  separate from live-player progress; old memory-only balances are not migrated.
- Automatic 50,000 memory-test coins/all-sword grants do not run in cloud mode.
  New cloud test profiles start with ordinary progression defaults.
- Existing autosave interval is 60 seconds, plus existing transaction and shutdown
  saves. Existing session locks/retries remain. Failed cloud loading does not
  silently fall back to disposable memory storage.
- Existing Backpack/menu footer shows STUDIO CLOUD, profile state and the last
  successful save time. Saving, Ready, retry and SessionLost states come from the
  server. The timestamp advances only after a successful store update. Output
  logs the selected Studio cloud store when the service starts.
- Setting StudioQAStoreName empty explicitly opts back into memory-only testing.
  The production store name is rejected as a Studio QA namespace.

## Actual validation

Twelve isolated routing checks passed: cloud uses only the chosen test namespace,
published routing stays production, no cloud test grants, malformed names fail,
private injected tests make no cloud calls and empty-name memory opt-out remains.
Four profile session/rejoin race regressions passed with fake stores. These private
tests are not cloud evidence.

Real one-client session A loaded the new Studio cloud store, with zero coins and
no test grant. Normal Style/Water action equipped the owned free Water style.
Natural autosave produced a successful server timestamp. The running Backpack
footer was visually reviewed showing STUDIO CLOUD • Ready • Saved 22:59:53.
Initial scripted UI reads addressed a disabled template GUI, so those reads were
not treated as runtime footer verification; the native screenshot is evidence.

After Stop, an uncached real DataStore read confirmed equipped Water, zero coins,
118 seconds of playtime and no remaining session lock. A fresh session B loaded
Water, the same coin balance and at least that saved playtime without any seed or
local restoration. The configured Studio cloud mode remains enabled for the user.

Backups: ServerStorage.BladeStrikersArchive.BeforeStudioCloudDefault20261103.
Four disk/live sources are guarded: ProgressionConfig, ProgressionService,
ProfileService and BladeStrikersMenuController. Evidence is recorded under
exports/qa/studio-cloud-development. No production-profile reads/writes, API setting
changes, publication, multiple local clients or network concurrency claims.

The earlier isolated 28-field QA result remains valid for its original namespace;
this follow-up verifies the persistent development namespace and visible status.
