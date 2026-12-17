---
type: system
scope: project
project: Annoy Your Mother
status: draft
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# Game Design Document

Living vault GDD based on v0.2, updated with the user-approved walkable lobby and player-controlled Mom with scaling cat count on 25 November 2026. This compiled note incorporates v0.1 and the 25 November chat discussion. Existing labels remain meaningful: current direction, proposed, illustrative and TBD. It is not a locked production specification.

Historical Word snapshot before lobby approval (v0.2): [[01 - Game Projects/Annoy Your Mother/Exports/Annoy_Your_Mother_GDD_v0.2.docx]]. Original: [[Raw Sources/Documents/Annoy Your Mother/2026-11-25 - Initial GDD and brief/Annoy_Your_Mother_GDD_v0.1.docx]]. Provenance: [[01 - Game Projects/Annoy Your Mother/Research/Source Inventory]]. No implementation is authorized by saving this design.

ANNOY YOUR

MOTHER

GAME DESIGN DOCUMENT

Version 0.2 — Working Draft

Updated 25 November 2026 with multiplayer and lobby discussion

DESIGN STATUS

Core direction and 10-player maximum recorded.

Walkable lobby and exactly one player-controlled Mom confirmed. Other participants are cats, up to nine. Start rules and match scoring remain open.

## Document Status and Conventions

This document consolidates the discussions so far. It is a working GDD, not a final production specification. Decisions explicitly made in the discussion are recorded as the current direction. Suggestions and example values that have not been approved are marked as proposed, illustrative, or TBD.

| Label | Meaning |
| --- | --- |
| Current direction | A direction explicitly selected or stated by the user. |
| Proposed | A recommendation discussed but not yet confirmed. |
| TBD / Open | A decision that still needs to be made. |
| Illustrative value | A starting number for balancing; it is not final. |

## 1. Game Overview

Working title: Annoy Your Mother

Genre: Comedy • Horror • Survival

High concept: One player controls Mom and the other participants take the role of mischievous house cats. They create chaos around the house, annoy their owner (Mom), and earn rewards. As Mom's anger rises, she can transform into a frightening but comedic monster and hunt the cats. Players must hide, escape, and survive until the danger passes.

### 1.1 Core Fantasy

- Behave like a mischievous cat in a familiar household.

- Cause funny, recognizable household chaos.

- Push Mom too far and trigger a comedy-horror chase.

- Use cat abilities, hiding places, and knowledge of the house to survive.

- Earn rewards and build a collection of cats with different playstyles.

### 1.2 Design Pillars

| Pillar | Design intent |
| --- | --- |
| Cat-like mischief | Actions should feel like things a playful or troublesome cat would naturally do. |
| Comedy-horror contrast | Normal household comedy escalates into an exaggerated monster chase. |
| Meaningful actions | Mischief should provide rewards, tactical advantages, or both—not be pointless button presses. |
| Readable survival | Players should understand why Mom is suspicious, angry, or hunting them. |
| Collection and progression | Coins, Cat XP, unlocks, and breed abilities give players goals across sessions. |

## 2. Core Gameplay Loop

- Enter a house as a cat.

- Explore the environment and perform mischievous actions.

- Earn rewards and increase Mom's anger or attention.

- Mom reaches the transformation trigger and becomes Monster Mom.

- Hide, escape, use abilities, and try to survive the hunt.

- Complete gameplay and earn eligible Cat XP and coins. A match has four Chaos/Hunt cycles totaling 16 scheduled minutes, with the same selected Mom throughout; post-match rewards include catch-based rewards for Mom. Exact award and persistence rules remain TBD.

- Use progression rewards to unlock cats and improve abilities.

The intended emotional rhythm is playful exploration, escalating tension, sudden panic, and a rewarding cooldown. The exact round duration and phase timing are still TBD.

## 3. Mom and Monster Mom System

### 3.1 Two Mom States

| State | Behavior and gameplay purpose |
| --- | --- |
| Normal Mom | The Mom player moves around the house and responds to cat mischief. Detection information, interactions and capture rules remain TBD. |
| Monster Mom | The same Mom role transforms and hunts the cats under player control. The game shifts to hiding, evasion and survival; controls and powers remain TBD. |

### 3.2 Anger Progression

Historical proposed anger bands from v0.1. Their routine/investigation behavior suggestions assumed automated Mom behavior and now require redesign for a player-controlled Mom. No AI patrol or automatic targeting is approved; thresholds and any player powers or clues remain TBD.

