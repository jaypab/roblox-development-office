---
type: feature
scope: project
project: Blade Strikers
status: draft
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# GAMEPLAY MECHANICS

## Confirmed rules — 2026-10-30
- Match formats: **3v3 and 5v5**, selected by a vote within the server.
- Following the user's explicit reply, randomly select **6 or 10 players from the whole server**, then randomly assign equal teams. Voting for the losing mode does not exclude a player from the selection pool.
- Players not selected wait until the current match finishes. No bench priority, automatic substitution or mid-match joining rule has been approved.
- Regulation is **time-based**: a goal target does not end it early. Tied scores at regulation expiry lead to **first-goal-wins overtime**, confirmed by the user's follow-up replies. No overtime cap or timeout fallback is chosen.
- Unified ball strike: clicking swings the sword and serves as the kick; kick/swing are not separate actions. Block remains a core action; dash remains a previously accepted style-effect category. Chosen breathing/style determines matching effects. Exact action parameters remain open.
- New players have **three default breathing/style choices**. **Fire and Water** are confirmed members; the user asked the assistant to suggest a common-looking third.
- Players can earn enough money to buy additional breathing/styles. Earning sources, prices and currency name are not set.
- Swords come from purchased crates with rarity-based odds. Higher-rarity crates improve the chance of higher-rarity swords. Tier names, individual sword assignments, costs and numeric odds are not set.
- Use the imported **Roll GUI** for crate-opening presentation, and analyze the imported HUD before adapting it to this game.
- Map direction: the supplied low-poly island/lobby/field reference with an added arena audience/stands.

## Action specification boundaries
| Action | Confirmed intent | Still open |
| --- | --- | --- |
| Ball strike also called kick or sword swing | Left mouse: tap for a light pass; hold/release for a stronger shot; character-facing aim, Shift toggles Shift Lock, matching style VFX | Mobile/gamepad mapping, tap threshold, charge duration/power curve, vertical aim/trajectory, airborne behavior, timing and cooldown |
| Block and dribble control | Press F once to stop/control an eligible ball and begin automatic dribbling; no hold needed; control remains until shot/pass or possession loss | Mobile/gamepad mapping, angle/range, timing window, second-press behavior, cooldown and success conditions |
| Possession and dribbling | Press-once block controls an eligible loose/incoming ball for continued automatic dribbling close in front; striking it releases it for shot/pass, and an opponent can knock it loose without automatically claiming it | Second-press behavior, pickup range/eligibility, unresolved earlier swing-pickup interpretation, simultaneous contests, other loss cases, offset, facing/turning, sprint/dash interactions and physics/network implementation |
| Dash | Press Q for a movement-input-direction burst forward, backward or sideways, with matching chosen-style VFX | No-input fallback, mobile/gamepad mapping, distance/duration/speed, cooldown, diagonals, collision and ball/charge interactions |

Style choice does not define approved numerical ability differences. Sword rarity is cosmetic only and gives no competitive stat advantage. Exact goalkeeper/roles, boundaries, goals/restarts and score display behavior remain open.

## Selection and timing
Vote picks a mode; random players are drawn from the whole server, then equal random teams are formed. Vote ties, AFK/eligibility, insufficient players (fewer than 6 or fewer than 10), leaving/rejoining, late arrivals and repeat benching need explicit rules. Do not silently substitute matchmaking servers, ranked balancing or waiting-priority selection.

Regulation ends on elapsed time, not reaching a score. Ties use first goal wins overtime. No overtime cap or fallback is accepted. Confirmed regulation: **4 minutes in either mode**; goal/reset clock handling is a documented prototype detail.

## User technical requirements for later implementation
Use Studio/Luau and server authority for competitive gameplay, validated ball/kick/ability/cooldown/scoring interactions, modular systems and restrained RemoteEvent traffic. Preserve project/source files; back up before major authorized changes. Source/technical review does not prove implementation. No scripts or assets changed during this documentation task.

[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Voted team matches and style-sword progression]] · [[01 - Game Projects/ANIME SOCCER/CORE GAME CONCEPT]] · [[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]] · [[01 - Game Projects/ANIME SOCCER/IMPORTED SWORDS AND UI ANALYSIS]].


