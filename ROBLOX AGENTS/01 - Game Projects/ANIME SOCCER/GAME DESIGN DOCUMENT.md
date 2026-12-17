---


type: guide


scope: project


project: Blade Strikers


status: active


created: 2026-10-30


updated: 2026-10-30


tags:


  - roblox


  - project/blade-strikers


---





# Blade Strikers Game Design Document





Version 0.1 — 30 October 2026 — First playable prototype





## Purpose and development scope





Blade Strikers is a competitive soccer game where players use swords to strike the ball and breathing styles to theme their action effects. This version records the agreed concept and defines the first development milestone: **playable soccer matches first**. Style shops, sword crates, currency progression and the complete commercial HUD are later milestones.





The core concept is ready to guide a prototype. Initial tuning and unresolved edge cases remain distinguishable from approved rules. A prototype is not a completed or release-ready game.





## Confirmed match rules





- Players in a server vote between **3v3** and **5v5**.


- Randomly select **6 or 10 players from the whole server**, regardless of which option each player voted for, then randomly split them into two equal teams.


- Unselected players wait until the current match finishes. Mid-match substitutions or waiting-player priority have not been approved.


- Both modes have **4 minutes of regulation time**. Reaching a particular score does not end regulation early.


- At regulation expiry, compare scores. If tied, play **first-goal-wins overtime**. No overtime time cap is selected.


- After the result, return to the next round's vote and team-selection cycle.





The normal match loop is voting, random selection, team assignment, kickoff, regulation, overtime if needed, result and the next round. Exact goal validation, restarts and lifecycle fallbacks are specified below as prototype work.





## Player actions and controls





| PC control | Confirmed behavior |


| --- | --- |


| Left mouse tap | Swing the sword to strike the ball for a light pass |


| Left mouse hold and release | Swing the sword for a stronger shot |


| F | Press once to block or take control of an eligible ball and begin dribbling |


| Q | Dash in the current movement-input direction |


| Shift | Toggle Shift Lock |





Kick and sword swing are **one action**. There is no separate foot-kick or pass button. Shots and passes aim in the **character's facing direction**, allowing players to use Shift Lock. Dash follows movement input, including forward, backward and sideways movement; it does not inherit the shot-aiming rule.





Mobile and gamepad mappings are not finalized. Sprint input, movement speeds, animation timings and other numerical tuning are not confirmed design values.





## Possession and dribbling





**Block is the control and dribbling action.** A successful block stops an incoming ball and gives the blocker possession. Pressing F once near an eligible loose ball also takes control. Walking into a ball alone does not claim it.





While a player has possession, the ball stays close in front of them automatically as they move. Holding F is not required. Control continues until the player strikes the ball for a shot or pass, or loses possession.





An opponent can strike the controlled ball with their sword to knock it loose. That challenge does **not** automatically award possession to the challenger. The ball must become available for another control action.





The latest control roles are swing for shots/passes and block for receiving/dribbling. An earlier suggestion that swing itself could collect a loose ball is not a confirmed two-swing pickup mechanic. For the prototype, direct striking versus claiming a loose ball must be resolved explicitly in the action implementation; do not silently make a swing both an automatic pickup and an authoritative prize of possession.





Ranges, facing cones, timing windows, simultaneous claims, second F-press behavior and eligibility for stopping fast shots are playtest and implementation details. No health damage, stun, invulnerability or separate tackle action is approved.





## Shot power and aiming





A tap creates a light pass. Holding and releasing the same input creates a stronger shot. The exact tap threshold, maximum charge time, minimum and maximum power and power curve are tunable prototype settings.





Direction follows character facing. Vertical loft, aerial shots, movement during charge, release animation timing and cooldowns require playtesting. No independent cursor targeting or camera-directed shot system is selected.





## Breathing styles





The three free starter choices are **Fire, Water and Beast**. Players choose a style; its visual identity applies consistently to sword strikes, blocking/dribbling and dash effects.





The inspected source groups are `FlameBreathing`, `WaterBreathing` and `BeastStyle`. Source spelling is preserved. Store copied templates under `ReplicatedStorage.BladeStrikersAssets.VFX` so the effects are activated as needed rather than all rendered in the arena at once.





The source pack contains effects, not a complete animation or skill system. Each chosen effect still needs compatible attachment positions, scale, timing, emission control and cleanup. Do not infer numerical style advantages, extra ability rosters or ownership persistence from the assets.





Players will later be able to earn money and purchase additional styles. Earning methods, prices and the complete paid style roster are deferred.





## Swords and fairness





Sword rarity changes **appearance and effects only**. It does not increase shot power, movement speed, possession strength or other competitive gameplay values.





The target place contains **48 models** in `Workspace.Swords`. Their source names and appearances do not assign actual rarity tiers. Models include blade, spear, axe and scythe silhouettes; the retained collection is a visual source library. Original meshes, textures and effects must be preserved.





Swords will later come from purchased crates. Higher-rarity crates improve the chance of obtaining higher-rarity swords. Tier names, item assignments, numeric odds, costs, duplicates and inventory/equip rules remain later design work. Cosmetic sword effects must be reconciled with the player's chosen style before integration.





## Map and presentation





Use the provided low-poly island reference as the visual direction: a green island lobby/shop area in water, blocky trees and terrain, and a separate raised soccer pitch with a waterfall backdrop. Add **arena audience stands** around the field.





The first playable build may use a functional blockout. Finished environment art, crowd method, exact island footprint, access routes and spectator-camera features are later work. Unselected players must not interfere with an active match.





## User interface





The first build needs a clear match HUD: vote options/counts, selected versus waiting status, team scores, regulation timer, overtime/result state, chosen starter style and the agreed controls. Show action readiness or charge feedback where needed for playtesting.





The imported MainHUD, Lootbox and Roll interfaces are retained source assets. Their current simulator rewards, pets, lucky wheel, offers and prices are not automatically part of Blade Strikers. Preserve originals while adapting or replacing runtime presentation for the prototype.





The Roll animation will be used for later crate-opening presentation. It currently chooses demo rewards locally; real sword ownership and purchase outcomes must be decided and validated on the server, with the GUI displaying the confirmed outcome.





## First development milestone





Included in the first playable prototype:





1. A lobby/waiting area and playable field blockout with goals.


2. Server-controlled mode voting, random player selection and random equal teams.


3. Four-minute regulation, score tracking, goal/reset flow and golden-goal overtime.


4. Server-validated sword passes/shots, press-once control, automatic dribbling and possession challenges.


5. Directional dash, Shift Lock support and the approved PC inputs.


6. Starter-style selection, compatible initial effects and a functional match HUD.


7. Scoped playtesting and clear reporting of multiplayer/device limits.





Deferred from this milestone: currency awards, style purchasing, sword rarity tables, crate purchasing/awards, complete inventory, commercial offers, monetization and finished arena art.





## Prototype settings and edge cases





Development can use centralized, clearly labeled playtest settings for charge times, pass/shot speeds, dribble distance, action ranges and cooldowns. These are adjustable implementation defaults, not final balance decisions.





Voting and kickoff durations, vote ties, insufficient players, late arrivals, disconnects, empty teams, ball escape/reset, goal detection and clock behavior during restarts require explicit documented prototype handling. The accepted whole-server random selection and unselected-player waiting rule must remain intact. No overtime cap or waiting-player priority may be added as an unrecorded final rule.





A Studio-only practice or test fixture may exercise mechanics with fewer players, but must not be presented as verification of a real 3v3/5v5 match. Full multiplayer concurrency and fairness need appropriate multi-client playtests.





## Technical standards and preservation





Use Roblox Studio and modular Luau. The server owns important competitive decisions and validates possession, player eligibility, position/range, shot power/timing, actions, cooldowns, goals and score changes. Limit unnecessary remote traffic; render and clean up presentation effects efficiently.





Preserve original imported assets, notes and source files. Make backups before major authorized changes. Do not publish the place without authorization. Saved assets or a successful script compile do not prove full gameplay, persistence or performance.





The inspected Elemental pack includes extreme configured emitter rates, custom timing attributes without a bundled playback driver and incomplete weld bindings in some large sequences. Use small selected units and verify them in context rather than copying the complete active showroom into play.





## Readiness and next validation