| Anger | Suggested state | Possible behavior |
| --- | --- | --- |
| 0–30% | Normal | Mom follows routine behavior; small disturbances may go unnoticed. |
| 31–60% | Annoyed | Mom begins investigating noises or suspicious activity. |
| 61–85% | Angry | Mom reacts more quickly and may watch areas where mischief occurred. |
| 86–99% | Suspicious | Mom becomes highly alert; transformation feels imminent. |
| 100% | Monster Mom | Transformation occurs and the hunt begins. |

### 3.3 Transformation and anger per cycle

Confirmed: each cycle contains one minute of Chaos Time and three minutes of Monster Hunt. Anger resets at each Chaos Time and rebuilds through mischief. Greater anger increases reward potential and the upcoming hunt's difficulty. The earlier early-transformation/hybrid-trigger suggestion is not the selected timing specification. Exact anger gains, caps, reward multiplier, hunt difficulty effects and transformation presentation remain TBD.

Normal Mom cannot capture cats. Monster Mom uses a short-range grab with a cooldown; exact reach, cooldown and hit validation are not yet specified.

### 3.4 Monster Mom Tone

The discussed visual and animation direction is exaggerated comedy-horror: Mom should be genuinely threatening during the chase, but her design, expressions, and animations can remain ridiculous and entertaining. This direction is recommended but not yet formally approved.

### 3.5 Hiding and Detection

Potential hiding locations:

- Under beds

- Inside cabinets

- Cardboard boxes

- Behind curtains

- On or behind shelves and furniture

Proposed detection rule: hiding reduces visibility, but does not guarantee safety. Noise, movement, or interacting with an object while hiding may reveal a cat's location.

## 4. Cat Gameplay and Mischief Actions

A key design principle is that every major cat behavior should have a purpose. An action can reward the player, create a tactical opportunity, increase risk, or combine these effects.

| Cat action | Potential reward or benefit | Potential risk / tactical effect |
| --- | --- | --- |
| Knock objects over | Chaos Points and/or Cat XP | Creates noise and may attract Mom. |
| Steal food | Possible stamina recovery or temporary buff | May increase suspicion or cause Mom to investigate. |
| Scratch furniture | Cat XP and destruction progress | Can create noise or draw attention. |
| Destroy decorations | Bonus Chaos Points or challenge progress | Adds chaos and may accelerate anger. |
| Interrupt Mom | Creates a distraction opportunity | Mom may stop her current activity and investigate the cat. |
| Knock over furniture | Chaos reward | May create an obstacle that slows Mom or changes a route. |
| Explore the house | Discover routes, objects, and hiding spots | Exploration may bring cats close to Mom. |

The reward types and exact effects in this table are design proposals. Final values and rules are TBD.

## 5. Rewards and Economy

### 5.1 Coins

Current direction: players receive coins after playing a game. Latest user direction links higher Mom anger to greater XP and coin reward potential. A four-cycle match with 16 scheduled active minutes and post-match rewards is confirmed. Mom rewards depend on catches. Formula, caps, eligible catch definition, other bonuses and banking rules remain TBD.

Potential coin reward sources:

- Completing a round.

- Surviving the Monster Mom phase.

- Completing mischief objectives.

- Completing special challenges or bonus objectives.

Mom rewards depend on catch performance; exact payouts, other bonuses and the cat reward formula remain TBD. See Section 8.6.

### 5.2 Cat XP and Cat Level

Current ability-progression direction: Cat XP contributes to an account-wide Cat Level. Shared abilities unlock automatically when the player reaches the required level. There is no separate skill-point currency for unlocking shared abilities.

Cat XP progression is shared across breeds. Switching from Orange Cat to Black Cat, or to another breed in the future, does not reset Cat Level.

### 5.3 Proposed XP Examples

| Activity | Illustrative Cat XP |
| --- | --- |
| Knock over objects | 5 XP |
| Steal food | 10 XP |
| Scratch furniture | 10 XP |
| Complete a mischief objective | 25 XP |
| Survive Monster Mom | 50 XP |
| Complete a round | 20 XP |

These values are examples for initial balancing only. They are not final economy values.

## 6. Cat Collection and Unlocking

Confirmed starter collection: Orange Cat is granted free so new players can play immediately. Black Cat is unlocked with coins earned through gameplay.

### 6.1 Initial Breeds

