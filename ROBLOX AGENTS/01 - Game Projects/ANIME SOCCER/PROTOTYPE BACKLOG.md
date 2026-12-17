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













# Prototype backlog













Current implementation: [[01 - Game Projects/ANIME SOCCER/PROTOTYPE IMPLEMENTATION]]. Verification: [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-30 - Playable prototype larger stadium and animated running]].













- [ ] Real six-client 3v3 and ten-client 5v5 playtests, including surplus waiting and late arrivals.






- [ ] Latency tests for simultaneous F claims, knock-loose challenges, shots and goal boundaries.






- [ ] Tune 300 x 176 pitch, 32-speed running, dash and shot travel with players.






- [ ] Lower-end device profiling with the full VFX source library and stadium.






- [ ] Final sword grip, body strike/dash animation and action-to-effect placement polish.






- [ ] Verify R6 fallback and multi-client run-animation replication.






- [ ] Confirm Studio cloud save; release remains unauthorized.






- [ ] Later milestone: style economy, sword rarity/odds/prices, server-owned crates and persistent inventory.











## [2026-10-30] Testing approach update





Prototype **0.1.3** adds one-client AI practice: 2 default bots, 5 or off selectable. 49 match, 26 ball and 9 live bot lifecycle checks passed; 13 sources matched/compiled. **No further multi-client launches on this PC**, per the user after lag. Real client networking remains unverified. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-30 - Lightweight AI practice bots and gameplay fixes]] · [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Use practice bots after local client test lag]].





Use bot practice for tactics, animations, action timing and balance. Do not relaunch multiple local clients on this PC. Schedule actual multi-user verification later on suitable hardware/devices; it is not completed by bots.









## [2026-10-30] session | Sword charge hold refinement




R15 held charge now uses a coiled eight-joint upper-body pose with breathing, smooth entry/recovery and an outgoing blend into the soccer swing. **22 live one-client checks**, 24 export-pose matches and two compiled/exact source matches passed. Runtime requires no uploaded ID; exportable BladeStriker_SwingHold is saved in the place. No place-save/publish claim; other-client visibility and human visual approval remain open. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-30 - Sword charge hold refinement]].












## [2026-10-31] session | Uploaded animations and core-loop verification



Permanent run **120898143155843** and swing **99983066858791** installed; hold **106147365412395** recorded while the verified gameplay FK sampler is retained. **70 one-client assertions + 17 controlled timing assertions passed** with the uploaded IDs; 20 sources compile/match after normalizing only line endings/trailing whitespace. The preceding same-day pass closed actual focus-loss cancellation and rendered clock/HUD gaps (171 controlled + 85 runtime assertions). Initial failed/inconclusive attempts remain in evidence. Studio Edit, no fixtures, no multi-client test or native UI action in the upload pass. **Cloud save/reopen, real-player transport, human feel/effect review and profiling remain open.** This supersedes earlier pending-ID/focus/clock-render claims at this stated single-client scope. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-31 - Uploaded animations and core loop verification]].









## [2026-10-31] session | Per-style slash facing and bounded profile


Slash placement now uses per-style yaw: **Fire/Water 180 degrees, Beast zero**. User confirmed "Yes, Beast looks correct" after the Beast-specific adjustment. **76 isolated geometry/actual-clone assertions passed; 20 sources compile/match**, no fixtures remain in Edit. The preceding 180-second sample cleared transient effects after recovery but actual bots peaked at five and focus/inputs changed; no controlled performance claim. Every future breathing/style must get its own facing check. Cloud save, real networking, full visual review and long-session/device tests remain open. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-31 - Per-style slash facing and bounded practice profile]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-31 - Verify slash facing separately for every style]].






## [2026-10-31] session | Visible starter effects and save follow-up

Ctrl+S dispatched successfully; Studio tab returned to plain Blade Strikers. Independent cloud reopen remains unverified. **Nine staged early/mid/late captures reviewed**, showing all nine starter style/action combinations on light/dark surfaces: visible bursts and fading tails, no persistent late particle cloud. This closes the blank-capture limitation at staged-template scope; moving/crowded gameplay review remains open. All 20 sources compile and exactly match the slash checkpoint; preview fixtures removed, Edit retained, no extra clients or publish. User cannot arrange real-client testers yet and requests continued local checks. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-31 - Visible starter effects and save follow-up]].