**Ready for the agreed first prototype milestone.** Shops, crates, economy, mobile/gamepad controls and final tuning remain open and do not block that milestone. Before calling the prototype complete, record checks of both modes, waiting-player isolation, regulation/overtime transitions, server validation, possession contests, goal resets and original-asset preservation.





Supporting records in the project vault: CORE GAME CONCEPT, GAMEPLAY MECHANICS, OPEN QUESTIONS, VFX AND ASSET CATALOG, IMPORTED SWORDS AND UI ANALYSIS, ELEMENTAL SWORD PACK ANALYSIS, MAP CONCEPT and DECISIONS AND CHANGELOG.








## [2026-10-30] Accepted decision — Four minute matches Beast starter cosmetic swords and core first milestone


The user confirmed four-minute regulation for both match sizes, selected Beast as the third free starter alongside Fire and Water, chose cosmetic sword appearance/effects only with no gameplay strength bonuses, and selected playable soccer matches as the first development milestone with shops/crates deferred. This confirms the previously proposed timer and Beast starter. The GDD is sufficient for that first prototype scope; remaining economy/content and tuning details are later work.


Prototype ranges, speeds, charge times/cooldowns and lifecycle edge handling must be centralized, documented as playtest defaults and verified. No overtime cap, rarity economy or monetization is finalized. User is importing starter-style VFX templates into ReplicatedStorage.BladeStrikersAssets.VFX while Word export is prepared. Original source assets must remain intact.


Source: latest user choice in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Four minute matches Beast starter cosmetic swords and core first milestone]].





## [2026-10-30] Arena and movement refinement


User confirms a larger stadium and faster running with animation. [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Larger arena and faster animated running]]. Build 0.1.1 implements this using adjustable prototype dimensions/speeds, documented separately in [[01 - Game Projects/ANIME SOCCER/PROTOTYPE IMPLEMENTATION]]. The Word v0.1 export remains the initial design baseline; this refinement and implementation evidence are in the Markdown vault.



## [2026-10-30] Practice testing refinement

[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Use practice bots after local client test lag]] — User requested AI bots after local multi-client testing lagged. Build 0.1.3 provides lightweight single-client practice bots. This preserves official 3v3/5v5 connected-player selection and waiting. No bots count toward official minimums; networking verification remains open. The Markdown GDD includes this refinement; Word v0.1 remains the earlier baseline.



## 1 November 2026 - duplicate and sale decision

Duplicate sword rolls keep extra copies in inventory. The user requested a Sell
option converting spares to coins. Sell one spare, retaining one copy and equipped
appearance. The server chooses value; replay protection prevents duplicate credits.
Prototype values: Common 25, Uncommon 60, Rare 150, Epic 400, Legendary 1000,
Mythic 2500. Tunable development defaults, not final balance approval. Crate purchase,
awards and imported Roll remain unfinished. Studio profiles reset when Play ends.
Canonical local design: docs/GDD-v0.1.md. See [[2026-11-01 - Spare sword sales]].


## Studio-only sword testing exception

For the requested testing, normal memory-only Studio profiles receive one temporary copy of every sword. Resets when Play stops and regrants on the next Studio run. No production ownership bypass. See [[2026-11-01 - Studio sword testing]].


## Native cosmetic sword effects

Keep each imported sword's particles, beams, lights and highlights on equipped copies. Breathing styles still control strike/block/dribble/dash actions. Sanitize scripts and rebuild physical welds without stripping visual effects. Native effects restored and checked in one-client Studio. See [[2026-11-01 - Sword effects restored]].


## Crate rewards now functional

Crate coin purchases/server rewards/imported Roll are functional. Five prototype tiers: 250/750/1500/3000/6000. Server rarity weights + uniform sword selection; shared sequential receipts make retry idempotent. Charge/copy/receipt commit before presentation; skip never determines ownership. CRATES button, full odds, extra-copy inventory and sell integration work. 307 crate + 127 sale + 55 profile + 15 reward checks, 6 runtime dispatch checks, completed and skipped reveals pass. 37 sources compile; 8 sources match live. Studio-only 10000 test coins; user test wins/receipts preserved during restart, test coins replenished. One-client Play running. All 410 sword emitters, 94 beams and VFX library3839 retained. No cloud/save/publish or real network proof. User explicitly defers Roll animation/GUI refinement and removal of current black-and-gold until the whole-GUI pass.
Canonical detail: docs/GDD-v0.1.md and docs/CRATE-INTEGRATION.md.


## Paid styles and two Moon versions

User chose all available styles and explicitly split Moon into Moon Style V1 (OLDM1) and V2 (M1). Implemented 15 total, 3 free + 12 paid, with separate Moon unlocks and server-priced/replay-safe style purchases/equip. STYLES opens browser; HUD names equipped style. Studio initial budget 50000; production zero. 95 style + existing 504 progression checks pass, 60 templates resolve, 45 live renderer constructions across15styles. Native Moon UI purchases/equips pass, both owned, V2 equipped, 42500 coins in latest carry. 39 scripts compiled; 11 sources match. Edit facing candidates reviewed against actors/blue forward markers; human Moon facing question pending. Original Fire/Water180, Beast0 preserved. Mist denied texture17515545038 replaced in runtime copies by available same-style14945509165; preload Success and six rewritten layers verified. Original2 layers and VFX3839 untouched. Native sword FX intact. One-client Play, styles menu open near Moon. GUI/animation/black-gold redesign deferred. No cloud/network/publish claim.
Definitions and prototype prices: assets/catalog/styles.json; canonical design docs/GDD-v0.1.md.


## Moon direction and slash size correction

User reported both Moon slashes backward and asked all slashes a little larger. MoonV1/MoonV2 strike yaw changed0to180. All15 strike effects and front accent arcs now use1.25 visual size. Control/dash/jump scales, aim/event frames, sword meshes and physical range/power unchanged.48 data checks +47 actual client scale/placement checks pass;39 sources compile,2 source matches. Frozen facing/size comparison inspected, but fresh human Moon direction approval remains pending. VFX3839 unchanged. Latest recorded test loadout restored only to an untouched fresh Studio-memory profile. One-client Play, MoonV2 equipped;42500 coins at final check. No cloud/publish claim.


## Slash size revision and arena decision — 1 November 2026

The user requested 35% larger slashes except Beast. All other 14 styles now use the global 1.35 strike-only visual multiplier; Beast keeps its previous 1.25 through a per-style override. The slash model and front accent both use the same setting. Facing yaws, control/dash/jump sizes, sword meshes, uploaded animations, contact range and shot power are unchanged.

Two source updates matched live and 39 scripts compiled. Ninety actual client checks passed across all 15 styles: strike/control/dash-start model scales and strike accent count/radius/size. The original VFX library still has 3,839 descendants. One-client Play restarted; latest memory loadout restored (21,500 coins, Lightning, Gold_Resistance at restoration), followed by active user style changes. No cloud save or publish claim. Human Moon facing review remains pending. Console reports unavailable native sword smoke texture 14390491754 on four emitters in Candy_Cane_Scythe and Garden_Scythe. This existing imported cosmetic issue is recorded as unresolved; it is not a slash-scaling failure. Evidence: exports/qa/slash35-beast25-2026-11-01.json.

The user confirmed same pitch size, different surroundings for arena variants. Preserve the current 300 × 176 field and goals; distinct environment geometry is next and was not installed in this revision.

[[2026-11-01 - Slash 35 percent Beast 25]]


## Seven backward slashes and current size groups — 1 November 2026

User reported Sickles, Butter, Blood, Insect, Lightning, Thunder and Mist facing backward. Their strike carrier yaw candidates are reversed: Insect changes 180 to 0 degrees; the other six change 0 to 180. Existing Fire/Water 180, Beast 0, MoonV1/V2 180, Ice 0 and Sound/Shockwave 180 are preserved. Human approval of the new corrections and Moon remains pending. Edit comparisons were phase-frozen at .06/.18 seconds; Sickles samples were visually inconclusive. Transform checks do not establish texture-facing approval.