| Breed | Role | Passive | Active ability |
| --- | --- | --- | --- |
| Orange Cat | Destruction specialist | Destruction Expert: proposed +20% Chaos Points from object destruction. | Destruction Burst: damages nearby eligible objects and creates a noise distraction. |
| Black Cat | Stealth specialist | Silent Paws: reduces movement noise. | Shadow Dash: rapidly dashes a short distance. |

Orange Cat is the free starter; Black Cat is the first documented coin-unlockable breed. Black Cat's price remains TBD.

Confirmed on 25 November 2026: grant Orange Cat free and unlock Black Cat with earned coins. This supersedes the earlier open starter-ownership choice.

### 6.2 Future Breed Ideas

These were brainstormed as possible future additions, not confirmed MVP breeds:

| Breed concept | Possible passive | Possible active |
| --- | --- | --- |
| Persian Cat | Extra Energy: increased maximum stamina. | Second Wind: restores stamina. |
| Scottish Fold | Mischievous Presence: certain actions draw additional Mom attention. | Decoy Meow: creates a fake meow at a selected location. |
| Maine Coon | Heavy Paws: handles heavier objects more efficiently. | Ground Pound: knocks nearby objects over and briefly staggers Mom. |

## 7. Cat Ability System

### 7.1 Hybrid Breed Ability Model

Chosen direction: a hybrid ability system. Every breed has access to shared abilities, while each breed also has its own identity through one unique passive ability and one unique active ability with a cooldown.

- Shared abilities: available to all breeds and unlocked through account-wide Cat Level.

- Breed passive: a persistent trait that differentiates the selected breed.

- Breed active: a manually activated ability with a cooldown.

### 7.2 Shared Ability Unlock Progression

| Cat Level | Unlock | Purpose |
| --- | --- | --- |
| 1 | Basic movement | Core locomotion. |
| 2 | Super Jump | Jump higher to reach furniture, shelves, and elevated escape routes. |
| 4 | Zoomies | Temporarily increase movement speed. |
| 6 | Stealth | Reduce movement noise and make detection more difficult. |
| 9 | Scratch Frenzy | Temporarily increase the speed of destroying eligible household objects. |
| 12 | Advanced ability upgrades become available | Opens the proposed upgrade progression system. |

### 7.3 Breed-Specific Ability Examples

| Breed | Passive | Active |
| --- | --- | --- |
| Orange Cat | Destruction Expert — proposed +20% Chaos Points from object destruction. | Destruction Burst — damages nearby destructible objects and creates a noise distraction. |
| Black Cat | Silent Paws — reduces movement noise. | Shadow Dash — rapidly moves the cat a short distance. |

### 7.4 Ability Upgrades

Proposed direction: at Cat Level 12, shared ability upgrades become available. Each shared ability may have three upgrade tiers. The resource or currency used to purchase these upgrades has not been decided.

Illustrative Zoomies upgrade example: Tier 1 = +15% movement speed, Tier 2 = +25%, Tier 3 = +35%. These percentages require playtesting and are not final.

### 7.5 Proposed Input and HUD Layout

| Input | Ability |
| --- | --- |
| Q | Super Jump |
| E | Zoomies |
| R | Breed-specific active ability |

The HUD should show ability availability, cooldowns, and locked ability requirements. The R ability changes according to the equipped breed. This keyboard mapping is illustrative and must be adapted for mobile and controller support.

## 8. Multiplayer and Round Structure

### 8.1 Current user direction

Multiplayer is intended. The user set a maximum of 10 players. Cats spawn using their selected breed and cause chaos during a limited Chaos Time while avoiding Mom. Greater anger should offer greater XP and coin rewards; precise risk and payout rules are not approved.

Confirmed by the user on 25 November 2026: Exactly one player controls Mom; all other participating players are cats, up to 10 total. Four participants means three cats and one Mom; 10 means nine cats and one Mom. The minimum required to start is four players, with a 30-second countdown. This supersedes the earlier eight-cat idea and the open AI-versus-player-Mom choice. Orange and Black remain the initial documented breeds. Siamese was mentioned as a possible selected type; its abilities and release scope are undefined.

### 8.2 Confirmed four-cycle match

Confirmed by the user on 25 November 2026: One match contains four cycles. Each cycle has one minute of Chaos Time followed by three minutes of Monster Hunt, giving 16 minutes of scheduled active gameplay. The same player remains Mom throughout the match. Lobby, results and any additional transition time are outside those 16 minutes. This revises the prior single Chaos/Hunt cycle. These are cycles inside one match, not four independently scored rounds. No multi-round point system or 2–2 tie rule is established.

