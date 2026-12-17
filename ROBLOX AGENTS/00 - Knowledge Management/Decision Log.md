---


type: log


scope: shared


status: active


created: 2026-10-15


updated: 2026-10-15


tags:


  - roblox


  - knowledge/log


---





# Decision Log





Chronological pointers to decisions; full records live in the affected project's Decisions folder or Knowledge Management for shared governance. Append corrections and supersessions as new entries.





## [2026-10-15] decision | Initial vault architecture


- Authority: user's setup request in this Codex conversation.


- Accepted direction: separate shared knowledge from each game's requirements; immutable raw inputs; compiled wiki; native links; index and append-only logs.


- Applied: [[AI Instructions]], [[00 - Knowledge Management/Vault Guide]], and [[05 - Shared Templates/Project Template]].


- No project mechanics, implementation architecture, or game priorities have been decided.


- This entry summarizes the supplied instruction; no original chat export was provided.





Template: [[05 - Shared Templates/Decision Record Template]]. Navigation: [[Master Index]].





## [2026-10-15] decision | User-confirmed operating protocol


- Authority: explicit user protocol in this conversation; accepted.


- Rationale: keep project work grounded in retrieved knowledge and actual evidence, preserve project boundaries, and make each task traceable.


- Applied: [[AI Instructions]] and AGENTS.md now require reading instructions and Home before every task and reporting completed work, actual files read/changed, unresolved verification, and next steps.


- Retained: selective updates after substantive work; immutable raw inputs; historical decisions; no unsupported implementation claims.


- Scope: vault-wide governance; no game-specific design or implementation decision.





## [2026-10-15] decision | Fight a Pet working identity and evidence boundaries


- Authority: user existing-game ingestion task. Accepted working name Fight a Pet; preserve Fight For Pet document title, filenames and experience identity.


- Record: [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Working name and evidence boundaries]].


- Keep design, local implementation and runtime/published verification separate. No balancing, new feature, live configuration or code-change decision made.








## [2026-10-15] decision | Fight a Pet hybrid radial combat


Authority: user's goal-objective.md in this session; implementation completed with controlled Studio verification. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Hybrid radial combat]] records the requested values, rig adapter and evidence limits. This is project-specific, not shared Roblox guidance.








## [2026-10-15] decision | Fight a Pet mutation crafting


User authorized crafting with actual animal-pack variants and explicitly chose Gold shards from normal rooms / Diamond shards from boss rooms. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]] records recipes, configurable drop quantities, candidate persistence, schema migration and 5x/15x stats with test scope.








## [2026-10-15] session | Rare single-shard drops supersede bulk rewards


User explicitly rejected guaranteed 10-Gold/5-Diamond rewards and requested hard-to-obtain single shards, especially Diamond, with improvement at higher stages. Current implementation: successful rolls give exactly ONE shard; failed rolls create no typed pickup. Gold from normal rooms: chance=min(60%,20% + max(0,stage-1)*0.5 percentage points), reaching cap at stage 81. Diamond from boss rooms: chance=min(25%,5% + max(0,stage-5)*0.2 percentage points), reaching cap at stage 105. Higher stages raise probability, never stack size. Chances are implementation balance choices in src/MutationConfig.luau, not values specified by the GDD. Normal/boss source restrictions, recipe costs (50 Gold/25 Diamond), existing balances and shard retention are preserved; general shards and eggs are unchanged.


Recorded as a superseding balance correction in [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]].








## [2026-10-15] session | Pet Index and collection rewards


User authorized Index implementation and chose separate Normal/Gold/Diamond entries. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Pet Index collection rewards]] records the 27-entry catalog, lifetime maps, one-time claims and configurable additive +2% Garden-generation reward.








## [2026-10-15] session | Economy scaling and rebirth


Fight a Pet economy/rebirth implementation: 396 scoped Studio checks passed, plus 42 source hashes and cleanup checks. Coins, kept pets, +1 Garden slot per rebirth and shop-only backpack upgrades are current. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]











## [2026-10-16] session | Check-in and playtime gifts


Fight a Pet check-in and playtime gifts implemented: 402 current scoped checks, 45-script generated build, retained missed-day calendar progress and daily cross-rejoin playtime. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]]











## [2026-10-16] session | Multi-hatch and Upgrades vendor