## [2026-10-30] Accepted sword swing role
User selected **strike the ball** when asked whether sword swing should strike the ball, contest possession or disrupt opponents. Sword swing is a ball-striking action. No tackle/possession-steal/stagger function was approved by this choice. How it differs from a normal kick, input, aim, power, trajectory, wind-up, animation and cooldown remain open. Source: latest user reply in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Sword swing strikes the ball]].


## [2026-10-30] Accepted clarification — kick and sword swing are one action
User selected option 2: **clicking triggers one sword swing that strikes the ball and serves as the kick**. Kick and sword swing are not separate controls/actions. Chosen breathing/style themes this unified ball-striking action, block and the planned dash presentation. Exact click button/device mapping, tap/hold behavior, power, aim, trajectory, range, timing and cooldown remain open. No charged/power-shot mode or foot-kick action is added. Source: latest user reply in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Sword swing strikes the ball]].


## [2026-10-30] Accepted block behavior
User selected option 2: **block stops an incoming ball and gives the blocker possession**. The intended result is controlled possession, not an automatic deflection away. Chosen breathing/style themes the block effect. Possession/dribbling representation, block input, tap/hold behavior, timing window, direction/range, cooldown, success conditions and release behavior remain open. No automatic hand-catch, goalkeeper-only role, invulnerability, stun or numerical tuning is inferred. Source: latest user reply in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Block stops the ball and grants possession]].


## [2026-10-30] Accepted possession control
User selected option 1: **automatic dribbling**. While the player has possession, the ball stays close in front of them as they move. This describes gameplay behavior, not a selected weld, constraint or physical ownership implementation. Initial possession acquisition, loss/stealing, distance/offset, facing, turning/sprinting/dash interactions, release and server reconciliation remain open. Block already stops an incoming ball and grants possession; the controlled ball then uses this dribbling behavior. Clicking remains the unified sword-swing ball strike. Source: latest user choice in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Automatic dribbling during possession]].


## [2026-10-30] Accepted decision — Sword strikes can knock a controlled ball loose
An opponent may strike a player's controlled ball with their sword to knock it loose. The ball leaves the dribbler's possession; this selection does not automatically give possession to the striking opponent. The existing click-to-sword ball strike is the action used; no separate tackle or player-damage action is added.
Loose-ball acquisition, strike range/angle/timing, simultaneous contests, release direction/speed, cooldowns and any brief post-release restrictions remain open. Automatic dribbling while possessing and block-to-possession remain accepted. This resolves one way to lose possession, not all release cases or acquisition rules.
Source: latest user choice in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Sword strikes can knock a controlled ball loose]].


## [2026-10-30] Accepted decision — Loose balls are claimed with block or swing
A player can gain possession of a loose ball on the ground by pressing block or using sword swing near it. Both inputs are valid pickup actions. Walking into the ball alone does not automatically grant possession. Once possession is acquired, the previously accepted automatic dribbling behavior applies.
Pickup range/eligibility, simultaneous requests, whether a swing that claims a loose ball also immediately strikes it or requires a subsequent swing, and incoming-shot versus loose-ball distinction remain open. An opponent's controlled ball still must first be knocked loose by a valid sword strike; that hit is not an automatic possession award. No numeric parameters or Studio implementation approved.
Source: latest user choice in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Loose balls are claimed with block or swing]].


## [2026-10-30] Accepted decision — Swing shoots or passes and block controls dribbling
Latest user clarification: sword swing is the ball-striking action and can be used to pass as well as shoot. Block is the ball-control/dribbling action. This refines the existing block-to-possession and automatic-dribbling rules: block receives/controls the ball, then the controlled ball stays close in front while the player moves. Chosen breathing/style still themes the actions.
Do not impose the assistant's proposed first-swing-collects then second-swing-shoots sequence; the user did not select it. The earlier claim that swing can collect a loose ball is unresolved under the latest action-role clarification and must not be treated as a confirmed two-swing pickup mechanic. Block control of a loose ball remains supported. Tap versus hold block, dribble release, how swing selects shot versus pass, direction/power, exact free-ball swing acquisition effects, range/timing and cooldowns remain open. The opponent's sword strike knocking a controlled ball loose remains accepted. No Studio changes or implementation.
Source: latest user choice in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Swing shoots or passes and block controls dribbling]].