Previously confirmed victory direction: Mom wins when all cats are simultaneously captured; Cats win at the relevant end timer if at least one cat is free. Confirmed: Mom automatically wins and ends the entire match as soon as all participating cats are simultaneously captured; the match can finish before 16 scheduled minutes. Cats win if at least one cat remains free after the fourth hunt. Capture resets are not approved.

Captured cats remain captured across Chaos/Hunt phase changes and between all four cycles until a teammate rescues them during the active match. A new cycle does not automatically release them. Rescue uses a three-second hold at cat carriers and grants three seconds of capture protection. Anger resets at each Chaos Time; exact effects, destroyed objects and ability state across cycles remain TBD. Confirmed: newcomers may join the active match as cats during either Chaos Time or Monster Hunt in any cycle, while a player slot is available within the 10-player maximum. The existing Mom remains Mom.

### 8.3 Lobby presentation options

Reference 1: the supplied Blade Strikers screenshot shows a walkable 3D lobby with stations, leaderboards and HUD navigation. This establishes a presentation reference only; it does not establish queue or server behavior.

Reference 2: the supplied Prop Hunt screenshot shows a main menu with Play, Settings and Credits over a 3D backdrop. It does not show what Play opens or whether a physical lobby exists afterward.

Confirmed by the user on 25 November 2026: use a walkable lobby like Reference 1. Proposed details: cat-themed presentation, cat selection, progression viewing and shared waiting before the house match. A Reference 2 style entry menu is optional and unapproved. Shops, spins, daily rewards and leaderboards visible in the reference are not approved features of this game.

A physical lobby within the same running server is the current recommendation. A separate Roblox Place or cross-server matchmaking queue is a distinct technical decision; neither is established by the screenshots. Global matchmaking remains an alternative, not an approved system.

### 8.4 Confirmed match admission

Minimum four players, followed by a 30-second countdown, maximum 10 total. New players may join an active match as cats during either Chaos Time or Monster Hunt, with a safe spawn and three seconds of capture protection. Joining does not reset or extend the timer and never replaces the existing Mom. Readiness/AFK criteria, countdown cancellation if players leave, simultaneous admission/final capture and terminal-result entry handling remain TBD.

### 8.5 Confirmed Mom role and remaining details

Exactly one human Mom; all other participating players are cats. Randomly select an eligible player as Mom, avoiding the previous Mom when another eligible player is available. The selected Mom remains for all four cycles. Normal Mom cannot capture cats; Monster Mom has a short-range grab with a cooldown. Reach, cooldown time, aim/hit behavior, visual clues and animation remain to be specified.

If Mom disconnects, end the match without a winning side and award eligible participation rewards. Rejoining cats retain capture state. No AI replacement is approved. Reconnect windows, cat departure handling, final-capture admission ordering, repeat catch credit and exact payouts remain TBD.

Next phase: collect game references, then plan a scoped playable prototype. No implementation is authorized merely by approving these design rules.

### 8.6 Mom rewards and results reference

Confirmed reward direction: Mom is rewarded based on catches during the match. Other performance factors are unspecified. The image is a reference for end-of-match results and reward feedback, not approval of its exact economy.

The supplied screenshot visibly shows a winning-side banner, MVP/Survival/Catches tabs, ranked player cards with XP, a coin breakdown, XP feedback and a level bar. Proposed adaptation: Cats Win or Mom Wins, each player's match contribution and rewards, with Mom's eligible catches visible. Podium ranking, tab names, win bonuses, boosts, exact coins/XP, level design and a next-map vote are unapproved. Whether Mom XP uses Cat Level, a separate progression track or another system is TBD.

Caught cats return through teammate rescue at a designated cat carrier using a three-second hold; they receive three seconds of capture protection. Rescue interruption/range, carrier capacity and other limits remain TBD. Whether rescued cats can be caught again, whether repeat catches grant Mom rewards and whether rescuers earn rewards remain TBD. No repeat-catch or rescue payout is assumed.

![[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Results reference/REF-003 - Catch rewards and match results.png]]

### 8.7 Confirmed temporary capture and rescue

Captured cats go into designated cat carriers. A teammate holds an interaction for three seconds to release one cat. The rescued cat gets three seconds of capture protection. Captured cats remain captured through phase changes and across all four cycles until rescued; no automatic release at a new cycle.

Mom wins the whole match immediately if every participating cat is simultaneously captured. Cats win if at least one is free after the fourth hunt. Rescue ends with the match.

