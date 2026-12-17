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

# Playable prototype larger stadium and animated running

## Objectives and authority
User authorized development using GDD 0.1, then requested a larger arena and faster running with animation. Target: Blade Strikers place 98732023665160. [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Larger arena and faster animated running]].

## Work completed
Installed prototype 0.1.1: voting/random teams, waiting isolation, timed rounds and golden-goal overtime, ball/control/strike/dash services, Shift Lock, starter styles, source-based VFX and a functional match HUD. Enlarged pitch from 180 x 104 to 300 x 176 studs and added four covered stands, static audience, four floodlights and two scoreboards. Running increased from 22 to 32 with a speed-adjusted run animation. Full details and playtest defaults: [[01 - Game Projects/ANIME SOCCER/PROTOTYPE IMPLEMENTATION]].

## Files and preservation
Local workspace: C:\roblox stuff\game\Demon Slayer Soccer. Twelve Luau sources in src/Shared, src/Server and src/Client; world builders/install helpers in tools; GDD, README and prototype notes in docs. Source hashes: exports/qa/source-manifest-0.1.1.json. Full UI source/hierarchy snapshot: exports/qa/backups/pre-prototype-intake.json.

Original MainHUD 1627, Lootbox 249 and Roll 168 descendants, all 48 sword Models and original baseplate/spawn were retained inside ServerStorage.BladeStrikersArchive. VFX library remains at 3839 descendants. The pre-polish world and script baseline was cloned under Prototype010BeforeArenaPolish. User deleted the separate UNGROUP morph pack; the assistant did not archive or delete that pack.

## Tests performed
Forty controlled production MatchService/MatchRules checks and nineteen controlled BallService checks passed, including rerun after enlargement. All twelve final script sources compiled and exactly matched local workspace sources. Live input capture includes F possession, 55-speed tap passes, approximately 125-speed charged strikes and directional dash. Fire/Water/Beast requests selected the correct styles and produced effect roots. R15 running measured 32 studs/second, with run clip 913376220 length 0.625 seconds, playback approximately 1.333 and full weight; it faded out when stopped. Latest startup output after the user removed the morph pack contains ready/plugin messages and no gameplay-script error.

Controlled fake player pools and clocks do not establish real six-/ten-client gameplay or networking fairness. R6 and cross-client run replication remain unverified. Temporary live test scripts were discarded when Play stopped. Evidence: exports/qa/verification-results.json and exports/qa/final-session-0.1.1.json.

## Save state
Changes exist in the open target place in Edit mode. Ctrl+S was dispatched through the Studio window; cloud completion is not independently verified and PlaceVersion stayed 2. No publish action was performed. The attempted save-without-publish API returned a server-script restriction without saving. The initial Computer Use app-approval timeout recovered; later user-input guards prevented an extra menu inspection. Local Luau, build scripts, docs and evidence are saved on disk.

## Next steps
Run real six- and ten-client matches, verify waiting isolation and contested possession under latency, tune the larger pitch/movement together and profile lower-end devices. Finish sword/body animation and arena art after gameplay balance. Shops, crates and persistence remain deferred.