Fight a Pet: 1–10 multi-hatching and a two-path Upgrades NPC implemented; 472 checks including 25 real isolated DataStore checks, 48 matching script sources. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]











## [2026-10-16] session | Fight a Pet uniform hatch animations


Single and batch hatch animations unified per latest user instruction; 43 Studio animation checks and 50 source/cleanup checks passed. Build refreshed; no publication. Phone smoke test remains. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Uniform hatch animations]]











## [2026-10-16] decision | Fight a Pet environment and roster expansion


User approved PNG-based playable rooms, Divine CALADRIUS/PEGASUS/QILIN, Void MOTHMAN/Dullahan/GARGOYLE_BAT and Celestial CLASSICDRAGON/WYVERN. Current local implementation has 164 Normal species/492 variants, ten populated rarities and twelve biome bands/24 templates. 6,570 behavior checks plus 55 final source/template/cleanup checks passed; 52-source build refreshed, no publishing. Updated affected project systems/state/architecture/assets/verification/backlog and reciprocal decisions; Raw Sources unchanged. Device/multiplayer/balance and imported animation permissions remain review needs. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]











## [2026-10-16] decision | Fight a Pet Merchant and bulk selling


User requested Merchant, bulk selection/cart and persistent pet sales, then explicitly approved tuned prices below paid-hatch expected resale. Implemented with 50-pet cap, protected Mount/Garden entries, authoritative candidate save and existing Gold Coin/style assets. 576 checks passed including 13 actual isolated backend checks; 54-source build and 57 final source/cleanup checks verified. Read current vault/project systems and inspected sources, Coin image and decoded HUD pack; updated affected project state/systems/UI/economy/navigation and reciprocal decision links. Raw Sources untouched, Studio in Edit, no publication. Private native-device/multiplayer/natural-balance checks remain. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]] [[01 - Game Projects/Fight a Pet/Systems/Pet Selling]]











## [2026-10-23] session | Shiny Machine batch Forge


Auto-Fill/Clear and authoritative batch infusion now extend saved deterministic mutation energy; the supplied Shiny Machine replaces the placeholder station and saved promotions trigger a skippable5.6s world shard-absorption/silhouette/name reveal. Local evidence:1036 service,346 batch,20 persistence,50 UI/RPC/selector,206 six-viewport layout,19 cinematic lifecycle,568 machine/source/build,276 shard-native and22,822 authored GUI checks. Separate build105 sources/16,857 instances; Studio Edit, temporary fixtures removed. Not published; physical-device/backend/concurrent-client release checks remain. [[01 - Game Projects/Fight a Pet/Shiny Machine Batch Forge 2026-10-23]]








## [2026-10-23] session | Floating world drops


All20 shard/egg variants now float/spin locally with rarity labels, centered native prompts and server-limited pickup. Full bags/save failures retain the world item; successful pickup gives local spark/audio feedback and HUD sync. User explicitly kept eggs unbanked until return to ranch. Atomic model streaming prevents partial-model animation offsets. Verified273 server/combat and107 client checks, native E/full/HUD review,108-source Studio/build parity,16,860-instance local build.102 previous sources unchanged, including schema/energy/Forge/capacity/drop-weight modules. Studio Edit, fixtures removed, not published. [[01 - Game Projects/Fight a Pet/Floating World Drops 2026-10-23]]








## [2026-10-27] decision | Upgrade Your Robot initial concept


User-confirmed working title, robot player, collection/equipment concept, seven slots and attributes; design-first boundaries. [[01 - Game Projects/Upgrade Your Robot/Decisions/2026-10-27 - Initial concept and design boundaries]].





## [2026-10-28] decision | Nightfall cleared-day record and fresh rejoin


User accepted highest successfully cleared day and restarting the current run at Day1 on rejoin, retaining permanent progression. Persistence not yet implemented. [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Cleared Highest Day and fresh rejoin run]]





## [2026-10-28] decision | Nightfall two equipped pets


User selected2 equipped pets for the first configurable prototype; pet implementation remains pending. [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Two equipped pets for prototype]]





## [2026-10-28] decision | Nightfall50 stored independent pets


User selected50 stored pets, keeping duplicates separate with individual XP; complements two equipped pets. Session-only enforcement verified; persistence pending. [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Fifty stored pets and independent duplicates]]





## [2026-10-28] decision | Native Roblox Tab only