## [2026-10-31] session | Running slash, pursuit and authored dash
User gameplay feedback implemented: **0.10 s server contact window**, **27 carrier / 32 ordinary speed**, authored **0.36 s R15 dash**, per-style direction-aligned dash VFX with neutral fallback. Original swing/hold/run preserved. **171 regressions, eight new contact/speed checks and 22 live dash checks passed**; final timing 17 rerun and 70 export poses match (max coefficient error 1.788e-7). All 21 sources compile; seven changed/new sources match disk. Numbers remain prototype tuning awaiting feel feedback. No publish/multi-client launch; latest cloud save/reopen not yet verified. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-31 - Running slash pursuit and authored dash]].

## Private UIverse admin panel — 2 November 2026
Completed: owner-only editable UIverse admin panel with Practice, Pass Test, AI/Arena and Leave. Proposed only: practice-ball reset, read-only diagnostics, isolated animation/VFX preview, bounded action history. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Private UIverse admin panel]].

## Delegated admin roles and restored tabs — 2 November 2026
Completed: owner-delegated role matrix and nine editable admin tabs with local asset previews and read-only views. Permanent/cross-server grants and real delegated-account tests remain future work; no new implementation authorization is inferred.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Delegated admin roles and restored tabs]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-02 - Owner-delegated admin tab permissions]].

## Actual sword rolls and avatar style slashes — 2 November 2026
Actual sword models and names on visible reel cards; named local-avatar repeating slash/effects in owned Styles and style shop. Four changed sources parsed in Edit and exactly matched; native previews/replayed existing reward reviewed. No purchase/grant from replay, no exhaustive all-asset/device/network test or publish/cloud claim. Concurrent editor paused on user confirmation; guarded temporary Studio continuity retained both purchase snapshots, with later live changes left intact. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Actual sword rolls and avatar style slashes]].

## Live sword VFX in crate rolls — 2 November 2026
Live highlighted-sword VFX preview above the roll, using original particles/beams and one active native model. Static reel mesh/name cards and final reward effects retained. Two Edit parses/exact source matches, native roll and held Azure visual review, and stage/camera cleanup verified with one client. No purchase/grant/profile writes or publish; no all-sword/device/network/performance claim. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Live sword VFX in crate rolls]].

## Reel delay and duplicate display fix — 2 November 2026
Removed the separate stale top sword preview. Geometry/texture warmup before opening and four-card lookahead prepare actual reel models; final reward VFX retained. Two Edit parses/exact source matches, native four-visible/four-ready cards and cleanup confirmed. Replay changed no inventory: 48,000 temporary coins and sequence4 preserved. No zero-network-delay, full-device, multi-client/performance or publish/cloud claim. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Reel delay and duplicate display fix]].

## [2026-11-02] session | Original effects inside roll cards
Original sword particles/beams now render inside moving native reel-card windows; separate top display stays removed. Nearby model pooling, overscan, texture preloading and per-frame world placement are implemented. Three Edit parses/exact source matches, native visual review, final replay Skip/Continue and camera cleanup pass. No purchase/grant; exact Studio-memory inventory preserved at39,000 coins/sequence6. Frame performance remains OPEN: quiet pre-refinement roll mean70.33ms versus separate lobby66.64ms; no sustained smoothness or controlled benchmark claim. Final opening-warmup refinement visually tested. All-sword/device/network/cloud checks remain unverified; no publish.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Original effects inside roll cards]].

## [2026-11-02] session | Slash follows moving character
Slash carriers, emitted particles and nine front accents now follow the visible actor through horizontal/vertical motion and turns. Only Effects.luau changed; per-style yaw/scale, soccer contact and physics remain intact.15-style one-client dummy fixture passes812 checks/450 movement observations, including death/removal/expiry and static Control/preview regressions. Edit parse and guarded source match verified. Native frozen visual review remains PENDING: preview helper first encountered a Source capability error, corrected through plugin staging, then Studio was stopped externally before capture. No full visual/input/network/FPS claim, profile restore or publish. Studio remains Edit; runtime helpers discarded by Stop.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Slash follows moving character]].