Current strike model and front-accent scale multipliers: MoonV1, MoonV2, Lightning and Sickles 1.50; Beast 1.15 after the latest explicit user request; other ten styles 1.35. Control/dash/jump, contact range, shot power, event/aim frames, sword meshes and uploaded animations are unchanged. One catalog source matches live; 39 compile and 135 actual client scale/accent/placement checks pass over all 15 styles. Original VFX remains 3,839 descendants. Temporary review stage removed; guarded editor-camera restoration skipped because it no longer matched. User had stopped Play before this change; restarted one client with normal fresh Studio-memory profile, without restoring stale progress. No publish or real-cloud claim. Evidence: exports/qa/seven-facing-scale50-beast15-2026-11-01.json.

Arena requirement remains same pitch size, distinct surroundings; geometry work is still open. Separate unresolved imported sword smoke texture 14390491754 remains recorded.

[[2026-11-01 - Seven slash facing and size groups]]


## Thunder facing approved and size increased — 1 November 2026

The user corrected their latest report: Thunder now faces forward. Its 180-degree carrier yaw is human-confirmed and unchanged; no emitter, texture or attachment rotation changes were made. Because the user also called it small, Thunder now has a 1.50 strike visual multiplier instead of the default 1.35. Current groups are MoonV1/V2, Lightning, Sickles and Thunder at 1.50; Beast at 1.15; other nine at 1.35. Model and front accent share the configured multiplier. Control/dash/jump, uploaded animations, hit range and shot power remain unchanged.

Thirty-nine scripts compile and the catalog matches live. Actual client Thunder model scale .63, accent radius 5.25, accent segment size and 180-degree carrier construction pass. VFX originals remain 3,839 descendants. One-client Play is running; the guarded memory-loadout restoration was skipped because the user had already bought/equipped Thunder in the fresh session. No new user edits were overwritten, and the failed temporary restoration script was removed. Last observed 48,500 test coins, Thunder and Wooden Sword; not persistent/cloud evidence. See exports/qa/thunder-size50-2026-11-01.json. Other corrected style/Moon facing reviews and arena geometry remain open. No publish.

[[2026-11-01 - Thunder facing approved and size]]


## Arena surroundings prepared, not installed — 1 November 2026

User selected same pitch size with different surroundings. Four low-poly prototype scenes are generated on disk from shared resolved coordinates: Classic waterfall cliffs (42 parts), Frost fortress/crystals (45), Wisteria garden terraces/pavilions (116), Caldera basalt/volcano/lava (22). Existing pitch300×176, goals, audience stands, lobby and imports are preserved. New parts are anchored, noncolliding, nontouching, nonqueryable cosmetics; no new emitters, lights, NPCs or frame loops. Water/lava surfaces are static.

2,168 isolated Roblox checks pass for placement/materials, court clearances, repeated theme switches, cloned pitch preservation, same-theme reuse and protection of an unrecognized same-name user model. A generated Unicode escape syntax error was caught, fixed and rerun successfully. Temporary fixture removed; active world and one-client test session untouched. The general map prover retains FAIL P11 prop density for the intentionally empty soccer field. Other reported checks pass or are informational; this is not a complete-world containment, final-art or human-appearance approval. Profile uses observed prototype movement values; character/step dimensions remain assumptions.

Prepared integration adds ArenaSurroundingsData/ArenaSurroundings and modifies ArenaThemeService/Game startup ON DISK ONLY. Do not claim live installation. Next: recheck saved live-source guards, back up, install/compile in Edit, visually inspect all four scenes with retained surroundings, compare old geometry, then exercise real one-client map selection. No publish. See docs/ARENA-SURROUNDINGS.md and exports/qa/arena-surroundings/ (plan, scoped reports, isolated proof and live-source baseline). Latest slash settings remain live.

[[2026-11-01 - Arena surroundings prepared]]


## Arena surroundings installed and selectable — 1 November 2026

The four same-pitch surroundings are installed in place98732023665160: Classic waterfall cliffs42parts, Frost crystal fortress45, Wisteria terraces/pavilions116, Caldera basalt/volcano22. They retain the 300×176 pitch and goals. All new scenery is static cosmetic geometry with no added emitters, lights or frame loops. Finished environment polish and human appearance approval remain open; water/lava are static. Existing themes retain their lighting/material behavior.

Studio had already returned to Edit before capture, so no stale previous Play profile was restored. Exact source guards passed and source/world backups are in ServerStorage.BladeStrikersArchive.BeforeArenaSurroundings20261101. Four source files match live and41compile. Every Edit theme application preserved size, CFrame and collision settings for1,914existing parts. Native captures reviewed the four surroundings outside the retained stadium. Actual visible AI / ARENA SETUP mouse clicks selected Frost, Wisteria, Caldera and Classic in one-client practice; each matched the server-selected map and generated scene, with default two bots and unchanged pitch size. An initial automated click targeted hidden lobby controls and failed the assertion; corrected visible practice controls passed all four. Setup closed; one-client Classic practice remains running. VFX originals3,839 unchanged.

The earlier2,168isolated checks remain scoped evidence. General map checker P11prop-density FAIL remains recorded for the intentionally clear soccer court; no complete-world containment or final-art PASS is claimed. Real networking/device tests, environment polish and cloud-save completion remain unverified. No publish. See docs/ARENA-SURROUNDINGS.md, exports/qa/arena-surroundings/installed-runtime-verification.json and installed-final-sources.json.

[[2026-11-01 - Arena surroundings installed]]


## Native sword smoke repaired in runtime copies — 1 November 2026

The actual client fails to load texture 14390491754 on four Smoke emitters: two in Candy Cane Scythe and two in Garden Scythe. Both use 4×4 flipbooks. Loaded same-pack Smoke sibling 12915044353 is now substituted only in equipped copies through SwordVisualConfig and PlayerService. BSOriginalTexture records provenance. All source templates, imports, archives and VFX remain untouched; their original unavailable references remain for provenance and can still warn if rendered directly.

3,064 fresh-loader Edit checks pass across all 48 swords: exactly four replacements, original 410 emitters/94 beams retained, emission/color/alpha/flipbook/lifetime/orientation preserved, and other 46 swords unaffected. Smoke-only copies reviewed at .15/.45/.7 seconds; close later-phase captures show white Garden smoke and colored Candy Cane smoke. Temporary stage removed, camera restored, lighting unchanged. The production Actors instance equipped isolated copies of both scythes without modifying the player; each produced two replacements. All four repaired emitters then preloaded Success in the actual client. Fixtures removed. Forty-two sources compile and two changed/new sources match live; VFX remains 3,839.

Studio switched between Edit and Play during checks; mode-rejected calls made no changes and were retried when available. An older carry was not restored over new user interactions. One-client Play is running. No cloud or publish claim. Initial raw bridge preloads incorrectly reported the known Mist replacement unavailable; actual LocalScript instance preloads succeeded for the native sibling and Mist texture and are the authoritative evidence. See docs/SWORD-SMOKE-REPAIR.md, exports/qa/sword-smoke-repair-2026-11-01.json and sword-smoke-final-sources-2026-11-01.json. Backup: Archive.BeforeSwordSmokeRepair20261101. Other milestones remain open.

[[2026-11-01 - Native sword smoke repair]]


## Device support deferred; old modal input finding recorded — 1 November 2026

The user explicitly deferred mobile/gamepad development while working on HUD/menu refinement. PC remains the current target. Do not change controller/menu files or interrupt Studio installation while the existing UI chat is writing them. The active chat is titled Create Blade Strikers swing animation; its latest task is the HUD/menu redesign.

A real one-client check on the previous HUD reproduced Q dashing while Inventory stayed open: BSDashReady changed from 0 to 1793535152.949657 and position changed from (-45,9.474,0) to (-42.099,9.474,0). This is an old-runtime defect, not evidence against the new UI. A guarded controller patch failed on changed source and applied no edits. The newer on-disk controller already gates canAct and active Shift Lock through menus.IsOpen and BSPracticeMenuOpen, but it was not installed in the inspected runtime. Preserve that work. Recheck modal action cancellation and Shift handling after UI installation; do not claim the source predicate alone proves the fix.

See docs/QA-MODAL-INPUT.md and exports/qa/modal-input-baseline-2026-11-01.json. GDD records the device-work deferral. No controller changes, new bindings, Studio installation, cloud save or publish were made in this follow-up.

[[2026-11-01 - Modal input finding and device deferral]]


## Profile session-race fix prepared, not installed — 1 November 2026