User explicitly required the built-in Tab leaderboard and no custom leaderboard GUI. Custom GUI/order/action binding removed; Coins and persistent cleared Highest Day remain server leaderstats. [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Built in Tab leaderboard only]]





## [2026-10-28] Nightfall breach policies


User accepted10% floor coin loss and3-minute uncleared-night breach/reset ownDay1. [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Breach coin loss and night timeout]].





## [2026-10-28] decision | Sunflower support role


Accepted slow nearby-plant healing between enemy hits; implementation pending. [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Sunflower heals nearby plants]].





## [2026-10-29] decision | Nightfall HUD progression


[[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-29 - Existing plant and pet HUD progression]] — user chose existing plant/pet progression, no separate playerXP/level system for now. User subsequently prioritized core survival/economy balance; further mobile/tablet enhancement deferred. [[01 - Game Projects/Garden Defense Nightfall/HUD navigation and balance baseline 2026-10-29]].





## [2026-10-29] decision | Nightfall no-refund plant removal


[[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-29 - No refund for deliberate plant removal]] — user selected no refund, permanent typeXP retained; free rearrangement remains. [[01 - Game Projects/Garden Defense Nightfall/Core recovery and plant removal 2026-10-29]] records scoped implementation/evidence; native hold/rejoin pending.








## [2026-10-30] decision | Upgrade Your Robot references in vault and report


Accepted by user: save every supplied reference in the vault and include relevant references in the eventual GDD report. [[01 - Game Projects/Upgrade Your Robot/Visual References#Confirmed reference preservation requirement — 2026-10-30]] · [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Reference preservation and final report]]. No reference files supplied in this turn.








## [2026-10-30] decision | Upgrade Your Robot pilot, race and dungeon revision


[[01 - Game Projects/Upgrade Your Robot/Decisions/2026-10-30 - Pilot races and customizable robot dungeon loop]] — accepted user correction: separate pilot/races and equipped robot; ride to enter dungeon/stages, defeat enemies, collect coins/materials. Partially supersedes 2026-10-27 player-is-robot premise; four references saved and analyzed.








## [2026-10-30] decision | Base-only robot parts and coins/cash-only dungeons


Accepted latest user clarification: race bonuses boost robot while piloting; parts rolled/modified at base; dungeon drops only currency. Supersedes prior materials reward.


[[01 - Game Projects/Upgrade Your Robot/Decisions/2026-10-30 - Pilot races and customizable robot dungeon loop#Subsequent user clarification — same date, latest authority]] · [[01 - Game Projects/Upgrade Your Robot/Visual References#REF-005 — Base part displays and workshop reference]].








## [2026-10-30] decision | Upgrade Your Robot nine part rarities


Accepted user list: Common, Uncommon, Rare, Epic, Legendary, Mythic, Ancient, Divine, Secret. Applies to robot parts; no race rarity roster, odds or stat values approved. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot part rarity tiers]].








## [2026-10-30] decision | Luck-based rolls and displayed result lifecycle


User accepted random rarity based on luck, a game-specific skill tree, retained display until reroll/acquisition and clearing upon pickup/purchase. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Luck-based part rolls and display lifecycle]] · [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Game-specific skill tree]].








## [2026-10-30] decision | All-seven part refresh and free rolls


Accepted user clarification: a roll refreshes all seven anatomy part displays, costs nothing, and payment occurs only when buying a displayed part. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Latest roll scope and cost confirmation — 2026-10-30]]. Purchase prices, destination and cooldown remain open.








## [2026-10-30] decision | Upgrade Your Robot Equip Best


User confirmed owned-part robot customization with manual equipment and an Equip Best option. Ranking metric remains open. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot customization and Equip Best]].








## [2026-10-30] decision | Equip Best uses overall score


User selected an overall score combining damage, health and defense. Formula, weights and ties remain open. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot customization and Equip Best]].








## [2026-10-30] decision | Variable robot-part stats by rarity


User confirmed different stats within a rarity, using rarity-based ranges. No numeric ranges or guaranteed cross-tier superiority approved. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Variable part stats by rarity]].








## [2026-10-30] decision | Upgrade Your Robot hybrid combat


User selected both automatic and manual attacks. Exact controls/targeting/cooldowns/abilities remain open. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Hybrid dungeon combat]].