Carrier quantity, positions, capacity, rescue interruption/range, input design, recatch eligibility, rescue rewards, anti-camping behavior and captured-player activities remain TBD. This approval does not establish self-escape, lives, automatic release or a health system.

### 8.8 Confirmed four-cycle schedule and joining

| Cycle | Chaos Time | Monster Hunt | Scheduled active time |
| --- | --- | --- | --- |
| 1 | 1 minute | 3 minutes | 0–4 minutes |
| 2 | 1 minute | 3 minutes | 4–8 minutes |
| 3 | 1 minute | 3 minutes | 8–12 minutes |
| 4 | 1 minute | 3 minutes | 12–16 minutes |

Same Mom throughout; anger resets each Chaos Time, capture persists until rescue. New cats can join in either phase within the 10-player cap, safely spawn with three seconds of capture protection and inherit the existing timer. Mom can win early by capturing everyone; otherwise Cats win after hunt four with at least one free. Results and rewards follow the match; lobby, results and additional transition time are outside the scheduled 16 active minutes. Results duration remains unconfirmed.

Open: exact anger/difficulty/reward curves, object/ability state across cycles, transition details, repeat-catch credit, safe-spawn placement, cat departures, reconnect window, simultaneous capture/rescue/timeout/admission ordering and post-match cleanup. New players entering an already-finished match are not specifically covered by the any-phase joining approval.

### 8.9 Approved core rules batch

User approved all nine recommendations in the immediately preceding chat response on 25 November 2026. The following table is the accepted design, not tested implementation. Prior proposal and decision notes are superseded where they conflict.

| Rule | Accepted requirement |
| --- | --- |
| Cats victory | At least one cat remains free after the fourth hunt. Earlier hunts do not independently award Cats a match victory. |
| Capture/rescue | Captured cats are held in designated cat carriers. A teammate holds an interaction for 3 seconds to release one cat. Capture persists across cycles until rescue. |
| Capture protection | Rescued cats and newly joining cats receive 3 seconds of capture protection. New arrivals spawn safely; joining does not reset or extend the current timer. |
| Mom capture action | Monster Mom uses a short-range grab with a cooldown. Normal Mom cannot capture cats. Exact grab reach, hit rules and cooldown duration remain TBD. |
| Anger | Reset at the start of each Chaos Time. Mischief rebuilds anger, increasing reward potential and the upcoming hunt's difficulty. Exact effects/formulas remain balance decisions. |
| Match start | Minimum 4 players and a 30-second countdown. Readiness, AFK and countdown-drop behavior still need detailed specifications. |
| Mom selection | Randomly select an eligible player; avoid the previous Mom when another eligible player is available. The selected Mom stays for all four cycles. |
| Starter ownership | Orange Cat is granted free. Black Cat is unlocked with earned coins; its price remains TBD. |
| Departures/rejoins | If Mom disconnects, end the match with no winning side and award eligible participation rewards. Rejoining cats retain their capture state. Partial payout, reconnect window and cat-disconnect eligibility remain TBD. |

Unapproved follow-up ideas remain proposals. References and scoped technical planning come next; the entire MVP scope is not automatically approved by this batch.

## 9. Suggested MVP Scope

The following is a proposed first playable scope to validate the core fun before expanding the collection and content.

- Proposed first playable: one house with clear routes and hiding spots. Latest user content target: at least five house maps and map voting; the complete map set has not been built or signed off.

- A playable cat character with basic movement, jumping, and interaction.

- Player-controlled Normal Mom and Monster Mom, with detection feedback and capture rules still to be defined.

- A working anger meter and Monster Mom transformation.

- A basic chase and survival phase.

- A small set of mischievous interactions: knock objects over, scratch furniture, and steal food.

- Post-game coin rewards.

- Cat XP and account-wide level progression.

- Orange Cat as a free starter and Black Cat as a coin-unlockable breed.

- The initial shared abilities and breed-specific passive/active abilities.

## 10. Suggested Technical Architecture

These are suggested Roblox system boundaries for later implementation. They are architecture recommendations, not implemented systems.

| System / Module | Responsibility |
| --- | --- |
| CatProgressionService | Award Cat XP, calculate Cat Level, and manage level-based unlocks. |
| CatAbilityService | Validate and activate abilities, manage cooldowns, and enforce server-side rules. |
| CatBreedConfig | Define each breed's passive and active ability data. |
| CatAbilityConfig | Define shared abilities, unlock levels, cooldowns, and upgrade data. |
| CatHUDController | Display ability buttons, cooldowns, locked states, and progression feedback. |
| Round / Mom systems | Manage round phases, Mom's anger, transformation, hunting, and round completion. |
| Reward / Economy system | Calculate and award post-game coins and eligible progression rewards. |