While HUD/menu refinement continues, a backend-only review reproduced three failures in the prior ProfileService: failed leave-during-load cleanup discarded its record; a same-account actor could reuse a still-closing actor’s service-wide lock token; and stale cleanup after lease expiry could overwrite/unlock a newer actor’s saved profile. The proposed on-disk fix assigns record-specific tokens, retains the same token across uncertain-load retries for one actor, and routes closing-load cleanup through Close so failures remain retryable. The saved envelope/data schema and economy values are unchanged.

Exact old source: three failing race cases and one pass. Exact proposed source: all four pass. All 599 existing checks also pass against the proposal (55 foundation, 127 spare sales, 307 crates, 95 styles, 15 match rewards). Private Luau execution used only fake stores/actors and, for match rewards, a fake Players/state facade. No Source property, world, live player attributes/profiles, real DataStore or Studio API-access setting changed. No Studio restart. Native UI files remain untouched. These checks do not prove real cloud saves or reconnects.

The fix remains ON DISK ONLY, awaiting guarded installation/restart after the active UI writer finishes. Do not hot-swap methods onto already-loaded old profile records. Backup: exports/qa/backups/pre-profile-session-races-2026-11-01.luau. See docs/PROFILE-SESSION-RACES.md, exports/qa/profile-session-races-2026-11-01.json and tools/prepare_profile_regression_commands.py for private reproduction commands. Mobile/gamepad remain explicitly deferred. No publish.

[[2026-11-01 - Profile session races prepared]]


## Current backend recheck — 2 November 2026
User reports GUI creation finished, enhancements deferred. Four saving/rejoin race cases and 599 existing progression checks pass again with current backend sources and live catalogs, using private fake storage/actors only. Live ProfileService remains the older implementation; guarded installation awaits the user’s restart choice because Play holds temporary progress (5,025 coins at inspection). No UI/source/player/cloud writes or publish. Mobile/gamepad remains deferred.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Current backend profile recheck]].


## Profile fix installed — 2 November 2026
User approved restart/reset. Guarded ProfileService deployment and backup completed; exact readback and 52 script compilations pass. Fresh one-client application record has its own token and is Ready in Studio-memory mode. Five GUI interfaces initialize; no startup errors observed. Practice is running with the default two bots, Fire, Wooden Sword and 50,000 temporary coins. Old pending-install notes are superseded. Real cloud saving/rejoin remains unverified; no API setting or publish change.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Profile session fix installed]].


## Total wins and player rank — 2 November 2026
Existing native Tab list now shows Total Wins; overhead displays rank, DisplayName and total wins. No separate screen/menu or existing GUI changes. Only completed official victories count, once per receipt; legacy profiles start at0. Prototype titles: Rookie0, Striker10, Blade Striker25, Elite Striker50, Blade Master100, Arena Champion250, Blade Legend500.44 new checks,604 progression checks,4 race cases and55 compilations pass. Native Tab and actual respawn verified with one client; no real-player wins fabricated. Studio remains memory-only; cloud/network proof open.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Total wins Tab leaderboard and overhead ranks]].


## Natural 5v5 and bot-label correction — 2 November 2026
Natural one-client/nine-bot round finished Red2-0,239.976active seconds; results returned to free practice and default2bots.19 checks pass; coins37,000/wins0 unchanged. Slow uncontrolled client sample (median66.93ms,p95 82.02ms,max3998.80ms) leaves performance open. Bot clones inherited player rank/name tags; one sanitization condition now strips only that tag from clones.7 private checks pass,60 sources compile, guarded source readback matches. Fresh native bot-label visual check pending. Studio left in Edit, no old progress restored. Real networking/cloud remain unverified.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Natural 5v5 and bot identity cleanup]].

## [2026-11-03] Lobby and starter-policy refinement
Current user-approved refinement supersedes the earlier three-starter policy:
only Fire and Water are newly granted; Beast is a1,500-coin shop unlock. Existing
valid ownership is preserved. The reference lobby now has supplied-asset shops,
physical chest prompts, local slash mannequins, and only Wins/Time Played/Donators
floating boards. Seven Developer Products are verified for this universe; Studio
purchases remain disabled and no live purchase/cloud/global proof is claimed.
245 geometry/120 private checks,69 source parse and17 exact source matches pass.
The current large lobby HUD remains the next refinement. Originals are archived.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Reference lobby and verified donation products]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Fire Water starters and paid Beast]].

## [2026-11-03] session | Free lobby wheel and timed match coin boosts
Free spin model/menu, Reaper/Sickles rewards and 15-minute 2x/3x match-coin boosts implemented. 101 pure/46 runtime checks; native +250 spin and controls observed. 8 exact source matches. Studio memory only; cloud/network/natural-duration validation remains open.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Lobby free spin and match coin boosts]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Free wheel mixed rewards and timed boosts]].

## [2026-11-03] session | Hands free waist sword; original actions preserved
Latest clarification supersedes the standing holding-pose attempt: sword rests at LEFT WAIST with hands free, then draws into ORIGINAL RIGHT HAND for existing actions. Removed/archived SwordIdle body module/clip; original ActionAnimation, AnimationConfig and PlayerService exactly restored. New SwordCarry cosmetic grip controller/config only; no body joints, gameplay/contact or animation IDs changed. 20 runtime checks and a real mouse tap pass; mode Hand/weight0 at windup and contact. 10 exact live/disk source matches. Native hands-free waist screenshot reviewed; user approval pending. Memory snapshot guarded/restored, QA cleaned and lobby/bot default restored; no publish/network/cloud certification.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Sword rests at left waist then draws]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Hands free waist sword at rest]].


## [2026-11-03] Staff tags and flag management

User requested dynamic Owner/Developer/Moderator nametags and owner-only country flag management in Admin/Roles. Country dropdown supports250 flags, Set, Auto and Hide. Cosmetics follow server roles, never grant access. Existing grants and flag overrides are server-lifetime. See docs/ROLE-NAMETAGS.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Role nametags and flag dropdown]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Staff tags follow existing roles]].


## Real isolated cloud profile verification — 3 November 2026
Two fresh actual single-client Studio sessions passed28 cloud reload checks, including a shutdown-only17coin delta, wins/copies/equipment/time/cooldowns/boosts/receipts and a new lease. Second shutdown read proves lock released.12 private routing checks pass,97 compile/four source matches. Default Studio memory-only mode restored; QA seeders gone. Production store/API setting/publish unchanged. Published-client rejoin and multi-server concurrency remain unverified; earlier blanket cloud-unverified notes are superseded only for this QA transport scope.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Real cloud profile save and reload verification]].


## [2026-11-03] Confirmed donation celebrations

User requested including the supplied TopDonators FX and provided500/1000/10000/20000 products. Installed six original templates,15 emitters, native scrolling11-product menu, client-local waiting-viewer renderer and confirmed-receipt cosmetic relay. Product selects the visual tier; actual CurrencySpent defines ledger/rank/sign amount. Existing receipt handler retained; durable at-most-once FxToken claim prevents replayed effects.144 private relay checks,10 engine cleanup,137 receipt regressions and120 lobby regressions pass;102 sources compile;8 match disk;98 original mesh/texture/sound ID comparisons pass. Actual Edit phase preview of crate/card/particles reviewed; card moved above canopy. Full live cinematics/audio/receipt/role-transition and production/cloud/network checks remain manual/unverified. Originals/backups intact, preview cleaned, camera/GUI flags restored. No Play/Stop/purchase/publish/API enable or extra clients. Last observed Edit. Evidence: docs/DONATION-CELEBRATIONS.md and exports/qa/donation-celebrations-evidence.json.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Confirmed donation celebrations]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Donation product tier and receipt amount]].


## [2026-11-03] Production donation mode and board columns

User accepted donation effects, requested clearing donation tests/returning to actual Robux and fixing all3 board overlaps, then removing the visible UIverse footer. StudioTestEnabled=false;21,500 volatile test donation total discarded, never restored or written to production. Unrelated temporary profile/roles/flags preserved with guards. All11 IDs/effects/real receipt path retained; Studio buttons disabled. All3 native SurfaceGuis now use fixed1000x1132 canvas,76px rows/8px gaps and bounded disjoint columns; duplicate currency icon and visible footer removed.71 geometry/config and93 rendered text-bound checks pass on30 isolated stress rows; clones cleared. Fresh Play has no test donor amounts, empty Top Donators, legitimate wins/time and11 disabled buttons.2 live/disk source matches. No production donor reset, real purchase, publish, API change or extra clients. See docs/PRODUCTION-DONATIONS-BOARD-LAYOUT.md and exports/qa/production-donations-board-layout-evidence.json.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Production donation mode and board columns]]