## [2026-10-30] decision | Clear every enemy to unlock next stage


Upgrade Your Robot: accepted user confirmation. Clear all required current-stage enemies before unlocking the next stage. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Dungeon stage-clear rule]].








## [2026-10-30] decision | Defeat returns to base with all cash


User confirmed defeat retains all earned cash and returns to base so the robot can be strengthened. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot defeat and cash retention]].








## [2026-10-30] decision | Dungeon attempts restart at Stage 1


User confirmed Stage 1 restart for new attempts, including re-entry after defeat, retaining all earned cash. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Dungeon attempts restart at Stage 1]].








## [2026-10-30] decision | Boss every five stages


Upgrade Your Robot user confirmed 5/10/15/20... boss cadence. Additional requested drop ideas are proposals only; approved drops remain cash-only. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Boss stage interval]].








## [2026-10-30] decision | Repair Cells approved beside cash


Upgrade Your Robot user selected Repair Cells only among extra-drop suggestions. Supersedes cash-only to cash plus Repair Cells. Other proposed drops deferred/unapproved. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Repair Cells — approved additional drop]].








## [2026-10-30] decision | Automatic Repair Cell healing


User selected automatic healing on collection rather than carried/manual use. Healing values and full-health rules remain open. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Repair Cells — approved additional drop]].








## [2026-10-30] decision | ANIME SOCCER initial boundaries


Accepted user initialization request: dedicated new project, temporary name, soccer-first initial direction, preserved originals and collaborative design. No scripting/Studio work before next instructions and a sufficiently defined GDD/MVP. [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Initial concept and documentation boundaries]].








## [2026-10-30] decision and ingest | Blade Strikers identity and Elemental Sword audit


User selected **Blade Strikers** and confirmed the connected Elemental Sword pack is project assets. Target place `98732023665160` connected in Edit mode; source pack inspected read-only in Edit. Main library 41 groups, 3,095 emitters/19 trails/192 BaseParts; no scripts/tools/animations/sounds/remotes found in scanned services. No transfer or game development. [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Blade Strikers name and asset pack identity]] · [[01 - Game Projects/ANIME SOCCER/ELEMENTAL SWORD PACK ANALYSIS]] · [[01 - Game Projects/ANIME SOCCER/ELEMENTAL SWORD ASSET INVENTORY]].








## [2026-10-30] decision | Blade Strikers consistent style VFX


User confirms matching Kick/SwordSwing/Block/Dash visuals within each breathing/style, with Fire as example. [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Consistent style across action VFX]]. Visual organization only; mechanics, roster and asset mapping remain open.








## [2026-10-30] Accepted clarification — chosen style determines action VFX


Source: latest user confirmation in this chat. The action visuals depend on the style/breathing the player chooses. A player choosing Fire uses fire-themed kick, sword swing, block and dash effects; other chosen styles use their own matching visual set. Player choice of style is confirmed; how styles are obtained/selected, when switching is allowed, whether selection persists, the full roster and any gameplay/stat differences remain open. This supersedes only earlier statements that player choice of style itself was undecided. No Studio/source-asset changes or implementation authorized.


Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Consistent style across action VFX]].








## [2026-10-30] decision and ingest | Blade Strikers core concept and imported assets


[[01 - Game Projects/ANIME SOCCER/CORE GAME CONCEPT|Blade Strikers]] now has voted 3v3/5v5 matches, random whole-server selection/teams, waiting unselected players, timed regulation and first-goal-wins overtime. Three defaults include Fire/Water; additional styles bought with earned money; swords from rarity-based crates. Four-minute regulation and Beast starter are recommendations only. [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Voted team matches and style-sword progression]] · [[01 - Game Projects/ANIME SOCCER/IMPORTED SWORDS AND UI ANALYSIS]] · [[01 - Game Projects/ANIME SOCCER/MAP CONCEPT]].








## [2026-10-30] decision | Blade Strikers sword swing strikes the ball


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Sword swing strikes the ball]] — user selected ball striking. Difference from kick and exact action parameters remain open. No Studio/source changes.








## [2026-10-30] decision | Blade Strikers unified ball strike


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Sword swing strikes the ball]] — user selected option 2: clicking swings the sword to hit the ball, serving as kick. No separate kick/swing controls. Exact action parameters and block behavior remain open. No Studio changes.