## [2026-11-02] session | Moving slash final retry evidence
Final visual retry: user confirmed leaving controls alone; one-client preview helper timed cleanup completed (stage gone, Custom camera), but Studio screenshot stalled/cancelled. A preview camera-culling correction was prepared, not tested. Native computer-use fallback found Studio externally back in Edit with UI editing visible; no further restart. Final Effects source still parses/matches and no QA stage/scripts persist.812 engine checks remain passed; visual/human-input review pending. No slash visual approval or networking/FPS claim.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Slash follows moving character]].

## [2026-11-03] session | Reference lobby, donation products and starter refinement
Reference lobby, seven receipt-backed donation products and Fire/Water-only starters implemented. Beast1500 coins.245 geometry/120 private checks,69 parse/17 exact matches; native UI/ambient evidence. Studio-only memory preserved; no live charge/cloud/network/FPS or publish proof. HUD refinement next.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Reference lobby and verified donation products]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Fire Water starters and paid Beast]].

## [2026-11-03] session | Free lobby wheel and timed match coin boosts
Free spin model/menu, Reaper/Sickles rewards and 15-minute 2x/3x match-coin boosts implemented. 101 pure/46 runtime checks; native +250 spin and controls observed. 8 exact source matches. Studio memory only; cloud/network/natural-duration validation remains open.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Lobby free spin and match coin boosts]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Free wheel mixed rewards and timed boosts]].


## [2026-11-03] Donation Studio test handoff

Studio donation test mode is installed with a volatile ledger, actual API button prices and explicit simulated labels.93 private receipt checks and120 existing lobby regressions pass;97 sources compile and3 source strings match. No native purchase was completed: Studio stopped during the attempt and user chose to test manually. Test confirmation, receipt delivery, cancel/repeat and board update await user. Production durable path unchanged; no cloud/charge/publish proof or API enable. Current memory inventory, Developer grant and JP override preserved across the controlled restart. Last observed mode Edit; Play/Stop handed to user. See docs/DONATION-STUDIO-TEST.md.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Donation Studio test handoff]]


## [2026-11-03] Confirmed donation celebrations

User requested including the supplied TopDonators FX and provided500/1000/10000/20000 products. Installed six original templates,15 emitters, native scrolling11-product menu, client-local waiting-viewer renderer and confirmed-receipt cosmetic relay. Product selects the visual tier; actual CurrencySpent defines ledger/rank/sign amount. Existing receipt handler retained; durable at-most-once FxToken claim prevents replayed effects.144 private relay checks,10 engine cleanup,137 receipt regressions and120 lobby regressions pass;102 sources compile;8 match disk;98 original mesh/texture/sound ID comparisons pass. Actual Edit phase preview of crate/card/particles reviewed; card moved above canopy. Full live cinematics/audio/receipt/role-transition and production/cloud/network checks remain manual/unverified. Originals/backups intact, preview cleaned, camera/GUI flags restored. No Play/Stop/purchase/publish/API enable or extra clients. Last observed Edit. Evidence: docs/DONATION-CELEBRATIONS.md and exports/qa/donation-celebrations-evidence.json.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Confirmed donation celebrations]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Donation product tier and receipt amount]].


## [2026-11-03] Native zero receipt and Blimp repair

User native test receipts reported CurrencySpent0; earlier positive fixtures missed this and the FX guard skipped them. Added explicit Studio-only simulated amount preparation, preserving raw zero and live/nonzero amounts.135 actual-handler private checks pass. User then completed native test purchases: seven normalized/claimed receipts totaling32,006 and visible20,000 Starfall. A separate inner/outer root-name collision blocked Blimp; fixed and reviewed its real client flight via a visual-only message. User authorized one restart; temporary profile, role/flag state and all seven donation-test receipts restored with guards. Later native tests reached43,507, matching menu and donor board; camera Custom and helpers removed. Four changed sources match disk. No real payment/production donation persistence, publish, extra clients or API setting change. Prior isolated cloud-profile verification by another chat was preserved, not reused as donation proof. See docs/DONATION-ZERO-STUDIO-RECEIPTS.md and exports/qa/donation-zero-receipt-evidence.json.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Native zero donation receipts and Blimp repair]]