## [2026-11-03] Compact lobby and arena HUD

User retained purple/stud artwork and requested smaller edge controls, explicitly including the arena HUD. Existing native icons/faces and menu/soccer bindings preserved. Lobby has slim left navigation, top waiting card and bottom wallet/loadout. Arena has compact top score/timer, top-right team/mode and bottom style/possession/control/charge. Two PC procedural layouts pass with no failures/warnings;103 sources compile and18 bindings are unique. Actual one-client default practice and lobby return reviewed, all live text fits; four menu launches worked. Offscreen typography and yielded compact restoration checks passed. Mobile/gamepad remains deferred; bots are not network proof. No publication/API change/extra clients. Last observed running lobby. Evidence: docs/COMPACT-HUD-2026-11-03.md and exports/qa/compact-lobby/verification.json. Broader development remains paused.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Compact lobby and arena HUD]]


## [2026-11-03] Stud navigation and glass HUD

User superseded purple HUD fills: full-width native green/red/gold/blue stud rows, translucent glass WaitingCard/Loadout and arena cards, no-background wallet with selected local Coin_1_Sim icon and numeric balance. Actual local image imported and loaded.96 authored HUD descendants now use scale-only coordinates with card aspects. Both PC layouts pass,14 label bindings pass and broken-label probe rejected;103 sources compile,19 unique bindings. Native lobby/practice reviewed, Shop click worked, max balance fits, normal return/compact restoration passed.20 phone legibility failures retained; mobile/gamepad deferred. Final Studio Edit. Original archive backup intact; no publish/API setting changes/extra clients. Broader development remains paused. See docs/STUD-GLASS-HUD-2026-11-03.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Stud and glass HUD]]


## [2026-11-03] Studio cloud profiles explicitly enabled

User requested Studio cloud rather than memory-only progress. StudioQAStoreName is now BladeStrikersQA_StudioDevelopment_v1, stable across Play/Stop and separate from live BladeStrikersProfiles_v1. Automatic50k test-coin/all-sword memory grants do not run. Existing Backpack/menu footer shows STUDIO CLOUD, profile state and last successful save time.12 private routing checks and4 session-race cases pass. Real sessionA equipped Water through normal action; natural autosave succeeded. After Stop, uncached cloud read proved Water/0coins/118seconds and released lock. Fresh sessionB reloaded Water and saved time without seed/restore. Cloud remains enabled, latest observed mode Play. No production-profile access/API setting change/publication/extra clients. Earlier default-memory notes superseded; AGENTS/GDD updated. Evidence: docs/STUDIO-CLOUD-DEVELOPMENT.md and exports/qa/studio-cloud-development.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Persistent Studio cloud profiles]]


## [2026-11-03] NPC/Donate menu regression corrected

Cloud-status update accidentally wrote an older disk menu controller over the newer native one, removing Menus.Get/Active and VendorMenu handling; client nil-call errors confirmed Donate/FreeSpin failure. Restored exact pre-cloud native controller and merged only cloud status. Owned pages, previews, NPC Styles/Sell/Crates, Donate/FreeSpin modal integration restored.103 sources compile, final disk/live menu matches, native-source getter/vendor handlers restored. One-client restart had one menu GUI and no client errors when inspected. Actual E check remains pending: direct test reposition was rejected by movement guards; later session returned externally to Edit before valid positioning/test could run. No further restart. User manual check requested. Cloud test namespace remains enabled and prior data verification valid; Studio donation purchases remain disabled. Earlier “updated Backpack” assurance was incorrect for the overwritten controller and is superseded. See docs/NPC-PROMPT-RESTORE-2026-11-03.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Restore NPC and donation menu integration]]


## [2026-11-04] Breathing/style rarities

User selected reusing the old sword roll for styles after crate item reveal; requested rarity assignments first. Added Rarity to all15 styles, six ordered tier definitions/colors matching swords, and30 existing Backpack/Shop description labels. Common Fire/Water; Uncommon Beast/Thunder; Rare Mist/Insect/Butter; Epic Lightning/Ice/Blood/Sickles; Legendary MoonV1/Sound/Shockwave; Mythic MoonV2. Prototype cosmetic data. Exact deep comparison proved all previous prices/starters/VFX/facing/scales unchanged. Newest live native menu merged; older local variant not installed.108 sources compile,2 final source matches,6-tier native text-fit probes pass, disposable preview cleaned. No Play/Stop, grants, profile/cloud API calls or publish; Studio Edit. Roll costs/odds/duplicate policy/reward integration remain next. See docs/STYLE-RARITIES.md and exports/qa/style-rarities.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-04 - Breathing style rarities]]


## [2026-11-04] Style Master card rolls and saved duplicates

User corrected the initial physical-crate interpretation: reuse original Skin Crates card menu at Style Master NPC. Physical sword E/reveal and R/odds restored. Style Master uses original five card artworks/costs/rarity weights; icon reel and result use15 existing StyleIcons. Updated user tiers: Common Fire/Water; Uncommon Shockwave/Thunder; Rare Mist/Insect/Butter; Epic Beast/Ice/Blood/Sickles; Legendary Sound/Lightning; Mythic both moons. Duplicate styles keep positive StyleCopies, old ownership migrates to1, server-owned roll/grant/charge with bounded idempotent receipts and vendor session/range.50,063 private tests cover five sets/50k tickets/save-double reload;55 foundation and4 races pass;112 scripts compile. Native E at Style Master, inspect odds and insufficient200/250 rejection verified. Labeled visual-only MoonV1 reel/result reviewed using actual image; no grant. Independently observed real Training receipt2 awarded Thunder after free-spin+50; uncached development-cloud read and fresh real session reloaded Thunder1/0coins/receipt. No production access/artificial grant/publish/multi-client. Final Play ready, no QA helpers/timing overrides/client errors. See docs/STYLE-ROLL-REWARDS.md and exports/qa/style-roll.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-04 - Style Master card rolls and saved copies]]


## [2026-11-04] Style shop readability

User reported clipping/mismatched buttons/broken odds/extra dim. Existing shop refined: five complete cards in one row, imported Energy gold button for all purchases, bounded image positions,6 rarity totals and15 icon/name/rarity/percentage rows with scrolling. Removed full-screen dim Frame, retained blue shop shell. Native inspect shows Common65%/Fire32.5%/Mythic0.01%/MoonV1 0.005%; all odds text fits. Final image/button/cost bounds check passes5cards with0 clipping. Corrected inherited Options layouts/anchors and RelativeYY icon constraint after native review.115 project scripts compile; no price/odds/reward changes, purchases, uploads or production access. Wallet74499 preserved. Final one-client Play with menu open. Backup BeforeStyleShopRefinement20261104; evidence exports/qa/style-shop-refinement; docs/STYLE-SHOP-REFINEMENT.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-04 - Style shop gold buttons and readable odds]]


## Larger style cards — user preference
User rejected zoomed-out five-card row and accepted vertical scrolling. Three large cards per row with second row below; responsive cell height capped to fit viewport. Replaced oversized imported chance Roller with fitted icon and separate percentage. Native five-card audit:302x363 cells, full-card height fits, all5 percentage labels fit, no image/label overlap, no dim. Vertical scroll verified; odds/gold buttons retained, no reward/price/server changes. Backup BeforeLargeStyleCards20261104. See docs/STYLE-LARGE-CARDS.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-04 - Larger vertically scrolling style cards]]


## [2026-11-04] Shared menu art and no extra dim

User requested all-menu overlay removal/consistency/control checks. Backpack shared blue artwork now appears around live previews via cropped masks; extra black preview3D backdrop transparent (sky visible during isolated preview). Header/coin/balance/footer spaced apart; styled gold action faces retained. Native Modal/AdminDimmer/FreeSpin Shade and runtime reel dim layers transparent, click blockers remain. Native Swords/Styles/Daily/Settings/Admin/Donate/FreeSpin opened; closes/camera/stage cleanup, hints toggle/restoration and title/wallet/footer fits checked.115 scripts compile,5 exact-guarded source writes; no economy/permissions/cloud changes/purchases or publish. Not every Admin action/device tested. Backup BeforeAllMenuPolish20261104. Current one-client Play lobby, camera Custom, Backpack closed. See docs/ALL-MENU-POLISH.md; exports/qa/all-menu-polish.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-04 - Shared menu artwork and overlays]]