## [2026-10-30] Accepted decision — Press block once to retain dribble control
User selected option 2: press block once to take control of an eligible ball; holding the block button is not required to keep dribbling. Automatic dribbling then continues with the ball close in front until the player strikes it for a shot/pass or loses possession, including an opponent knocking it loose with a valid sword strike.
This choice does not approve a second-press toggle/release action. Pickup eligibility/range, incoming-ball control conditions, action timing and cooldowns, shot/pass input and power/aim, simultaneous possession contests, other loss cases and physical/network implementation remain open. Earlier hold-versus-press uncertainty is resolved only for retaining dribble control. No Studio implementation or tests performed.
Source: latest user choice in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Press block once to retain dribble control]].


## [2026-10-30] Accepted decision — Tap swing for passes and hold release for stronger shots
User selected option 1: a quick tap of the unified swing input produces a light pass; holding and then releasing that same input produces a stronger shot. The swing still uses the sword to strike the ball, with the chosen breathing/style VFX. No separate kick or pass control is added.
Tap threshold, charge duration, minimum/maximum power, how power changes with hold time, release/wind-up timing, cooldown, aiming, pass targeting, trajectory and movement during charge remain open. The earlier absence of an approved charged shot is superseded for this input behavior only; numerical values and presentation details are not selected. Press-once block dribbling and sword-strike possession challenges remain accepted. No Studio implementation or gameplay tests performed.
Source: latest user choice in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Tap swing for passes and hold release for stronger shots]].


## [2026-10-30] Accepted decision — Character facing aims strikes with Shift Lock support
User selected character-facing direction for aiming shots and passes, adding that players can use Shift Lock. The sword-struck ball is aimed according to the character's facing direction; Shift Lock support is part of the intended control experience. Tap remains a light pass, and hold/release remains a stronger shot.
Shift Lock is not specified as forced or always enabled. Its actual Studio/control settings, desktop button mappings, other device controls, vertical aim/loft, camera behavior, charge-to-power curve, timing and cooldowns remain open. Do not replace character-facing aim with independent camera/cursor targeting. No Studio settings, scripts or assets changed, and no control/gameplay testing performed.
Source: latest user choice in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Character facing aims strikes with Shift Lock support]].


## [2026-10-30] Accepted decision — Dash follows movement input
User selected option 1: dash follows the player's movement input and can go forward, backward or sideways. This confirms directional dash as a movement action, with effects matching the player's chosen breathing/style. Character-facing direction remains the separate aiming rule for shots and passes.
Dash behavior when no movement input is held, exact input bindings/devices, distance, duration/speed, cooldown, diagonal handling, collision/wall behavior, ball-possession interactions, movement during charging and any defensive effect remain open. No invulnerability, automatic steal, ball protection or numeric tuning is inferred. Earlier dash-as-presentation-only uncertainty is superseded for this directional movement behavior. No Studio changes or gameplay tests.
Source: latest user choice in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Dash follows movement input]].


## [2026-10-30] Accepted decision — Desktop controls use left mouse F Q and Shift
User approved the proposed PC layout: left mouse tap for a light pass, left mouse hold/release for a stronger shot; F for block and press-once dribble control; Q for dash; Shift to toggle Shift Lock. Shots/passes aim along character facing, while dash follows movement input. This is the desktop design mapping, not a tested Studio configuration.
Mobile/gamepad controls, exact camera/Shift Lock implementation, sprint/jump assignments, no-movement dash behavior, charge duration/power/trajectory, action ranges/cooldowns, simultaneous inputs and second F-press behavior remain open. No additional ability keys, force-enabled Shift Lock or sprint binding is implied. No Studio settings, scripts or assets changed; no control/gameplay tests performed.
Source: latest user choice in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Desktop controls use left mouse F Q and Shift]].