## [2026-11-03] Production donation mode and board columns

User accepted donation effects, requested clearing donation tests/returning to actual Robux and fixing all3 board overlaps, then removing the visible UIverse footer. StudioTestEnabled=false;21,500 volatile test donation total discarded, never restored or written to production. Unrelated temporary profile/roles/flags preserved with guards. All11 IDs/effects/real receipt path retained; Studio buttons disabled. All3 native SurfaceGuis now use fixed1000x1132 canvas,76px rows/8px gaps and bounded disjoint columns; duplicate currency icon and visible footer removed.71 geometry/config and93 rendered text-bound checks pass on30 isolated stress rows; clones cleared. Fresh Play has no test donor amounts, empty Top Donators, legitimate wins/time and11 disabled buttons.2 live/disk source matches. No production donor reset, real purchase, publish, API change or extra clients. See docs/PRODUCTION-DONATIONS-BOARD-LAYOUT.md and exports/qa/production-donations-board-layout-evidence.json.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Production donation mode and board columns]]


## [2026-11-04] Skill repairs after visual feedback

Six reported defects repaired and scoped local checks passed. Human review of feel/facing, PC performance and real network behavior remains open. The initial implementation passes did not establish visual acceptance. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-04 - Skill repairs]]


## [2026-11-04] Latest upright beam and Frost Barrier

Installed reference corrections; user chose personal testing. Final native wall/shot rebound, layered moving VFX/fade, PC performance and network review remain open. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-04 - Upright beam and Frost Barrier]]


## [2026-11-04] Tengen per-part VFX review

User still sees one Tengen slash and requested another owned-asset search, then identified the multiple carrier parts. Read-only inspection found4slash parts/28emitters; slash1/2/4 contain9 named arc emitters while slash3 supplies lines/wind/shards/specs. Arc rotations all85degrees and attachment points lie within about1stud despite8.6–9.5stud arc sizes. The runtime FacingCamera override flattens carrier tilts0/+21.224/−33.511degrees, so layer counts do not establish separate visible cuts. Compared native-angle/upright/staggered/projected previews and Resounding19, Performance181 and finisher57 alternatives. Full alternatives read as impact/explosion effects in inspected phases; Performance has a delayed1.9–4.6second timeline, so early blank frames were not classified as failure. Recommend retaining the gold Tengen artwork and correcting per-part composition/timing, then reviewing moving-client readability. Preview variants did not establish a finished multi-slash fix. No live skill/source replacement or gameplay action. Temporary stages/helpers/camera overrides removed; user Edit mode retained and original3839 VFX descendants unchanged. Evidence docs/TENGEN-VFX-REVIEW.md and exports/qa/tengen-vfx-review-20261104.json. Visible single-slash issue remains open; no claim of native/multiplayer/performance verification.

[[01 - Game Projects/ANIME SOCCER/VFX AND ASSET CATALOG]]


## [2026-11-04] Tengen compact reference correction

User rejected spread-out crescents and clarified compact nested gold arcs around a straight central streak. Discarded the custom-offset/SurfaceGui prototype before live installation. Installed only SkillEffects in place98732023665160: native VelocityPerpendicular planes, authored carrier rotations, stable0.5 arc speed,0.48second arc lifetime and no Tengen visual180yaw. Original central streak100/sec retained within existing180/sec continuous budget; full28layers/9arc emitters/9parts remain native. FX.Step extracted for controlled-clock checks. Moving0.6second Edit preview shows compact native arcs and thin streak. Position, four cardinal directions, cosmetic continuation after Hit,50% fade at2.7seconds, expiry at3seconds and wall cleanup pass. Compile and installed/disk source equality pass. Original3839 VFX descendants preserved. Backup BeforeTengenReferenceFix20261104 and disk tengen-part-rendering-live-20261104.json. No server/gameplay/animation/assetID/economy/profile changes; no Play/Stop, multiclient, publishing or save. Temporary helpers removed and saved camera restored; Studio left Edit. Human actual-play visual approval, network and performance remain unverified. Unavailable external lint/build tools not claimed. Current evidence docs/TENGEN-REFERENCE-FIX.md and exports/qa/tengen-reference-fix-20261104.json supersedes the earlier separated-cut recommendation; do not infer user approval from layer counts or these previews.