## [2026-11-04] Settings contents polished
User noted previous shared-menu pass left Settings plain. Added imported-art setting row with icon/description, goldON/grayOFF toggle, five key/action cards. Existing ToggleHints binding preserved, native toggle changed attribute then restoredON; textfits pass. Fixed inherited Fit image sizing to Stretch after native screenshot. Source compiled/readback; backup BeforeSettingsPolish20261104. No fake settings/economy/cloud/purchase changes. Final one-client Play Settings open. See docs/SETTINGS-POLISH.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-04 - Settings contents polish]]


## [2026-11-04] Saved personal settings

User selected personal hints, Music/SFX volume, Reduced Effects and Camera Shake. Existing Settings page now has5 real controls and preserved key guide. Server whitelists values and uses only OnServerEvent sender profile, no target/global edit; local SoundGroups/effect transparency/shake gate apply per viewer. Additive preferences save with profile.31 two-profile private isolation/reload checks,55 foundation regressions,117 compile pass. Native Music80→70→80/group levels verified; SFX90/group0.9 and disposable particle transparency1→0.25 verified. Real fresh Studio-cloud session reloaded all5 prefs/UI/audio, no seed. SFX temporarytest90 restored100 through normalUI; observed userMusic80/ReducedON preserved. No helpers, production access/publish/API changes/extra clients/reward grants. Intermediate uncached read unreachable, not lock-release proof. Current Play Settings open. See docs/PERSONAL-SETTINGS.md and exports/qa/personal-settings.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-04 - Saved personal player settings]]


# Personal match controls and defaults — 4 November 2026

Settings now allows personal keyboard/mouse rebinding for shot/pass, targeted pass, dribble/block/steal, dash and shift lock. Reserved movement, interaction and Roblox menu keys are rejected, as are duplicate bindings. HUD hints follow the saved keys. Remapping cancels an active charge safely.

Reset Controls restores LMB, RMB, F, Q and Shift while preserving audio and visual preferences. Reset All Settings restores all personal preferences and bindings; it does not reset progress, coins or inventory. The existing server Setting action validates and changes only the requesting player's profile. Existing Studio QA cloud transport is preserved.

Evidence: 27 private validation/isolation checks passed. Native Settings clicks changed Dash Q to G, reset it to Q while preserving Music 80 and ReducedEffects on, and Reset All restored defaults. Original preferences were restored after testing. A changed G binding survived stop/restart into a fresh one-client Studio session. All 121 active sources compiled with no errors. The latest live goal-celebration startup and banner changes were merged before guarded installation. Visual review showed the five gold key buttons and both resets fitting the existing scrolling settings guide.

Limits: no second-client or real-network test; keyboard/mouse only. Actual dash execution with a remapped key has not been playtested. No publishing.


# Fresh sword replacement and live previews — 4 November 2026

Replaced all 48 active SwordModels from the user's fresh Workspace.Swords import. Existing item IDs, all rarity assignments, crate costs/odds and owned copies remain unchanged; CommerceCatalog byte comparison passed. The retired active folder is removed from the runtime asset library and retained only in ServerStorage.BladeStrikersArchive.FreshSwordReplacement20261104.PreviousActiveSwordModels. FreshImportedOriginals holds the untouched new import. Workspace staging pack removed. Alignment changes only the complete clone's pose/physics, preserving the fresh authored hierarchy and effects.

504 authored ParticleEmitter/Beam/Trail instances retained. 14,690 comparisons passed for emitter properties, attachments and beam/trail endpoint references against the fresh originals. Removed runtime texture substitutions, forced LockedToPart and particle-rate reduction from sword preview/reveal paths. Static thumbnails retain effect instances; native particles render in the selected real 3D preview, not inside Roblox ViewportFrame thumbnails. Free Spin now has a live Reaper showcase beside its wheel. Actual crate reveal was exercised with a presentation-only Magma Destroyer result: visible fire/bats/glow, Continue cleanup succeeded; zero Magma ownership, coins 51,999 and commerce sequence 21 unchanged at that verification point. Later user purchases and equipment changes were preserved, not rolled back.

The old showcase moved the camera to a distant stage, exposing sky behind the transparent menu. Replaced it with a client-local camera-relative display. No CameraType, CameraSubject, camera CFrame or FOV writes remain in SwordShowcase. Geometry fit ignores invisible carriers and preserves orientation; 48 fit checks passed. The user's subsequent screenshot request adds the existing dark stud card image 135547426622548 only inside SwordViewport, on a local physical backplate behind the sword, keeping real particles visible. Live visual check: Infernal Judicator fire in front of matching stud artwork, lobby behind the menu, camera Custom. The original menu art, tabs and wallet remain unchanged. 122 active sources compiled with no errors before final restart.

Visible checks: backpack Iron Sword glow; Free Spin Reaper wisps; Magma Destroyer crate reveal; equipped Eclipsion fresh model with six enabled emitters; final backpack Infernal Judicator with stud background. Showcase source guarded against newest live versions before every write. ReducedEffects was turned off through the player's ordinary personal setting to permit visual checks; user's other settings and latest equipment preserved. One-client only. No publication or multiplayer evidence.

## Remaining imported-image limitation

Roblox ContentProvider failed two original image references even in the fresh import: 14390491754 smoke (four emitters across Candy_Cane_Scythe and Garden_Scythe) and 112418500538896 galaxy (three emitters across Eclipsion, Gold_Resistance and Blazefury). Other textures loaded. The user has no replacement IDs. No substitute texture is silently applied. Those seven layers cannot be visually verified as complete until accessible matching images or permissions exist. The fresh-model installation and requested preview background are verified; the overall sword-VFX goal remains active because these imported layers are unresolved. Stone_Dagger has zero authored effects in the fresh source; no new effect invented.

Capture IDs: fresh-backpack-loaded; spin-preview-camera-fixed; fresh-magma-crate-reveal; backpack-preserved-lobby-camera; backpack-stud-preview-background.


## Follow-up audit — 4 November 2026

Rechecked both original image IDs through ContentProvider in the current fresh Play session; both still fail. Corrected SwordShowcase placement to include the camera rotation, not just its position, so the upright sword stays facing the UI when the lobby camera turns. Guarded the live baseline and compiled the proposed source before restart. A native Backpack opening, four camera yaw views and post-test restoration passed with camera Custom and positive restored depth 4.8969; the final visual capture shows Voidbane Sword aura in front of the stud background with lobby surroundings intact. Native close/reopen was used for this check because destroying an artificial helper that opens a showcase can terminate its callback and invalidate that presentation test. No gameplay, inventory, rarity or currency changes made. Capture: native-sword-four-view-restored. Two imported textures remain the same external blocker; no replacement IDs available from the user.


## Resolved — approved same-pack image repairs

The user explicitly selected 'Use the matching textures from the same pack'. Repaired exactly seven active ParticleEmitter.Texture references: four missing smoke layers now use 12915044353 (working 4x4 smoke already in the fresh Candy Cane Scythe), and three missing galaxy layers use 15048949714 (working 4x4 swirl already in the fresh Christmas Tree Sword). BSOriginalTexture records the original image on each repaired active emitter. FreshImportedOriginals remains untouched. No changes to flipbook layout, timing, rates, sizes, colours, attachments, item IDs, rarities, prices or odds. CommerceCatalog remains byte-identical to the captured baseline.