Security recommendation: award coins and XP on the server, validate ability activation and cooldowns on the server, and do not trust client-submitted reward amounts or unlock states.

## 11. Open Design Decisions

| Topic | Current status / question |
| --- | --- |
| First cat ownership | Confirmed: free Orange Cat starter; Black Cat bought with earned coins. |
| Cat prices | Orange Cat granted free; Black Cat coin price TBD. |
| Multiplayer | Confirmed: maximum 10 total; exactly one player Mom and all other participants cats. At four: three cats and one Mom; at 10: nine cats and one Mom. Minimum four players and a 30-second countdown confirmed. |
| Round structure | Confirmed: four cycles per match, 1-minute Chaos Time plus 3-minute Monster Hunt each (16 active minutes), same game-selected Mom throughout, then match rewards. Walkable lobby confirmed; minimum four and 30-second countdown confirmed; carrier rescue takes three seconds and protection lasts three seconds; admission edge cases TBD; joining during Chaos and Hunt confirmed; caught cats are temporarily captured and rescuable; Mom wins the whole match immediately when all are captured simultaneously. |
| Mom player role | Confirmed: game-selected human Mom stays for all four cycles and earns catch-based rewards. Confirmed random selection avoiding the prior Mom when alternatives exist; Mom departure cancels with no winning side and eligible participation rewards. Grab tuning, clues, repeat catch credit, payouts and reconnect details TBD. |
| Monster Mom presentation | Recommended comedy-horror direction; needs confirmation. |
| Economy | Higher anger should offer greater XP/coin reward potential. Formula, individual credit, caps, payout timing and any separate Chaos Points TBD. |
| Ability upgrades | TBD: upgrade costs, resource, and final stat values. |
| Additional breeds | TBD: rarity, unlock methods, and which breeds are in the first release. |
| Mobile / controller | TBD: final input and HUD design. |

## 12. Current Design Decisions at a Glance

- Working title: Annoy Your Mother.

- Core genre direction: comedy-horror survival.

- Players act as cats and annoy Mom through household mischief.

- Mom can transform into Monster Mom and hunt the cats.

- Mischief actions should have meaningful rewards or tactical consequences.

- Players receive coins after games.

- Orange Cat is the free starter; Black Cat is the initial coin-unlockable breed.

- Cat-specific abilities use a hybrid model: shared abilities plus one breed passive and one breed active ability.

- Shared abilities unlock through account-wide Cat Level; no separate skill-point currency is used for those unlocks.

- Changing breeds does not reset Cat Level.

- Ability upgrades are proposed to become available at Cat Level 12.

- Multiplayer has a maximum of 10: exactly one player-controlled Mom, with every other participant a cat. Four participants means three cats and one Mom; 10 means nine cats and one Mom.

- Confirmed: four 4-minute cycles per match, one game-selected Mom stays for the match, then players receive rewards. Mom rewards depend on catches. Caught cats are temporarily captured and can be rescued by teammates. Mom automatically wins the current round when all participating cats are captured simultaneously. Cats win the round at timer expiry if at least one participating cat remains free. Joining during Chaos and Hunt is confirmed. Rescue details, admission edge cases and reward formulas remain open.

- Higher Mom anger should offer greater XP and coin rewards; exact rules remain TBD.

- Walkable lobby is confirmed by the user; four-player admission and a 30-second countdown are confirmed; optional entry menu remains unapproved.

End of working draft. Continue refining the open decisions before treating this document as a locked production GDD or generating implementation prompts.

## 13. Lobby Visual References

Supplied by the user on 25 November 2026. These images illustrate presentation options; neither image confirms matchmaking behavior or approves its visible game features.

Reference 1 — Walkable Blade Strikers lobby

Reference 2 — Prop Hunt main menu

Decision status: the user confirmed the walkable lobby on 25 November 2026. An optional entry menu is not approved. See Section 8 for match admission and role questions.



## Preserved lobby images
![[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Lobby references/REF-001 - Blade Strikers walkable lobby.png]]
![[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Lobby references/REF-002 - Prop Hunt main menu.png]]

Related: [[01 - Game Projects/Annoy Your Mother/Project Overview]] · [[01 - Game Projects/Annoy Your Mother/UI UX Documentation]] · [[01 - Game Projects/Annoy Your Mother/Decisions/2026-11-25 - Multiplayer capacity and lobby options]].

