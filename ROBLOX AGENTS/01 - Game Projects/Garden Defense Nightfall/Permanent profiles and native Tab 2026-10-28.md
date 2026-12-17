---
type: session
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, persistence]
---
# Garden Defense Nightfall persistence and native player list

Date: 2026-10-28 (Asia/Manila). Verified target: Garden Defense: Nightfall, PlaceId138821549351596 / GameId10773424514.

## Implemented outcome

Permanent profiles now save/load coins, both seed inventories, Peashooter-type XP, individual pet IDs/species/rarity/XP, equipped pet IDs, planted defenses/crops with health and online growth age, Highest Day, and reserved unlock/material collections. Active enemies, wave generation, Current Day and recovery phase are deliberately excluded. A reconnect starts Day1 with no resumed enemies, restores the player's plants relative to the newly assigned plot, and retains permanent collections and the highest successfully cleared day. Offline crop growth is not added; saved online growth age resumes on join.

Highest Day starts at0 until the first successful clear. Clearing dayN updates Highest Day to max(previous,N), then the active run advances toN+1. Defeat/new runs cannot lower the record. Clear checkpoints are deferred until the current hit/reward/XP work completes, so the snapshot includes the completed reward transaction.

The user explicitly required Roblox's built-in Tab leaderboard. The final implementation uses only the engine PlayerList and server-owned leaderstats IntValues named Coins and Highest Day. Highest Day has IsPrimary=true. Roblox supplies the player-name display and native interaction/ordering. No custom leaderboard ScreenGui, Tab action interception, sorting module, global leaderboard registration or Friends/Global ordered-store feature remains. The earlier custom-board implementation was removed following the user's instruction; its intermediate ordering/UI checks are superseded and excluded from final acceptance counts.

## Storage and failure handling

Published servers use Nightfall_Profiles_v1. Studio uses the separate Nightfall_StudioProfiles_v1 store in the same experience; Studio test progress does not migrate automatically to live-game profiles. User-enabled Studio API access was verified by actual isolated write, uncached read and cleanup. No Open Cloud key is required or was created.

ProfileSchema validates finite bounded numeric data, known fields, seed limits, pet identities/rarities/XP, the50-pet/two-equipped limits, matching tile names/kinds, unique placements, health and online age. Unsupported/corrupt/future profiles are refused rather than replaced with fresh defaults. Unknown same-schema fields also fail validation so future data is not silently discarded.

ProfileStore acquires a180-second atomic per-key lease through UpdateAsync. Another unexpired session cannot load it. Each snapshot has an operation ID; a response lost after a committed write can be retried without adding rewards or revisions twice. Per-profile busy/pending state serializes writes. Ownership loss prevents stale writes; an old release retry cannot erase a new session's lock. Metadata/user-ID associations are preserved.

ProgressService restores game services only after safe load/ownership acquisition. Autosaves occur about every30 seconds, with an initial per-player stagger; new Highest Day also requests a checkpoint. Exit captures the latest snapshot before releasing garden state, and shutdown gives pending work up to25 seconds. If exit occurs during an earlier save, the newer exit snapshot is queued after that save. Leaving while load is pending releases the late-acquired lease without activating gameplay.

Failed saves retain their pending snapshot and retry after bounded request backoff. Current gameplay mutations, growth, pet AI and wave damage pause only for the affected player until the owned profile can write again. Other gardens continue. Save status is visible. The lease also blocks play near expiration; stale sessions cannot continue overwriting another owner. A crash or prolonged backend outage can still lose changes since the last acknowledged checkpoint; this is not a claim of per-action durable storage. No live published multi-server outage certification has been performed.

## Actual verification

- **45** ProfileStore/schema assertions: atomic lease conflicts, callback replay, lost responses, retained pending operations, serialized newer snapshots, monotonic Highest Day, uncertain release followed by a new owner, expired lease takeover, stale-writer rejection, metadata preservation and malformed/future profiles.
- **35** integrated progress assertions: saved coins/seeds/plant XP, pet IDs/XP/equip and damaged/partially grown placements restored; successful clear records cleared 32 instead of reached 33; duplicate defeat cannot advance twice; reset and reconnect retain Highest Day; save failure pauses A while B continues Day 12; growth age freezes; retry resumes; exit/rejoin avoid duplicated rewards and release the lease.
- **10** asynchronous race assertions: a suspended injected-backend save overlaps a newer coin/record change and exit; the latest exit snapshot wins, and leaving during a suspended load never activates the departed player. No normal-account data is modified by these fixtures.
- **11** actual-backend assertions in Nightfall_Verification_v1: competing stores, full profile save, uncached economy/pet/plant readbacks, release/reload, excluded temporary wave state and nondecreasing record. The uniquely prefixed verification key was removed and its absence verified. These requests never targeted normal Studio or live profile keys.
- **66 pet, 48 farm and 70 combat** regression assertions passed on the final installed service code. Combined server assertion count is **285** (101 profile/backend plus 184 gameplay). Five separate final client checks verified native PlayerList enabled and absence of the custom GUI, custom script, custom sorting module and custom Tab binding.