Final verification against the fresh originals: 48 models, 504 effects, 14,690 checks, zero unexpected differences and exactly seven approved texture exceptions. Actual emitter-instance ContentProvider requests: 504 successful, zero failed. Asset ID string-only preload probes produced misleading failures and are excluded from acceptance evidence; instance preload is used, consistent with Roblox ContentProvider documentation (https://create.roblox.com/docs/reference/engine/classes/ContentProvider).

Native Backpack visual: Eclipsion's replacement swirl, gold sparks and full blade visible against matching stud artwork; camera remains Custom with lobby around the menu. Candy Cane Scythe actual crate reveal: replacement smoke enabled and visible with its other original effects, then Continue cleanup passed. Presentation-only test preserved coins 33,999, commerce sequence 24 and Candy Cane ownership zero. Final Free Spin visual: live Reaper and white wisps beside the wheel, lobby camera retained. Closing clears local stages and temporary QA script. The user's current equipped sword and all progression remain unchanged by these final presentation tests.

Captures: approved-galaxy-eclipsion-backpack; approved-smoke-candy-crate-reveal; final-fresh-spin-live-effects. Evidence: exports/qa/fresh-swords/approved-image-repairs.json. The earlier imported-image blocker is resolved by the explicit user-approved replacements. All required fresh replacement and display paths are verified. No place publication or multiplayer claim.


# Admin lobby bots — 5 November 2026

The user explicitly requested admin-spawned lobby bots that count toward player slots, vote for the arena and play like players. This is a new exception to the earlier practice-only rule; ordinary practice bots still stay outside the lobby pool.

Admin > Lobby Bots includes Add One, Fill 3v3, Fill 5v5 and Remove Bots. Fill counts connected humans and spawns the remaining avatars gradually (maximum nine, one per 0.4 seconds). The roster lists randomized names, teams, map votes and equipped skills. All existing admin pages/art remain. Owner, Developer and Tester can use this tab; Moderator and unassigned accounts cannot. Commands are validated server-side. Spawn changes are restricted to the lobby/voting/free-practice periods; removal can cancel a bot match.

Server-registered lobby actors join the existing Waiting -> Voting -> random team selection -> Kickoff -> timed match/overtime -> Results lifecycle. Every bot casts one map vote through Match:VoteMap and participates in the ordinary tally. Fill 3v3/5v5 bots prefer the requested format while map choices are randomized. A bot can wait if the voted format has fewer slots than the roster. Real connections are still separate: State.Humans counts Roblox Players, LobbyBots counts server actors, State.Players counts eligible match actors. These are NPCs, not fabricated Roblox Player instances. They do not appear as connections in Roblox's native player list.

Bots share the existing ball control, targeted passing, shooting, dash, jump, animations and per-style effects. Each has one real skill and normal server cooldowns; tactical checks determine use. Registrations permit only server-created bot actors to use skills; no bot cloud profile is created. Avatar bodies use the existing available player avatar template; lobby shirts are neutral, then switch red/blue with their team. Names are randomized from a bounded safe name pool with unique suffixes; no AI Striker labels.

Bot-filled rounds give no saved wins or currency to any participant. The original human-only reward path is preserved. Admin permission denial, forged bot rejection and reward suppression passed actual running-server checks. Ordinary practice remains Studio-only. No additional clients launched, no publish, no claim of real-network concurrency. Runtime/physics/AI numbers remain prototype tuning.

Evidence: 198 initial private policy/roster assertions and 134 active source compilations passed. One-client 3v3 with five lobby bots voted among map choices, selected Duality, entered a full six-actor match and scored goals. One-client 5v5 with nine bots plus one human produced two teams of five; Caldera won the vote with three votes. Observed 5v5 action counts: eight bots used skills, eight dashed, eight jumped, five controlled the ball, five swung/shot, and three made targeted passes. All nine had different randomized names matching Humanoid.DisplayName. The final server-source manifest matched all ten modified existing files to disk. Existing archive and VFX originals were preserved.

Paths: src/Shared/LobbyBotConfig.luau and LobbyBotRules.luau; existing MatchService, PracticeBots, PlayerService, BallService, SkillService, ProgressionService, AdminConsole, AdminPermissions, Game and AdminPanel. Native UI adapter tools/install_lobby_bots_ui.luau. Evidence exports/qa/lobby-bots/evidence.json and source-manifest.json. Original sources and admin GUI are backed up in ServerStorage.BladeStrikersArchive.LobbyBots20261105.


## Final verification after resuming

239 private assertions passed, covering vote eligibility, randomized team balance, waiting actors, timed Results cleanup, next-round voting, and the actual reward function preserving human-only rewards while excluding bot rounds. All 134 active sources compiled. The final ten changed existing modules matched live Edit sources with no mismatch. The running one-client bot simulation progressed through multiple rounds; observer recorded a 5v5 Red victory 7–6 with BotMatch true, 10,649 coins and zero wins unchanged from its earlier observation. No claim of a specific initial-round duration from that observer. Native Remove Bots returned Phase Waiting, Players 1, Bots 0 and destroyed the bot container. Temporary observer removed. Studio was returned to Edit for final source checks; no bots or test helpers left in the editable game. No multiple-client/network test or publishing.


# Stud finish across all arenas — 5 November 2026

Used the user's existing MaterialService.Studs Plastic MaterialVariant (color 10509831729, normal 10509831753, tile size 1), without operating the Resurface plugin or adding individual texture faces. ArenaStudFinish applies it after theme lighting, pitch changes, scenery cloning and surroundings generation. Scope: pitch, stands, themed scenery/surroundings, nature, island solids, shoreline, pillars, floodlight structures, banners and scoreboard structures. Lobby, vendors, character assets and ball models are outside the scope. Glass, water/Sea, neon and nearly invisible carriers retain their material behavior. Existing colors, markings, geometry, collisions and effects remain. Collidable parts converted from non-Plastic materials retain their previous CurrentPhysicalProperties as explicit CustomPhysicalProperties so material styling cannot change friction/density. Original material/variant/custom-physics-presence attributes are recorded on each affected part. ArenaThemeService baseline is backed up in ServerStorage.BladeStrikersArchive.ArenaStudFinish20261105.

Actual Edit theme-cycle verification passed all six: Classic 1159, Frost 1191, Wisteria 1239, Caldera 1142, Candy 1479, Duality 1718 studded parts, with zero eligible unstyled parts in pitch, active scenery, surroundings and stands. Both changed/new modules compile. Visual screenshots reviewed Classic stadium and Caldera detail; studs visible, pitch markings readable, colors/effects preserved. No gameplay changed, no Play restart or publication. Classic restored after checks. No multi-client test needed for this appearance change.

Files: src/Server/ArenaStudFinish.luau; src/Server/ArenaThemeService.luau. Capture IDs: stud-grand-stadium; stud-caldera-detail.


# Completed bot-match rewards — 5 November 2026

The user explicitly requested coins from bot-filled matches as long as one or more real players participate. Removed the RoundHasLobbyBots reward exclusion from the newest live ProgressionService. Completed lobby bot matches now use the same ProfileService.Reward and cloud profile/autosave path as human-only matches: 100 completion coins plus 50 win bonus, existing boost multiplier, and normal win credit. Only connected real players selected in Match.Members are rewarded. Bots have no profiles; bot-only rosters, waiting spectators, cancelled matches and free/timed practice receive no reward. Existing receipt deduplication remains unchanged. The lobby admin note and spawn feedback now state the correct policy. AGENTS.md supersedes the earlier suppression rule; the UI adapter, source preparation script and regression expectations are updated.

Verification: exact newly installed ProgressionService.AwardRound and real ProgressionRules.Reward executed with private actor/profile data inside a disposable running-server Script. Ten checks passed: lone human win 150 and one win; lone human loss 100; duplicate blocked; zero-human/bot roster blocked; spectator, practice and cancellation excluded. Real wallet unchanged; this is not a new real cloud save/rejoin test. Both changed modules compiled during guarded installation, newest live baselines backed up under ServerStorage.BladeStrikersArchive.BotMatchRewards20261105. One-client session restarted; QA helper removed. No publication.


## [2026-11-05] Arena Elite team uniforms

User chose concept3 and authorized wearable red/blue Arena Elite kits. Four authored classic clothing Image textures uploaded after explicit folder approval; all completed and moderation approved. Server roster applies team shirts/pants to humans and bots, keeps original clothes for lobby restoration, handles team swaps, respawns and late appearance loading. Original live modules guarded/backed up under ArenaEliteUniforms20261105. 149 active source compiles,20 private Instance checks and30 actual one-client runtime assertions passed. All4 image IDs preload Success; red/blue front/back mannequins and real player practice visuals reviewed. Final one-client free practice with2 default bots; QA helpers removed. No economy/profile grant, multi-client test or place publication. See docs/ARENA-ELITE-UNIFORMS.md and exports/qa/arena-elite/verification.json.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-05 - Arena Elite uniforms]]


