# Blade Strikers — profile session races

## Profile session-race fix prepared, not installed — 1 November 2026

While HUD/menu refinement continues, a backend-only review reproduced three failures in the prior ProfileService: failed leave-during-load cleanup discarded its record; a same-account actor could reuse a still-closing actor’s service-wide lock token; and stale cleanup after lease expiry could overwrite/unlock a newer actor’s saved profile. The proposed on-disk fix assigns record-specific tokens, retains the same token across uncertain-load retries for one actor, and routes closing-load cleanup through Close so failures remain retryable. The saved envelope/data schema and economy values are unchanged.

Exact old source: three failing race cases and one pass. Exact proposed source: all four pass. All 599 existing checks also pass against the proposal (55 foundation, 127 spare sales, 307 crates, 95 styles, 15 match rewards). Private Luau execution used only fake stores/actors and, for match rewards, a fake Players/state facade. No Source property, world, live player attributes/profiles, real DataStore or Studio API-access setting changed. No Studio restart. Native UI files remain untouched. These checks do not prove real cloud saves or reconnects.

The fix remains ON DISK ONLY, awaiting guarded installation/restart after the active UI writer finishes. Do not hot-swap methods onto already-loaded old profile records. Backup: exports/qa/backups/pre-profile-session-races-2026-11-01.luau. See docs/PROFILE-SESSION-RACES.md, exports/qa/profile-session-races-2026-11-01.json and tools/prepare_profile_regression_commands.py for private reproduction commands. Mobile/gamepad remain explicitly deferred. No publish.

[[CURRENT STATE]]
[[GAME DESIGN DOCUMENT]]