## [2026-10-30] decision | Blade Strikers block grants possession


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Block stops the ball and grants possession]] — accepted user choice: block stops an incoming ball and gives the blocker possession. Dribbling/possession representation and block parameters remain open. No Studio changes.








## [2026-10-30] decision | Blade Strikers automatic dribbling


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Automatic dribbling during possession]] — user chose automatic dribbling: ball stays close in front while a possessing player moves. Initial acquisition/loss and exact parameters remain open. No Studio changes.








## [2026-10-30] decision | Blade Strikers Sword strikes can knock a controlled ball loose


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Sword strikes can knock a controlled ball loose]] — An opponent may strike a player's controlled ball with their sword to knock it loose. The ball leaves the dribbler's possession; this selection does not automatically give possession to the striking opponent. The existing click-to-sword ball strike is the action used; no separate tackle or player-damage action is added.








## [2026-10-30] decision | Blade Strikers Loose balls are claimed with block or swing


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Loose balls are claimed with block or swing]] — A player can gain possession of a loose ball on the ground by pressing block or using sword swing near it. Both inputs are valid pickup actions. Walking into the ball alone does not automatically grant possession. Once possession is acquired, the previously accepted automatic dribbling behavior applies.








## [2026-10-30] decision | Blade Strikers Swing shoots or passes and block controls dribbling


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Swing shoots or passes and block controls dribbling]] — Latest user clarification: sword swing is the ball-striking action and can be used to pass as well as shoot. Block is the ball-control/dribbling action. This refines the existing block-to-possession and automatic-dribbling rules: block receives/controls the ball, then the controlled ball stays close in front while the player moves. Chosen breathing/style still themes the actions.








## [2026-10-30] decision | Blade Strikers Press block once to retain dribble control


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Press block once to retain dribble control]] — User selected option 2: press block once to take control of an eligible ball; holding the block button is not required to keep dribbling. Automatic dribbling then continues with the ball close in front until the player strikes it for a shot/pass or loses possession, including an opponent knocking it loose with a valid sword strike.








## [2026-10-30] decision | Blade Strikers Tap swing for passes and hold release for stronger shots


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Tap swing for passes and hold release for stronger shots]] — User selected option 1: a quick tap of the unified swing input produces a light pass; holding and then releasing that same input produces a stronger shot. The swing still uses the sword to strike the ball, with the chosen breathing/style VFX. No separate kick or pass control is added.








## [2026-10-30] decision | Blade Strikers Character facing aims strikes with Shift Lock support


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Character facing aims strikes with Shift Lock support]] — User selected character-facing direction for aiming shots and passes, adding that players can use Shift Lock. The sword-struck ball is aimed according to the character's facing direction; Shift Lock support is part of the intended control experience. Tap remains a light pass, and hold/release remains a stronger shot.








## [2026-10-30] decision | Blade Strikers Dash follows movement input


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Dash follows movement input]] — User selected option 1: dash follows the player's movement input and can go forward, backward or sideways. This confirms directional dash as a movement action, with effects matching the player's chosen breathing/style. Character-facing direction remains the separate aiming rule for shots and passes.








## [2026-10-30] decision | Blade Strikers Desktop controls use left mouse F Q and Shift


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Desktop controls use left mouse F Q and Shift]] — User approved the proposed PC layout: left mouse tap for a light pass, left mouse hold/release for a stronger shot; F for block and press-once dribble control; Q for dash; Shift to toggle Shift Lock. Shots/passes aim along character facing, while dash follows movement input. This is the desktop design mapping, not a tested Studio configuration.








## [2026-10-30] decision | Blade Strikers Four minute matches Beast starter cosmetic swords and core first milestone


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Four minute matches Beast starter cosmetic swords and core first milestone]] — The user confirmed four-minute regulation for both match sizes, selected Beast as the third free starter alongside Fire and Water, chose cosmetic sword appearance/effects only with no gameplay strength bonuses, and selected playable soccer matches as the first development milestone with shops/crates deferred. This confirms the previously proposed timer and Beast starter. The GDD is sufficient for that first prototype scope; remaining economy/content and tuning details are later work.





## [2026-10-30] decision | Blade Strikers larger arena and faster animated running


[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Larger arena and faster animated running]] — User accepted larger stadium direction and faster animated running; exact dimensions/speeds remain prototype choices.