## [2026-11-05] Spin sword preview

Free spin featured sword panel repaired with fitted stud background, inset correction and caption. Native effects retained; odds toggle and close cleanup verified in one client. No reward claims or place publishing. See docs/SPIN-SWORD-PREVIEW.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-05 - Spin sword preview]]


## [2026-11-06] Sound effects and music

Implemented requested roblox-sfx workflow: all23 sound roles measured/loaded, full-length lobby and arena music, crowd, spatial gameplay/style/skill cues, match/results/UI/reward/roll audio. Personal local Music/SFX settings respected.20 one-shots play/advance; actual bot practice and phase/mute checks passed, no inventory change in unrewarded tests. Own helpers removed, current Play preserved, no upload/multi-client or publish. Subjective listening/mix review remains user-facing. See docs/AUDIO-FOUNDATION.md and assets/audio/manifest.json for credits/evidence.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-06 - Sound effects and music]]


## [2026-11-06] New Sound slash

Installed user-imported New soundstyle slash as Sound Strike only.15 authored emitters on normalized carrier; source/archive originals preserved. Pack-preview delay2.1s normalized0 in runtime copy.300 property checks,15 texture preload successes, real Effects.Play runtime frontZ-2 and cleanup passed. Sound .3 x1.35 and yaw180 preserved; texture facing awaits human review. Native mouse-click proof unavailable because existing missing BladeStrikersCrateOdds stalls main controller. No GUI/gameplay/profile changes, multiple clients or publishing. See docs/NEW-SOUND-SLASH.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-06 - New Sound slash]]


## [2026-11-06] Sound audio and Shockwave size

User approved new Sound slash visuals. Replaced its electric audio family with measured .685s ProSoundEffects metallic sword resonance9119742466; Lightning/Thunder unchanged. Requested Shockwave80% original size: base .35 times slash-only2.285714=.8; dash/control size unchanged, verified actual runtime model scale .8. Sound playback loads/advances. All3 sources compile and newest baseline guarded/backed up. One-client restarted, helper removed; no gameplay/profile grants or publishing. See docs/SOUND-AUDIO-SHOCKWAVE-SIZE.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-06 - Sound audio and Shockwave size]]


## [2026-11-06] Admin inventory and progress reset

Added owner-only sword/style grants in Economy with user-requested no-typing dropdowns,48 swords/15 styles and1–100 copies. Added Data/Reset tab for a single connected lobby player, server review, exact username and expiring target/session-bound confirmation. Reset gameplay progress, preserve settings/admin roles and retry metadata. Existing session lock/save transport, bounded durable idempotence, source/GUI backups.50 private assertions and actual isolated QA-cloud grant/reset/reload proof passed; temporary test key removed, no real player data reset.157 source compiles plus final controller compile. Native invalid-target grants and non-mutating reset preview verified. Final dropdown fitting review inconclusive due user concurrently navigating; user requested to do own testing, so stopped Studio interaction and left Play. No publishing. See docs/ADMIN-INVENTORY-AND-RESET.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-06 - Admin inventory and progress reset]]


## [2026-11-06] Wipe reason and automatic kick

Added required3–160-character wipe reason and selected-player kick after confirmed save. Server filters reason for broadcast before receipt/published data/kick message, retains moderator identity, revalidates after filter yield. Failed filtering/saving does not kick; durable retry preserves original reason/new progress and avoids duplicate kick. Exact username/expiry/Owner-only policy remains. Four changed sources compiled,29 private stub checks passed; no real-player wipe/kick by agent. User explicitly confirmed working on their end. GDD/docs updated, no publishing. See docs/ADMIN-WIPE-REASON-AND-KICK.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-06 - Wipe reason and automatic kick]]


## [2026-11-06] Generated map votes and match awards

Three unique server-offered map choices, existing-menu artwork, winning/losing-team MVP/Top Scorer/Best Assist and stacked extra coins installed. Current1000completion+500win preserved; configurable winning bonuses500/250/300 and losing250/125/150. Server goal/pass/steal stats and atomic existing reward receipt/cap; no bot/spectator/practice/cancel payouts. User rejected rendered map thumbnails: six generated1536x1024 map images reference actual stadium geometry/landmarks. Uploaded, granted Universe10773764003 Use after user enabled scope, all six ImageLabel.IsLoaded true and two Edit screenshot reviews confirmed. Runtime3D miniatures archived.45pure+22private integration checks,160active compiles; no real profile mutation, Play launch or experience publish. Studio left Edit for user testing. See docs/MATCH-VOTE-AND-AWARDS.md and assets/maps/vote-images/manifest.json.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-06 - Generated map votes and match awards]]


## [2026-11-06] Swing aiming guide

Local dotted aiming forecast and endpoint triangle added for charged swings/target passes, brief follow-through. Uses server aim/power/shot tunables; no remote or ball writes.18 pooled dots (10reduced),20Hz and obstacle stops. Approximate initial path, not final landing/interception promise.13pure checks,163active compiles; Edit probe verified visible guide, endpoint, follow-through and cancel/noncollision. Native movement test remains with user, Studio left Edit. No real profiles, multi-client launch or publish. See docs/SWING-AIM-GUIDE.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-06 - Swing aiming guide]]


## [2026-11-06] Cursor curved shots

User approved physical ball and guide curvature toward mouse cursor. Release locks bounded aim; server alone turns physical velocity with shared preview math. No added speed, target pass/automatic receive and legacy bot shots preserved. Curves stop on ownership/new shot/skill/reset/wall/boundary.21private rule/contact checks,166active compiles and fixed-target Edit visual review. Native moving shot test left to user; no Play, profiles or publishing. See docs/CURSOR-CURVE-SHOTS.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-06 - Cursor curved shots]]


Final session update: user started Play during optional verifier repeat; Edit unavailable, session left running. Earlier21 private passes/166compiles remain evidence. No agent Play launch.


## [2026-11-06] Straight shift-lock and curve alignment

User approved installation after stopping testing. Shift-lock sends explicit straight mode and guide uses character facing, eliminating offset-camera bend. Free-cursor curves retain release aim/facing. PreSimulation midpoint turn and1/120s forecast improve timing agreement; floor repair preserves curvature/pass intent, wall/ceiling cancels.33private checks,170active compiles. Planar arc errors are isolated math evidence, not native landing/network proof. User native test pending, Studio Edit, no agent Play launch/profiles/publish. See docs/STRAIGHT-CURVE-ALIGNMENT.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-06 - Straight shift-lock and curve alignment]]


## [2026-11-07] Ball visibility and Frost readability

Existing outline upgraded to persistent gold AlwaysOnTop/dark fill plus thin tracking ring following loose/dribbled ball without physics changes. Frost brightness/contrast/bloom/specular/glare/reflections and ice palette reduced; seven other theme records unchanged.47private skin/theme checks, collider properties retained, active compile evidence recorded. Classic Edit screenshot reviewed; user native Frost/VFX testing pending. No agent Play launch, profiles or publish. See docs/BALL-VISIBILITY-FROST.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-07 - Ball visibility and Frost readability]]


## [2026-11-07] Public private practice

Public Practice Coach installed beside entrance/bench. Existing stud Practice menu reused without admin controls; six pictured arenas, own ball/room, two optional stationary return-pass partners, normal match selection handoff and no practice rewards.63 isolated Edit checks passed;176 active scripts compile. Editor menu/NPC review completed. User will test native gameplay; real-player privacy/network/performance remain unverified. See docs/PUBLIC-PRIVATE-PRACTICE.md. Highlight-only ball and green/gold/red hold colors now permanently installed in Edit.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-07 - Public private practice]]


## [2026-11-07] Practice Coach prompt repair

Practice Coach E prompt repaired: explicit Default/Enabled/AlwaysShow, camera line-of-sight disabled so the rig cannot obscure its own root. Server distance and world obstruction checks retained. Builder now configures existing coach as well as newly cloned coach. Latest live Builder matched disk before edit; source compiled, fresh-module Edit check confirmed existing-coach reuse and prompt E/range14/enabled/default/no camera LOS. Native prompt visibility remains for user review; Studio stayed Edit, no Play or publish.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-07 - Practice Coach prompt repair]]