### Confirmed all-captured round victory

Mom automatically wins the current round as soon as all participating cats are captured at the same time. Confirmed: Mom automatically wins and ends the entire match as soon as all participating cats are simultaneously captured; the match can finish before 16 scheduled minutes. Cats rescued earlier do not count as currently captured.

No total-catch quota is established: catching each cat once across time is insufficient if some have since been rescued. Cats' timer-expiry victory is now confirmed when at least one cat is free. Departure/late-join eligibility, round reset and simultaneous final-catch/rescue/timeout ordering remain TBD. No game code or runtime verification is implied.

### Confirmed Cats timeout round victory

Cats win the current round when its timer expires with at least one participating cat free. This is a Cats team victory; individual rewards remain a separate, unfinished design.

Together with the all-captured rule: Mom wins immediately when all cats are captured simultaneously; otherwise Cats win when the round timer expires with one or more free cats. Cats win only at the end of the fourth hunt if at least one cat is free. The 1-minute Chaos/3-minute Hunt cycle budgets are confirmed; victory-timer interpretation, boundary-event priority and disconnect eligibility remain TBD. This approval does not grant every cat identical survival or reward credit.

### Any-phase joining and whole-match Mom victory approved

Confirmed: newcomers may join the active match as cats during either Chaos Time or Monster Hunt in any cycle, while a player slot is available within the 10-player maximum. The existing Mom remains Mom. Confirmed: Mom automatically wins and ends the entire match as soon as all participating cats are simultaneously captured; the match can finish before 16 scheduled minutes.

The previous Chaos-only entry cutoff is superseded. Captured-cat carryover between cycles has since been explicitly confirmed until teammate rescue; no cycle auto-release. Safe spawning and three-second protection, unchanged timers, capture-state preservation on cat rejoin and Cats' final-fourth-hunt victory are now confirmed. Spawn placement, late-reward eligibility and reconnect details remain open.

### Capture carryover confirmed

Captured cats remain captured across Chaos/Hunt phase changes and between all four cycles until a teammate rescues them during the active match. A new cycle does not automatically release them.

Subsequent core-rules approval establishes cat carriers, a three-second hold, three-second capture protection, cat rejoin capture preservation and anger resets at each Chaos Time. Self-escape, object resets, reconnect windows and post-match presentation remain undefined. Mom's all-captured whole-match victory remains immediate. No implementation authorized.


## 14. Visual references and map content direction
User-selected references on 25 November 2026: indoor circular walkable lobby; ornate Victorian house exterior and warm furnished household interiors; thumbnail-card map voting; minimal edge-based gameplay HUD. At least five house maps is the requested content target. Names/themes and generated character appearances await review. Source screenshots do not approve their monetization, infinite lives, flashlight, slide, BPM or equipment mechanics.

Five house concepts and four character sheets generated and saved for visual review, not implementation. [[01 - Game Projects/Annoy Your Mother/Visual References and Concepts]] contains the references and images; [[01 - Game Projects/Annoy Your Mother/UI Template Selection]] names the two local templates recommended for import and the icon shortlist. Vote rules, final HUD/input, map floor plans and rollout scope remain open. No maps, rigs, GUI or scripts have been installed.

## 15. UI template choice and playable cat body decision
User selected **UIverse UI Pack** and reports it is already imported. This supersedes the assistant's recommendation to prefer the standalone MainHUD pack. The previously inspected local UIverse Ready to Use HUD Kit Free.rbxm has root Model UIverse UI Pack; the exact live imported instance/version is not independently verified. On this task Studio MCP list_roblox_studios returned an empty studios array. No live UI tree, imported scripts or runtime behavior inspected; no Studio modifications.

The user supplied an upright cat-costume reference and asks whether to use actual cats or cat-costumed avatars with visible faces. This is an open design choice, not approval of costumes or final quadruped art. It must be resolved before locking camera height, collider size, furniture hiding clearance, carrier dimensions and movement/interaction animations.

Assistant recommends actual quadrupedal cats for the original cat fantasy; humanoid costumes are an alternative. No core breed, progression, Mom, rescue or round rules are changed by this discussion. See [[01 - Game Projects/Annoy Your Mother/Visual References and Concepts]] for REF-009 and comparison.