## [2026-10-30] decision | Blade Strikers local testing constraint

[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Use practice bots after local client test lag]] — User requests AI bots after PC lag; stop local multi-client launches and use one-client practice.



## [2026-10-31] decision | Blade Strikers per-style slash facing
[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-31 - Verify slash facing separately for every style]] — User requires facing review for every future style; Beast confirmed after separate yaw adjustment.

## Private UIverse admin panel — 2 November 2026
Accepted user instruction: hardcode admin authorization to jayycreation, UserId 11762459807, without a Studio-wide bypass. [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-02 - Restrict admin tools to jayycreation]]. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Private UIverse admin panel]].

## Delegated admin roles and restored tabs — 2 November 2026
Owner-delegated tabs implemented with server checks; session-only grants. 129 private checks, 60 compile and six matches; one-client UI/preview evidence. No production/network/cloud/publish claim.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Delegated admin roles and restored tabs]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-02 - Owner-delegated admin tab permissions]].

## [2026-11-03] session | Reference lobby, donation products and starter refinement
Accepted: only Fire/Water are newly granted starter styles; Beast stays in Shop for1,500 coins; existing valid owned unlocks remain. User supplied seven real Developer Products after distinguishing game passes from repeatable products.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Reference lobby and verified donation products]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Fire Water starters and paid Beast]].

## [2026-11-03] session | Free lobby wheel and timed match coin boosts
Accepted by user: 15-minute free spin; mixed rewards supersede initial coins-only choice. Boneharvest Reaper (Epic), existing Sickles style and 15-minute 2x/3x completed-match coin boosts. Stronger-first duration preservation, no 6x, no boost to sales/wheel/Robux. Existing starter and soccer rules preserved.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Lobby free spin and match coin boosts]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Free wheel mixed rewards and timed boosts]].

## [2026-11-03] session | Hands free waist sword; original actions preserved
Latest clarification supersedes the standing holding-pose attempt: sword rests at LEFT WAIST with hands free, then draws into ORIGINAL RIGHT HAND for existing actions. Removed/archived SwordIdle body module/clip; original ActionAnimation, AnimationConfig and PlayerService exactly restored. New SwordCarry cosmetic grip controller/config only; no body joints, gameplay/contact or animation IDs changed. 20 runtime checks and a real mouse tap pass; mode Hand/weight0 at windup and contact. 10 exact live/disk source matches. Native hands-free waist screenshot reviewed; user approval pending. Memory snapshot guarded/restored, QA cleaned and lobby/bot default restored; no publish/network/cloud certification.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Sword rests at left waist then draws]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Hands free waist sword at rest]].


## [2026-11-03] decision | Donation visual tier and charged amount

[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Confirmed donation celebrations]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Donation product tier and receipt amount]].


## [2026-11-25] decision | Annoy Your Mother capacity

[[01 - Game Projects/Annoy Your Mother/Decisions/2026-11-25 - Multiplayer capacity and lobby options]] — User-set maximum 10 accepted. Four rounds tentative; lobby format, human/AI Mom, admission and tie rules unresolved. Original GDD preserved.

## [2026-11-25] decision | Annoy Your Mother walkable lobby approved

User explicitly chose the walkable lobby in the current chat. Updated [[01 - Game Projects/Annoy Your Mother/Game Design Document]], [[01 - Game Projects/Annoy Your Mother/UI UX Documentation]], [[01 - Game Projects/Annoy Your Mother/Current State]], [[01 - Game Projects/Annoy Your Mother/Feature Backlog]], [[01 - Game Projects/Annoy Your Mother/Research/Source Inventory]] and [[01 - Game Projects/Annoy Your Mother/Decisions/2026-11-25 - Multiplayer capacity and lobby options]]. Walkable presentation is accepted; admission threshold/countdown, optional menu, architecture details, Mom role and round scoring remain unresolved. Word v0.2 retained and labeled as the earlier snapshot. No code/Studio changes; original sources preserved. Next decision: AI versus player Mom and slot allocation.

## [2026-11-25] decision | Annoy Your Mother player Mom and scaling cats

