---
project: Fight a Pet
type: implementation
status: implemented-local-live-server-review-pending
updated: 2026-10-19
---

# Online cross-server administration — 2026-10-19

Implemented locally in Studio and separate build. Not published. Same username field now accepts a target online in another server of this experience; offline profile editing is excluded.

## Implementation and security

- AdminHandler retains exact-name kick as its first RemoteFunction callback statement. AdminCrossServer also verifies Name=jayycreation and fixed account UserId11762459807 before lookup or publish. Owner UI remains private in ServerStorage.
- Existing command schema moved to AdminService.Validate, reused by local execution, sender and receiver. All8 commands keep their original target-server behavior and profile save/lock validation. Existing exact-pet rarity/mutation/species choices retained.
- Local target executes directly and works when messaging is unavailable. Other usernames resolve to UserId, then a short-lived server-only MessagingService request is sent on FAP_AdminOnline_v1, with per-instance reply subscription. Receiver finds its actual online Player by UserId, rechecks after yielding, and invokes the normal AdminService against the target's loaded profile. No offline load/update route.
- Messages carry protocol/universe/owner identity/request ID/expiry. Malformed, foreign-universe, wrong-owner and expired messages ignored. Server-only publisher/subscriber trust model; client cannot choose actor identity or request envelope through the remote.
- MemoryStoreHashMap FAP_AdminReceipts_v1 uses atomic UpdateAsync claim and120-second receipt retention, longer than the request lifetime (up to15seconds). Duplicate delivery/server hopping cannot execute the same request twice. Failure to claim refuses execution; completed outcome can be returned from shared receipt.
- Confirmation comes only after target-server execution. One pending cross-server request per owner;1second rate limit. No automatic command resend. Timeouts/publish uncertainty explicitly advise checking the target before retrying and include request ID. This is at-most-once execution per request, not a promise of exactly-once delivery; a crash or lost acknowledgement can leave an uncertain outcome. A manual new request is a new admin action.
- Subscription failures retry with5–30second backoff; same-server commands remain available. Cleanup disconnects subscriptions. UI says ONLINE TARGET/any online server and waits for target-server confirmation; status scales to fit.

## Verification

- tests/admin_cross_server.luau:21 passing checks with independent source/destination/moved-server objects, shared receipt adapter and real validator. Confirmation, duplicate replay across receiver instances, malformed/auth/universe/expiry denial, wrong account ID, pending/rate gates, receipt/publish failure, offline/no-response timeout, lost acknowledgement without automatic retry, local fallback and unrelated response rejection.
- tests/admin_safety.luau:91 existing command regression checks pass after validation refactor, including all30 exact pet rarity/mutation cases, saving/rollback, rebirth slots, storage, wipe/kick and warp dispatch. Fake target/save/dungeon adapters; no normal account changes.
- tests/admin_cross_server_native.luau:12 checks pass with real MessagingService topics, real MemoryStore receipts, isolated actual profile DataStore and production AdminService. Independent source/target router instances within one Studio job confirmed AddCoins/AddPower/SetRebirth/GivePet. Uncached backend verified2500100Coins/1MPower/Rebirth2/exact Celestial Diamond pet; target sync ran4times. Clearing local receipt cache and replaying pet request did not duplicate it; shared completed receipt confirmed. Temporary profile/receipt keys removed and subscriptions stopped.
- Actual owner GUI/any-server placeholder and invalid RPC rejection verified. All82 source hashes/classes match Studio and build/fightApet-current.rbxl (16037instances). Test namespaces removed, normal Play restored. Source package/build tooling updated for new module.
- Results: tests/admin-cross-server-results.json, admin-cross-server-regression-results.json, admin-cross-server-native-results.json. No real account grants/wipes, live-ranking writes or publication performed.

## Remaining live release check

