---
type: test
scope: project
project: Fight a Pet
status: needs-review
created: 2026-10-16
updated: 2026-10-16
tags: [roblox, mounts, testing]
---
# Ride audit — paused by user

User explicitly stopped work to preserve their remaining usage limit. Resume later; this audit is incomplete. Latest instruction: fix confirmed inconsistent riding directly in Studio, then re-ride the same species and all three mutations to verify.

Saved 47 native BEFORE pictures: 23 species with idle and walk, Butterflyfish idle only. All three mutations appear together (Diamond left, Gold center, Normal right). Before-fix measurements cover 24 species / 72 variants. Of those 72 initial idle runs, 56 had zero skeleton motion despite ready=true. Before pictures and walk measurements used an explicit gallery-only rewatch of fully replicated rigs; InitialIdle preserves the initial failure.

Saved 4 Studio-rendered AFTER pictures and 4 final-pass measurement rows. Final capture checkpoint is species 4; resume at species 5. The current final row has no completed stop-phase sample yet. Do not call this 492 verified variants or complete photo coverage.

## Fixes applied locally and in Studio

- src/PetAnimator.luau: refresh generic EnemyMotion skeleton when bones/clips arrive or leave, read late AnimationProfile metadata, and require populated generic bones before ready=true. Before, only the authored-profile bone map followed late descendants. A controlled delayed-bone test passed: unready before bones, ready after, measured bone change 0.025438217446208 radians without rewatch. Initial post-fix ARCHAEOPTERYX also moved on first mount without rewatch. Subsequent final capture pass removes the workaround entirely.
- src/MountConfig.luau: normalized SeatOverrides for Albatross, Amphiptere, Anglerfish, Blobfish, Boxfish, Butterflyfish, Aardvark, Bear, Bull, Bunyip.
- src/MountGeometry.luau: authored attachments keep priority; species overrides precede generic anatomy fallback. Overrides apply to all three mutations. No statistics or persistence changes.

Studio-rendered re-rides visually showed Anglerfish and Boxfish contact improved, Amphiptere moved onto the rear body, and Butterflyfish moved from beyond its tail to its body. Butterflyfish was then raised from normalized Y .32 to .46 and Albatross from -.04 to .04; those final values still need their final-pass pictures. Aardvark's final corrected pose was captured in after-004.jpg. Bear/Bull/Bunyip and all remaining override cases still need final-value visual review. These are scoped local corrections, not a claim that all seating/gaits are fixed.

## Resume procedure and state

1. Reread vault policy/current state and this note. List Studio connections fresh. Studio was stopped and left in Edit; normal ServerMain.Enabled=true and both RideAuditServer/Client removed. Runtime-only camera, NPCs, remotes and profiles disappear on stop. No publication; root saved place untouched.
2. Source files contain the production changes. Separate build/scripts.json and build/fightApet-current.rbxl have NOT been refreshed for this audit's changes yet. Refresh and verify after testing finishes. Original module backups are in build/ride-audit/PetAnimator-before.luau and seat-modules-before.json.
3. Reinstall tests/ride_audit.server.luau and tests/ride_audit.client.luau as temporary Script/LocalScript with ServerMain disabled. No normal player profile loading/saving. Fixture uses standard R15 NPC riders and actual MountManager Equip/Step/RiderAnimation plus production client PetAnimator. This does not prove actual player UI, multiplayer or device behavior for every species.
4. Resume the final photo/measurement pass at index 5, and fill missing stop sample for index 4. Client Control:Invoke('case', index) stops/samples the previous pet, loads/samples idle and walks/samples the new one. Control:Invoke('results') returns the results table; select one row or a small batch before returning through MCP to avoid output truncation. Control:Invoke('finish') stops/samples the last pet; do not return the entire large result table through one tool call.
5. Studio screen_capture currently renders skinned pets and labels correctly and can save one walking comparison per species. Native Computer Use was stopped with physical Escape; no further Windows Computer Use calls followed. Studio's purpose-built capture was separately validated and used after the user asked for direct fixes/retesting.
6. Save screen_capture image content.data through a .jpg.b64 staging file, decode to JPEG; preserve originals. after-checkpoint-NNN.json is the durable progress checkpoint. The interrupted functions-store transaction did not survive termination, so filesystem checkpoints are authoritative.
7. Review each captured species; fix confirmed defects live using temporary RideAuditTuneSeat remote (name, normalized XYZ), update production MountConfig source to persist any live tuning, then re-ride and recapture the same Normal/Gold/Diamond group. Generic anatomy/gait and partially obscured riders still need inspection; changing bones alone does not establish animation quality. Existing imported clip permission denials remain; observed motion uses procedural fallback.