User confirmed exactly one player-controlled Mom and everyone else cats, maximum 10 participants. Four means three cats and one Mom; a full server means nine cats and one Mom. Updated [[01 - Game Projects/Annoy Your Mother/Game Design Document]], [[01 - Game Projects/Annoy Your Mother/Current State]], [[01 - Game Projects/Annoy Your Mother/Decisions/2026-11-25 - Multiplayer capacity and lobby options]], backlog, systems, architecture, known issues and source provenance. Earlier eight-cat/AI-Mom suggestions are superseded. Minimum start count, selection/rotation, departure policy, capture rules and scoring remain open. No code/Studio changes; Word snapshots and raw sources preserved. Next: define how Mom is selected and whether she changes between rounds.

## [2026-11-25] decision | Fixed Mom for four rounds and catch rewards

User confirmed a game-selected Mom for the whole four-round match, then match rewards, including Mom rewards based on catches. Updated [[01 - Game Projects/Annoy Your Mother/Game Design Document]], current state, decision ledger, backlog, known issues, UI reference, asset index and source inventory. Preserved new original [[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Results reference/REF-003 - Catch rewards and match results.png]] with SHA-256 verification. Visual reference shows results/winner, rankings and reward feedback; its numeric payouts, bonuses and XP progression are not approved requirements. Catch outcomes/credit, scoring/ties, selection algorithm, between-match role allocation and disconnect handling remain open. No game code or Studio changes; existing Word/raw sources unchanged. Next: define a catch and what happens to the caught cat.

## [2026-11-25] decision | Temporary capture and rescue

User accepted temporary capture with teammate rescue as the normal catch outcome. Updated [[01 - Game Projects/Annoy Your Mother/Game Design Document]] Section 8.7, current state, systems, backlog, known issues, existing decision ledger and source inventory. Rescue locations/method/timing, repeat captures and rewards, all-captured outcomes and win conditions remain TBD. Existing Word/raw sources unchanged; no code/Studio work. Next: specify the rescue interaction and what happens when every cat is captured.

## [2026-11-25] decision | Mom wins round when all cats are captured

User confirmed immediate Mom victory for the current round when all participating cats are captured simultaneously. Updated [[01 - Game Projects/Annoy Your Mother/Game Design Document]], current state, systems, backlog, known issues, decision record and provenance. Rescued cats are free and do not count as currently captured; cumulative catch totals are not a victory quota. This ends the round, not the four-round match. Cats' victory, match scoring/ties, rescue timing, round resets, disconnect eligibility and simultaneous final-catch/rescue behavior remain open. No game/Studio changes; historical sources unchanged. Next: decide whether cats win when time expires with at least one cat free.

## [2026-11-25] decision | Cats win at timeout with one free cat

User accepted Cats round victory when the timer expires with at least one participating cat free. Updated [[01 - Game Projects/Annoy Your Mother/Game Design Document]], current state, systems, backlog, known issues, existing decision record and provenance. Mom still wins immediately if all cats are captured simultaneously. Both round-winning conditions are confirmed; timer duration/phase, simultaneous-event ordering, four-round scoring/ties and reward formulas remain open. No game/Studio changes; original sources and Word snapshots unchanged. Next: define timer/phase lengths or four-round match scoring and ties.

## [2026-11-25] decision | Single-round match replaces four rounds

User changed to one round per match. Updated [[01 - Game Projects/Annoy Your Mother/Game Design Document]] Sections 8.2/8.8, state, systems, backlog, known issues, UI, existing decision record and provenance. Preserved four-round decision history and original sources. Existing one-Mom/scaling-cats, rescue and win rules remain. Ongoing-game joining is an open user question; assistant proposes cat admission during Chaos Time only, closed during Hunt, with illustrative 1-minute chaos/3-minute hunt/10–15-second results. Timings/joining remain unapproved. No code/Studio changes. Next: approve the join cutoff and phase flow.

## [2026-11-25] decision | Four cycles and 16 scheduled active minutes

User selected four full cycles: each 1-minute Chaos Time plus 3-minute Monster Hunt, 16 scheduled active minutes total. Updated [[01 - Game Projects/Annoy Your Mother/Game Design Document]], state, systems, UI, backlog, issues, existing decision record and provenance. Same Mom for the match; original sources and decision history preserved. One-cycle/four-minute timing is superseded. Capture/anger carryover, whole-match versus cycle victory application, cycle resets, late-join reopening and results timing remain open. No game/Studio changes. Next: decide capture carryover and whether all-captured ends the whole match.