Before a scoped playable prototype: choose body type and camera/control approach; approve a first-house layout and first-playable scope; define initial mischief interaction behavior and provisional balance values; produce/import the required rigs and movement/grab/rescue animations. Exact economy values can be provisional for testing, but must be labeled. A one-house first playable is an assistant proposal, while the five-map content target remains confirmed. Imported UI and concept images do not prove build readiness or working gameplay.

## 16. Actual cat body confirmed and Studio connection checked
User confirmed actual four-legged playable cats on 25 November 2026 and supplied/imported a cat Model. This resolves the prior actual-cat-versus-costume question; costume reference remains historical only. The imported white cat is an asset candidate, not automatic approval of its final breed colors, animations, camera or controls.

Studio connection verified on 25 November 2026: place **Annoy your mom**, place ID **105169976116855**, universe ID **10778948306**, mode **Edit**. Successful read-only state/tree/property probes. Found `Workspace.Cat`, `Workspace.UIverse UI Pack` and `Workspace.UIverse Limited Store (Free)`. Current screenshot visually shows a white four-legged cat model on the baseplate; no camera, selection, model or script changes were issued.

Cat inspection: R6-based Humanoid with Animator and HumanoidRootPart, nine BaseParts including ears/tail, six Motor6Ds, enabled Animate Script and nine Animation objects/references. No StarterPlayer.StarterCharacter assigned. No animation loading/playback, locomotion, multiplayer or gameplay tests. Existing animation references are not proof of correct cat movement.

UI import is now independently observed: both pack Models are in Workspace. StarterGui inspection showed no installed MainHUD; MainHUD and Roll remain within the imported UIverse pack's StarterGui folder. Import presence does not establish runtime installation or integration. Workspace tree query was limited to 90 results, so this was not a full-place audit.

No Studio modifications, Play/Stop, uploads, save or publish action. Observation summary (analyst-transcribed from tool results, not a raw whole-place export): [[01 - Game Projects/Annoy Your Mother/Research/2026-11-25 - Studio connection evidence.json]].

Next scoped task when authorized: verify/adapt the imported cat as a controllable character, including animation compatibility, camera, collision and Orange/Black appearance. This check does not authorize game implementation or approve an entire prototype scope.


## Latest development status - cat prototype, 25 November 2026

Development started with the authorized imported-cat task. This supersedes earlier inspection-only/player-integration-unimplemented statements above for this limited scope. Workspace.Cat was cloned to StarterPlayer.StarterCharacter; original model and Animate source preserved. Standard Roblox movement/camera retained. Provisional settings: speed 10, jump-power 50, camera zoom 4–14; player avatar appearance disabled. No new runtime script sources authored.

Controlled single-client tests verified spawn, movement, loaded animation tracks and motor motion, jump/landing, camera follow and new-character respawn/camera reattachment. Physical keyboard input, mobile/controller, multiplayer, obstacles and final cat gait still require review. Nineteen imported UI demo scripts were restored to their original enabled states after isolation; UI installation is still pending. No Mom, house, rounds, economy or breed selection implemented in this step.

Studio returned to Edit as requested. Changes are in the open place; no full local place copy or cloud save completed. Local baseline/configuration/helpers and final test evidence are saved. [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]] contains measurements, paths, limits and next work. The living Markdown GDD records this implementation status; historical Word snapshots are unchanged.

## Cat jump correction - 25 November 2026

Walking accepted by user; moving-jump distortion reproduced and corrected with a neutral airborne prototype pose. Unchanged imported Animate now lives at StarterPlayer.StarterCharacterScripts.Animate (Legacy/server) to survive default-controller replacement. Walk clip and physics unchanged. Controlled moving/stationary jump and respawn passed; final Edit, UI scripts restored. Custom leap, multiplayer/latency and human visual recheck remain pending. No full place/cloud save. Latest evidence and supersession details: [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]].
## Milestone roadmap created 25 November 2026

[[01 - Game Projects/Annoy Your Mother/Development Roadmap]] now defines stages0–9 with dependencies and completion checks. Stage0 is in progress: cat movement prototype exists, moving-jump visual recheck, multiplayer animation, durable full-place checkpoint and code tooling remain pending. Planned sequence: first-house blockout and Mom rig; roles/four cycles; mischief/anger; capture/rescue; joining/departures and full first-house playtest; walkable lobby/UIverse/voting; rewards/progression/saving; five finished houses/polish; release testing. One-house validation precedes expansion without reducing the confirmed five-map target. Delivery sequence is proposed; approved game rules remain unchanged and no calendar deadlines or feature completion are inferred. No Studio changes in this planning task.