This implementation must be published and run by both servers before live cross-server commands can work. An old server without this listener cannot execute the request; the panel reports an unconfirmed outcome. Two independent published server jobs with separate human clients have not been tested here. Native tests use actual Roblox services but two router instances in one Studio job; they do not substitute for that final release check.

Official references consulted2026-10-19:
- https://create.roblox.com/docs/cloud-services/cross-server-messaging
- https://create.roblox.com/docs/reference/engine/classes/MessagingService
- https://create.roblox.com/docs/reference/engine/classes/MemoryStoreHashMap

Vault read: AI Instructions, Home, Master Index, Project Overview, Current Development State, recent Development Log, Technical Decisions and Secure Owner Admin Panel note. Follow-up belongs to existing admin system; offline management remains separate.

## 2026-10-25 — Economy admin Add Shards
Owner Economy tab now offers a searchable Common–Celestial shard rarity dropdown and whole amount. AddShards is validated server-side and atomically saves the detached target candidate under existing shared locks. Grants respect total shard-bag capacity, reject insufficient space without partial grants, preserve currencies, and sync after successful save. Existing owner authorization and online cross-server router/receipts apply; moderators cannot see Economy or grant shards. Rarity selection retains the pet preview instance.

Verification: 71 shard-specific server assertions and 91 existing admin regression assertions passed. Native isolated-panel clicks selected all ten rarities; fractional input sent no RPC, valid Celestial3 sent one exact command to the spy. Final fresh production UI Rare selection retained the same preview. No real profile grants submitted. Cross-server test used independent production router instances with mocked messaging/receipt store and isolated production admin service; separate published jobs remain untested. All three sources match Studio Edit; 108-source/16,729-instance local build refreshed, fixtures removed, not published.

Changed AdminService, AdminUIFactory and AdminClient.client. Evidence/report: C:/roblox stuff/game/fight a pet/ADMIN_SHARDS_STATUS.md and tests/admin-shards-results.json. Next: user reviews Economy → Add Shards. Both published servers need the new version for cross-server shard commands. Existing ten-tier energy, bag upgrades and physical-drop rules unchanged.

## 2026-10-25 — Separate dungeon shard backpack and saved bank (supersedes immediate-save shards)
Latest user request makes shard storage follow the egg lifecycle: each run starts an empty carried shard bag, while saved balances stay in a separate bank. Pickups do not save or alter banked inventory. Successful return banks eggs and ten-tier shard counts in one detached/idempotent transaction. Failed/throwing saves retain both bags; duplicate/reentrant extraction cannot double-award. Death/disconnect/rebirth/abandoned runs discard carried shards only. Existing saved balances and purchased levels are preserved without schema conversion.

Shard upgrade now explicitly increases dungeon capacity only:10base,+5/level,50levels,max260; existing40K/1.2x prices preserved. HUD shows carried count/capacity inside and bank total outside; Forge uses bank only. Merchant explains bank/carry distinction. Admin grants now go directly to saved bank, independent of bag capacity or active run. Per-command1–260 amount/exact rarity/owner/save/routing safeguards remain; existing1billion-per-rarity integrity ceiling rejects overflow without truncation. This supersedes earlier ADMIN_SHARDS_STATUS and Ten Tier Shards immediate-persistence/shared-bag rules, not their energy/drop/asset rules.

Evidence:253 scoped checks (103storage/run/drop/upgrade/admin,59renderer,91adminregression). Actual native E on isolated fake profile collected1Common into carried bag with0banked/0saves; extraction banked1 in exactly1save. No real-account grant/reset/test profile replacement. Twelve sources match StudioEdit;108-source/16,729-instance separate build refreshed;fixtures removed;notpublished. Backend rejoin, independent published jobs and physical devices remain unverified.

Report: C:/roblox stuff/game/fight a pet/SHARD_BANK_STATUS.md. Results: tests/shard-bank-results.json. Next:user reviews revised merchant and dungeon/ranch counters. Current source/tests and dated supersession record take precedence over historical immediate-save pickup tests. Raw Sources untouched.
