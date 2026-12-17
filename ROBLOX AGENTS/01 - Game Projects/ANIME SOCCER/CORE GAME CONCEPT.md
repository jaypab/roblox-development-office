---
type: guide
scope: project
project: Blade Strikers
status: draft
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# CORE GAME CONCEPT

## Current concept — collaborative design baseline
**Blade Strikers** is an anime-inspired soccer game with server-voted 3v3/5v5 matches, randomized teams, coordinated kick/sword-swing/block presentation and a chosen breathing/style visual identity. Players not selected for the round wait for its conclusion. Regulation ends on the clock; a tie continues into golden-goal overtime.

Source authority: user concept message, the new map PNG and follow-up replies in this chat, 2026-10-30 (Asia/Manila). [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Voted team matches and style-sword progression]] separates confirmed rules from proposals. This replaces earlier discovery statements that match size, queue loop and progression direction were entirely unspecified; it does not finalize the complete GDD or authorize implementation.

## Confirmed requirements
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

## Core match loop
1. Server players vote between 3v3 and 5v5.
2. Randomly choose the required 6/10 players from the whole server and split them randomly into two equal teams.
3. Selected players play the timed soccer match; unselected players wait for the match to finish.
4. Resolve the match at time expiry; tied scores enter first-goal-wins overtime.
5. Match concludes, then the server can proceed to its next vote/selection cycle. Transition timing and selection repeat/fairness policy remain open.

Higher goal count deciding the winner at regulation expiry is the ordinary soccer interpretation; goal validity, restarts and edge cases still need an agreed specification. Earning currency and buying styles/crates forms the progression direction; no exact match payout or reward formula has been approved.

## Recommendations awaiting approval
- **4:00 regulation for both modes** as a first playtest target. This is a design recommendation, not a confirmed rule or a measured optimum. It gives both modes the same clear expectation while keeping normal bench waits shorter than a long traditional match.
- **Beast Style** as the third default: a physical/slash theme that feels more basic than lightning/moon effects and already has a `BeastStyle` source group. This is an assistant recommendation, not yet user-approved; no rarity/stat rating or completed action set is inferred.
- Optional round staging for later discussion: 20-second vote, 5-second kickoff countdown, 10-second results. These are proposals only; goals/reset clock behavior is undecided.

Overtime is an exception to the regulation-time ending rule: the next goal ends it. Because no overtime cap is selected, **4 minutes would not be a maximum match or waiting time**. Clock pauses and repeated random non-selection can extend individual waits further.

## Styles and swords are distinct decisions
The selected style drives kick/swing/block/dash VFX. Sword model/rarity is a separate acquisition system. Sword stat bonuses, cosmetic-only status, effect overrides, starters' default sword and how built-in sword auras should match style are unresolved. No damage/health, stun, tackle, stamina or passing model is inferred from asset names.

## Sources and next decisions
[[01 - Game Projects/ANIME SOCCER/IMPORTED SWORDS AND UI ANALYSIS]] confirms 48 source sword models and three imported GUI roots, with implementation gaps. [[01 - Game Projects/ANIME SOCCER/MAP CONCEPT]] analyzes REF-005 and arena additions. Timer and third default are recommendations; next critical choices are exact sword/block interaction, earning/purchase rules and any overtime cap. [[01 - Game Projects/ANIME SOCCER/OPEN QUESTIONS]] · [[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]].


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