[[01 - Game Projects/ANIME SOCCER/VFX AND ASSET CATALOG]]

## [2026-11-04] Faster Tengen travel

User requested faster Tengen travel. Installed shared Config Speed70/Duration1 and updated native menu description; existing70stud range now takes1second, three times faster than70/3. This supersedes earlier3second flight descriptions. Compact native VFX/rendering retained, cooldown12 and ball impulse85 unchanged. Fresh Server/Edit baseline compared and backup BeforeFasterTengen20261104 created. Actual StepProjectile private tests pass quarter-second17.5stud travel, late-frame70stud clamp, swept ball contact, beyond-range exclusion and real private wall blocking. Existing verify_skills duration expectation updated. One Play restart reloads Config; actual Server and Client read70speed/1second and client menu description is current. No actual player cast or network/performance verification; human feel/visual approval pending. No profile mutation/grant/publish, multiclient or cloud-save claim. Evidence docs/TENGEN-REFERENCE-FIX.md and exports/qa/tengen-speed-20261104.json.

[[01 - Game Projects/ANIME SOCCER/VFX AND ASSET CATALOG]]

## [2026-11-04] Space jump and C skill defaults

User changed defaults to Space jump and C equipped skill. Updated PersonalSettingsRules and existing verify_skills expectation. Added internal BindingsVersion2 for one-time migration of legacy Space-skill/C-jump pairs while preserving other preferences/custom keys and allowing later deliberate rebinds. Shared existing input/HUD/settings routes require no controller rewrite. Seven private real-module migration/default/reset/validation checks pass; guarded fresh live comparison, compilation and backup BeforeJumpSkillSwap20261104 completed. One Play restart loads new rules. Runtime client shows jumpSpace/skillC/version2, HUD C and SPACE JUMP, hint C ACTIVATE/SPACE JUMP; MusicVolume80 preserved and CAS binds both keys at3000. Physical key presses/network remain user verification. No inventory reset/grant, other gameplay tuning, store transport change, multiclient, publish or cloud-save claim. Evidence docs/JUMP-SKILL-DEFAULTS.md and exports/qa/jump-skill-defaults-20261104.json; this supersedes previous reversed default-key descriptions.

[[01 - Game Projects/ANIME SOCCER/CURRENT STATE]]


## [2026-11-05] Admin skill cooldown access

Installed Owner-only selected-online-player skill no-cooldown grants/revokes and an editable personal HUD ON/OFF toggle. User clarified no additional management actions; later requested a list of grantees. Existing Players page becomes User Management with searchable All/With Access lists/counts. Granted OFF players stay listed. Fixed jayycreation Owner identity gates grants; server private table gates self-toggle and skill recharge bypass. Fresh grant OFF; normal deadline retained for OFF/revoke. Arena/action/position guards and ability rules remain. Session-only, cleanup on leaving; no profile storage. Six source modules compile/match installed baseline; native StarterGui UIverse controls preserved. Private43 checks pass (34 authority/lifecycle,9 roster). Actual one-client grant/toggle observed, BSSkillReady0 with future private cooldown deadline; native filter count1/grantON displayed. User searched offline seterdaw, yielding no matching connected account; counts remained1. Native HUD/Admin images reviewed; imported art overflow corrected. Desktop specs0 failures/warnings; phones still fail size checks and remain deferred. User current granted ON state, BIGBOOM skill and two-bot free practice restored across necessary UI reload. Backup BeforeAdminSkillCooldown20261104 plus polish/access-list subfolders; originals3839 VFX descendants. Helpers removed, Play left for user. No coin grant/reset, transport change, multiclient, publishing or cloud-save claim. Real network/mobile/performance remain unverified. Evidence docs/ADMIN-SKILL-COOLDOWN.md and exports/qa/admin-skill-cooldown-20261105.json.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-05 - Admin skill cooldown access]]