## Evidence

Before data: [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/partial-results.json]]. Final partial data: [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/after-results-paused.json]]. Native pictures and six before contact sheets are in the same attachment folder. Source fixtures and helper scripts remain under the project workspace for resumption; they are not packaged production scripts.

| Species index | Before idle | Before walk | After walking |
| --- | --- | --- | --- |
| 1 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/001-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/001-walk.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/after-001.jpg|Open]] |
| 2 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/002-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/002-walk.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/after-002.jpg|Open]] |
| 3 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/003-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/003-walk.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/after-003.jpg|Open]] |
| 4 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/004-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/004-walk.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/after-004.jpg|Open]] |
| 5 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/005-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/005-walk.jpg|Open]] | Pending |
| 6 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/006-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/006-walk.jpg|Open]] | Pending |
| 7 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/007-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/007-walk.jpg|Open]] | Pending |
| 8 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/008-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/008-walk.jpg|Open]] | Pending |
| 9 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/009-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/009-walk.jpg|Open]] | Pending |
| 10 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/010-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/010-walk.jpg|Open]] | Pending |
| 11 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/011-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/011-walk.jpg|Open]] | Pending |
| 12 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/012-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/012-walk.jpg|Open]] | Pending |
| 13 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/013-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/013-walk.jpg|Open]] | Pending |
| 14 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/014-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/014-walk.jpg|Open]] | Pending |
| 15 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/015-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/015-walk.jpg|Open]] | Pending |
| 16 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/016-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/016-walk.jpg|Open]] | Pending |
| 17 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/017-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/017-walk.jpg|Open]] | Pending |
| 18 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/018-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/018-walk.jpg|Open]] | Pending |
| 19 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/019-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/019-walk.jpg|Open]] | Pending |
| 20 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/020-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/020-walk.jpg|Open]] | Pending |
| 21 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/021-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/021-walk.jpg|Open]] | Pending |
| 22 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/022-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/022-walk.jpg|Open]] | Pending |
| 23 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/023-idle.jpg|Open]] | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/023-walk.jpg|Open]] | Pending |
| 24 | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/024-idle.jpg|Open]] | Pending | Pending |

Vault context actually read: AI Instructions, Home, Master Index, Development Log, Vault Guide, Decision Record Template; project Overview, Current Development State, Pet Riding and Combat, Known Issues and Bugs, Technical Decisions, Development Roadmap, and Giant mounts/riding decision. Current mount, animator, model/catalog and test sources inspected. Raw Sources unchanged.

[[01 - Game Projects/Fight a Pet/Systems/Pet Riding and Combat]]
[[01 - Game Projects/Fight a Pet/Testing and Verification Log]]


## [2026-10-17] in progress | Riding audit numerical pass completed
164 species / 492 variants pass numerical riding verification; Fish family corrected and all 36 fish re-tested. 138 R6 re-rides / 691 checks and nine replication regressions pass. Fourteen species saddles tuned live. All 71 sources/build match; normal server restored and Studio Edit. Only 21/164 final photo groups accepted; Windows unlock needed for remaining capture/visual approval, especially generic Fish height. Goal remains active; no publishing. [[01 - Game Projects/Fight a Pet/Riding Audit - Runtime Results 2026-10-17]]