## [2026-11-25] decision | Any-phase joining and Mom match victory

User approved cat joining during Chaos Time or Monster Hunt within 10 total players and confirmed that all cats simultaneously captured gives Mom immediate victory for the whole match. Updated [[01 - Game Projects/Annoy Your Mother/Game Design Document]], state, systems, UI, backlog, issues, existing decision record and provenance. Earlier Chaos-only cutoff is superseded. Capture/anger carryover, Cats' final timeout application, safe spawn/protection, timer behavior, late rewards, reconnects and admission-versus-final-capture ordering remain open. No code/Studio changes; original sources preserved. Next: resolve capture carryover and safe entry details.

## [2026-11-25] decision | Captured cats remain captured between cycles

User explicitly approved capture continuity across cycles until teammate rescue, with no automatic release at a new cycle. Updated [[01 - Game Projects/Annoy Your Mother/Game Design Document]], current state, systems, backlog, known issues, decision record and provenance. Mom's all-captured whole-match victory and any-phase cat joining remain confirmed. Rescue interaction/location/timing, anger/object resets, Cats' final-timeout application, reconnects and rewards remain open. No code/Studio changes; original sources and historical Word snapshots unchanged. Next: define rescue location and interaction.

## [2026-11-25] decision | Nine core gameplay recommendations approved
User explicitly approved all nine recommended defaults. Updated [[01 - Game Projects/Annoy Your Mother/Game Design Document]] Section 8.9 and affected state, systems, UI, architecture, backlog, issues, roadmap, overview, asset intake, decision record and provenance. Accepted: final-hunt Cats victory; cat carriers/3-second rescue; 3-second rescued/joining capture protection and unchanged timers; Monster-only grab/cooldown; anger reset each Chaos Time; min4/countdown30; random Mom avoiding prior Mom when alternatives; free Orange/coin Black; no-winner participation-reward outcome on Mom departure and captured-state retention on cat rejoin. Unspecified tuning and edge cases remain open. Next: house/lobby, character and presentation references, then scoped planning. No code/Studio/runtime changes or full development report; original sources and historical Word snapshots unchanged.

## [2026-11-25] ingest | House and character concepts with UI sources
User supplied five references: circular lobby, Victorian exterior, furnished interior, map voting and minimal HUD; requested at least five map/house visuals and four character visuals. Generated and visually inspected nine sheets with built-in image_gen; all PNGs verified and saved in project and vault. Preserved five raw screenshots with matching hashes. Structurally inspected five local UI model files and icon directory; scripts not executed, no Studio/import/upload. [[01 - Game Projects/Annoy Your Mother/Visual References and Concepts]] · [[01 - Game Projects/Annoy Your Mother/UI Template Selection]]. Updated GDD, state, assets, UI, roadmap, overview, provenance, decisions and navigation. Exact art review, vote rules, template Studio preview and first-playable scope remain open. Next: user reviews visuals and imports the two specified template sources.

## [2026-11-25] decision | UIverse pack chosen and player cat body discussion
User selected UIverse UI Pack and reports it imported. Studio MCP returned no connected studios, so live pack verification unavailable; no write attempted. Preserved REF-009 upright cat-costume screenshot and marked actual quadruped versus costume as open. Updated GDD, UI template selection, references, state, assets, backlog, roadmap, decision ledger and provenance. Official Roblox character/appearance docs consulted for humanoid customization context. No game code/rig/UI/Studio modifications. Next: choose playable body and scoped first-house prototype; generated concept art does not establish implemented assets.

## [2026-11-25] decision | Four-legged cat confirmed and Studio connection verified
User confirmed actual four-legged playable cats. Read-only Studio connection succeeded for Annoy your mom, place105169976116855/universe10778948306, Edit. Workspace.Cat visually observed with R6-based Humanoid/Animator/6Motors/9Animation references; no StarterCharacter assignment, movement or playback test. UIverse UI Pack and Limited Store present in Workspace; MainHUD not installed in actual StarterGui. Updated GDD, state, assets, template notes, references, roadmap/backlog, identity, decision/provenance; preserved observation summary [[01 - Game Projects/Annoy Your Mother/Research/2026-11-25 - Studio connection evidence.json]]. Earlier no-Studio and body-open statuses are superseded. No Studio/game changes. Next: scoped cat player-control/animation/camera validation when authorized.