Normal Studio gameplay persistence was also exercised without test grants or account resets. A native hub seed purchase changed100→80 coins and3→4 seeds; after stopping/restarting Play,80 coins/four seeds restored with CurrentDay1/no enemies. Subsequent actual play earned HighestDay4 and185 coins; another restart retained that record/balance and reset only the active run toDay1. Native Coins/Highest Day values matched the loaded profile. These are Studio-test-store results, not published-live-store verification.

A slow initial profile load produced a PetInventory WaitForChild warning; PetHUD now waits in bounded two-second intervals while the save-status UI reports loading. Final fresh startup output contained only plugin startup messages. Later deliberate injected-outage/future-schema fixture warnings are expected test diagnostics, not evidence of normal-account corruption.

## Code changes

- ProfileSchema.luau, ProfileStore.luau and ProgressService.luau in ServerScriptService.
- NativePlayerList.client.luau and ProgressHUD.client.luau in StarterPlayerScripts.
- NightfallServer now wires the Studio/live store choice, activation, autosaves, exit and shutdown.
- FarmService and PetService accept validated restored data and export snapshots. Farm coins also update native leaderstats. CombatService gates affected states and records completed days.
- FarmHUD/PetHUD reflect saved progress/loading rather than assuming every session is disposable.
- Removed the custom Leaderboard client source and LeaderboardOrder module from local source and Studio. NativePlayerList only enables Roblox CoreGui; it creates no interface.
- Tests: profile-store.luau, progress-integration.luau, profile-races.luau, profile-backend.luau and persistence-results.json, plus retained gameplay regressions.

## Current limitations and remaining GDD work

The game remains an incomplete MVP: automatic day/night pacing, Runner/Brute, remaining defensive plants, repair/breach-loss economics, full final UI/art, mobile/controller acceptance and eight-player profiling remain. The actual Players.MaxPlayers setting observed60 while ownership supports eight gardens; the release configuration must be set to8. Engine-native PlayerList ordering is used; a custom HighestDay/Coins tie-break is not implemented. Pet movement stops at solid obstacles rather than fully routing arbitrary layouts.

No publishing occurred. Saved rbxl/cloud place revision status is not verified. Actual published jobs, lock expiry through a production outage, physical devices and eight concurrent clients remain unverified. Studio data is preserved in its own store, and the final Play session is left running for the user.

Final parity/cleanup: all18 installed Lua sources match local files after newline normalization. Temporary mock fixture containers are absent. Saved custom leaderboard/order objects are absent; the only CoreGui player-list setting in source enables the built-in list. The current user retains their live Studio-test gameplay state; no profile reset or test currency grant occurred.

## Sources and documentation

Read current source and vault AI Instructions, Home, Master Index, recent Development Log and Nightfall overview. The user's accepted cleared-day/fresh-Day1 decisions and explicit native-Tab instruction govern this increment. Original GDD and unrelated projects remain untouched.

Official references checked2026-10-28:
- https://create.roblox.com/docs/cloud-services/data-stores
- https://create.roblox.com/docs/cloud-services/data-stores/player-data-purchasing
- https://create.roblox.com/docs/cloud-services/data-stores/best-practices
- https://create.roblox.com/docs/reference/engine/classes/GlobalDataStore
- https://create.roblox.com/docs/players/leaderboards

Studio initially returned403 for disabled API access. The user enabled and saved that setting. Computer-use guidance prohibits the agent from changing in-app security settings, so the toggle was performed by the user; subsequent isolated backend access/readback/cleanup succeeded.

[[01 - Game Projects/Garden Defense Nightfall/Project Overview]] · [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Built in Tab leaderboard only]]