## [2026-10-30] Accepted decision — Four minute matches Beast starter cosmetic swords and core first milestone
The user confirmed four-minute regulation for both match sizes, selected Beast as the third free starter alongside Fire and Water, chose cosmetic sword appearance/effects only with no gameplay strength bonuses, and selected playable soccer matches as the first development milestone with shops/crates deferred. This confirms the previously proposed timer and Beast starter. The GDD is sufficient for that first prototype scope; remaining economy/content and tuning details are later work.
Prototype ranges, speeds, charge times/cooldowns and lifecycle edge handling must be centralized, documented as playtest defaults and verified. No overtime cap, rarity economy or monetization is finalized. User is importing starter-style VFX templates into ReplicatedStorage.BladeStrikersAssets.VFX while Word export is prepared. Original source assets must remain intact.
Source: latest user choice in this chat. Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Four minute matches Beast starter cosmetic swords and core first milestone]].

## [2026-10-30] Faster animated running and implemented controls
[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Larger arena and faster animated running]] — User confirmed faster running with animation. Prototype 0.1.1 uses 32 studs/second and speed-adjusted R15 running, with measured playback. Exact values remain playtest defaults. Current action/edge-case implementation: [[01 - Game Projects/ANIME SOCCER/PROTOTYPE IMPLEMENTATION]]; previous claims of no code/tests are historical.

## [2026-10-30] Lightweight practice development
Prototype **0.1.3** adds one-client AI practice: 2 default bots, 5 or off selectable. 49 match, 26 ball and 9 live bot lifecycle checks passed; 13 sources matched/compiled. **No further multi-client launches on this PC**, per the user after lag. Real client networking remains unverified. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-30 - Lightweight AI practice bots and gameplay fixes]] · [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Use practice bots after local client test lag]].

## [2026-10-30] session | Body action presentation
Prototype **0.1.4** layers strike/control/dash/charge body poses over running and idle, supporting the observed AnimationConstraint R15 player and Motor6D bots. 13 live presentation checks, 28 ball checks and 14 source/compile matches passed. Single-client bot testing remains the constraint. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-30 - Body action animation and pose cleanup]].

## [2026-10-30] session | Charge input recovery
Prototype **0.1.5** adds charge-input recovery and a shared four-second timeout: 16 charge, 49 match and 31 ball controlled checks passed; 15 sources compiled in Edit and seven changed/new sources matched their runtime copies. Real menu/focus/respawn integration remains unverified after an inconclusive automated input pass and detected user interaction. Single-client Play was left running, its temporary probe removed and timeout restored to four. This pass has not dispatched a cloud save. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-30 - Charge input recovery and one-client sample]].


## [2026-10-31] session | Per-style slash facing and bounded profile
Slash placement now uses per-style yaw: **Fire/Water 180 degrees, Beast zero**. User confirmed "Yes, Beast looks correct" after the Beast-specific adjustment. **76 isolated geometry/actual-clone assertions passed; 20 sources compile/match**, no fixtures remain in Edit. The preceding 180-second sample cleared transient effects after recovery but actual bots peaked at five and focus/inputs changed; no controlled performance claim. Every future breathing/style must get its own facing check. Cloud save, real networking, full visual review and long-session/device tests remain open. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-31 - Per-style slash facing and bounded practice profile]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-31 - Verify slash facing separately for every style]].


## [2026-10-31] session | Running slash, pursuit and authored dash
User gameplay feedback implemented: **0.10 s server contact window**, **27 carrier / 32 ordinary speed**, authored **0.36 s R15 dash**, per-style direction-aligned dash VFX with neutral fallback. Original swing/hold/run preserved. **171 regressions, eight new contact/speed checks and 22 live dash checks passed**; final timing 17 rerun and 70 export poses match (max coefficient error 1.788e-7). All 21 sources compile; seven changed/new sources match disk. Numbers remain prototype tuning awaiting feel feedback. No publish/multi-client launch; latest cloud save/reopen not yet verified. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-31 - Running slash pursuit and authored dash]].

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
