---
type: decision
scope: project
project: Annoy Your Mother
status: draft
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# 2026-11-25 - Multiplayer capacity and lobby options

## Context and problem
The user set maximum capacity to 10 and asked whether to use the supplied walkable-lobby or main-menu presentation. Earlier discussion described eight cats. Source: this Codex chat, 25 November 2026, summarized in [[01 - Game Projects/Annoy Your Mother/Research/Source Inventory]]; original GDD Section 8 was open.

## Options
Walkable lobby in the running server; main menu; menu leading to a walkable lobby; separate lobby/match places or global matchmaking as later architecture alternatives.

## Decision
Current accepted baseline: walkable lobby; max 10 with one human Mom and remaining cats; four cycles of 1-minute Chaos Time and 3-minute Hunt; same Mom throughout; any-phase cat joining; capture persists until teammate rescue; immediate whole-match Mom victory on all cats captured; Cats victory after hunt four with one free; post-match catch-based Mom rewards.

All nine recommendations were explicitly approved by the user on 25 November 2026:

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

Remaining items are unspecified implementation/design details, not reopened accepted choices. Optional entry menu, detailed balance, input/HUD, object resets, repeat-catch rewards, captured-player activities, cat departure handling, reconnect window, boundary events and prototype scope remain open.

## Rationale and consequences
A physical lobby supports cat selection and shared waiting. Main menus can coexist with it. A still screenshot gives no evidence about cross-server matching. The user subsequently confirmed that cats scale with participation: exactly one Mom and everyone else a cat, replacing the earlier eight-cat idea. Further design approval precedes implementation.

## Affected documentation
[[01 - Game Projects/Annoy Your Mother/Game Design Document]] · [[01 - Game Projects/Annoy Your Mother/UI UX Documentation]] · [[01 - Game Projects/Annoy Your Mother/Current State]] · [[01 - Game Projects/Annoy Your Mother/Feature Backlog]].

## Supersession
The original GDD's unconfirmed 6–8-player suggestion is replaced by the user-set maximum of 10. v0.1 is preserved unchanged. Cat/Mom allocation is now confirmed as exactly one player Mom and all other participants cats; Mom selection algorithm and between-match rotation remain unresolved; the same Mom throughout a four-round match is now confirmed.

### Walkable lobby approval
The user subsequently stated "hmmm ill go with the walkable lobby" in this chat on 25 November 2026. Decision status: **accepted** for walkable presentation, superseding the earlier recommendation-only status. This does not approve countdown settings, Mom role, optional menu, specific lobby stations or implementation. Living vault GDD updated; Word v0.2 retained as the earlier snapshot.

### Player Mom and scaling roles approved
Decision status: **accepted**, user in this chat on 25 November 2026. First the user specified 10 maximum, nine cats and one Mom; then clarified that roles scale with available players, including three cats and one Mom at four. Exactly one player controls Mom; all other participating players are cats, up to 10 total. Four participants means three cats and one Mom; 10 means nine cats and one Mom. The minimum required to start remains TBD. This supersedes earlier eight-cat and AI-Mom proposals. The walkable-lobby approval above is historical; the Mom decision is now explicitly approved separately. No selection, rotation, fallback or implementation rule is implied.

### Four rounds, fixed Mom and catch rewards approved

Decision status: **accepted**, user in this chat on 25 November 2026. The game selects one Mom, who remains Mom until the four-round match ends. Mom receives rewards based on catches; other reward factors and exact values are TBD. This supersedes the earlier tentative four-round and fixed-Mom statuses. Prior approval subsections retain the chronology. Selection is game-controlled, but random, weighted or preference-based selection is not yet chosen. The attached results screenshot provides visual reference, not approved numeric payouts. No early-end rule or Mom-disconnection fallback is inferred.

### Temporary capture and teammate rescue approved

Decision status: **accepted**, user in this chat on 25 November 2026. In response to temporary capture with rescue as the catch outcome, the user stated "temporary rescue is good idea". Accepted direction: caught cats are temporarily captured and teammates can rescue them back into play. Rescue method/location/timing, repeat-catch eligibility, self-escape, elimination limits, anti-camping measures and all-captured victory conditions are not yet decided. This resolves the basic catch-outcome choice without approving those details. Affected: living GDD Section 8.7, current state, systems, backlog and known issues. Historical Word/raw sources remain unchanged.

### All-captured Mom round victory approved

Decision status: **accepted**, user in this chat on 25 November 2026. User answered "yes automatically win when all cats captures" to the question of Mom winning the round when every cat is captured at the same time. Mom automatically wins the current round as soon as all participating cats are captured at the same time. This ends that round, not the entire four-round match. Cats rescued earlier do not count as currently captured. This supersedes only the earlier unresolved all-captured outcome. Prior decision subsections retain the historical sequence. Cats' victory, four-round scoring/ties, reset behavior and disconnect eligibility remain open.

### Cats timeout round victory approved

Decision status: **accepted**, user in this chat on 25 November 2026. User replied "yes" to the explicit recommendation that Cats win the round if time expires with at least one cat free. Cats win the current round when its timer expires with at least one participating cat free. This is a Cats team victory; individual rewards remain a separate, unfinished design. This supersedes the earlier unresolved Cats round-victory condition. Prior subsections retain the historical decision sequence. Round duration, phase interpretation, match points/ties, event-boundary precedence and disconnect rules are not approved by this answer.


### Single-round match supersedes four rounds

Decision status: **accepted**, user in this chat on 25 November 2026: "we should change the round, its only one round". One match is now one round with the same selected Mom, followed by results/rewards. Previous four-round and 2–2 scoring discussions above are historical and superseded. Existing role layout, rescue and both win conditions remain confirmed.

The user also asked whether newcomers should join ongoing games to avoid waiting. This is a design question, not approval of unrestricted joining. Assistant proposal: Chaos-Time-only cat admission, closed during Monster Hunt; illustrative one-minute chaos, three-minute hunt and 10–15-second results. These timing/joining rules, minimum start count and transformation trigger remain unapproved. No implementation authorized.


### Four full cycles and 16 minutes approved

Decision status: **accepted**, user on 25 November 2026. When asked to choose four short cycles totaling four minutes versus four full cycles of one minute chaos plus three minutes hunt totaling 16, user answered "16". One match contains four cycles. Each cycle has one minute of Chaos Time followed by three minutes of Monster Hunt, giving 16 minutes of scheduled active gameplay. The same player remains Mom throughout the match. Lobby, results and any additional transition time are outside those 16 minutes. This supersedes the one-cycle/four-minute flow and refines one match into four internal cycles, without restoring independent round scoring. Earlier decision subsections preserve history. Capture/anger carryover, cycle-end victory handling, resets and late joining remain unresolved. No implementation authorized.

### Any-phase joining and all-captured whole-match victory approved

Decision status: **accepted**, user in this chat on 25 November 2026: "i also approve that player can join anytime either chaos or hunt time. and yes automatically win when all cats captured". Confirmed: newcomers may join the active match as cats during either Chaos Time or Monster Hunt in any cycle, while a player slot is available within the 10-player maximum. The existing Mom remains Mom. Confirmed: Mom automatically wins and ends the entire match as soon as all participating cats are simultaneously captured; the match can finish before 16 scheduled minutes. This supersedes the previous Chaos-only cutoff recommendation and resolves the scope of Mom's all-captured victory. Earlier subsections preserve the historical sequence. The user did not explicitly settle capture carryover/reset, Cats' timeout at cycle four, safe-spawn/protection, terminal-event ordering, timer extensions, reward eligibility or reconnect handling. No implementation authorized.

### Captured cats carry across cycles until rescue

Decision status: **accepted**, user in this chat on 25 November 2026. User answered "yessss" to the explicit question whether captured cats stay captured between cycles until a teammate rescues them. Captured cats remain captured across Chaos/Hunt phase changes and between all four cycles until a teammate rescues them during the active match. A new cycle does not automatically release them. This supersedes the earlier unresolved capture-carryover status. Prior approval subsections retain chronology. Rescue location/method/timing, self-escape, anger/object resets, Cats' final timeout, reconnect rules and after-match state are not approved by this answer. No implementation authorized.


### All nine core gameplay recommendations approved

Decision status: **accepted**, user in this chat on 25 November 2026: "all that recommendation is approve". The approval applies to the nine rows in the immediately preceding assistant message, reproduced in the current Decision section and GDD Section 8.9. Conflicting earlier proposal/open statuses above are superseded; historical subsections are retained. The separate idea to keep captured players occupied was not a defined mechanic and is still open. Ready for references and scoped planning; no implementation or full MVP signoff inferred.

### Reference direction and five-map target
Accepted direction from user request on 25 November 2026: indoor circular walkable lobby reference, household exterior/interior references, map choosing/voting, at least five house-map visuals/content target, sparse edge gameplay HUD reference, and character concept generation for Orange/Black/Normal Mom/Monster Mom. Exact generated themes, names and character art require review. UI import recommendations are assistant proposals grounded in local file inspection. [[01 - Game Projects/Annoy Your Mother/Visual References and Concepts]] · [[01 - Game Projects/Annoy Your Mother/UI Template Selection]]. No gameplay implementation or new mechanics inferred from screenshot labels.

### UIverse UI Pack selected; cat body still open
Decision status: **accepted** for UIverse UI Pack selection, user on 25 November 2026. User reports import complete; no connected Studio instance available to verify. This supersedes the earlier assistant standalone-MainHUD preference, not the established minimal HUD layout direction. Body decision remains **open**: actual quadrupedal cat versus upright cat suit with visible face. Screenshot preservation and comparison do not approve either. Existing breed/round/rescue rules unchanged. [[01 - Game Projects/Annoy Your Mother/UI Template Selection]] · [[01 - Game Projects/Annoy Your Mother/Visual References and Concepts]].

### Actual four-legged cats confirmed and import observed
Decision status: **accepted**, user on 25 November 2026: "since we agreed for actual for legged cat, i will import model for it". Actual quadrupedal player body resolves the earlier open costume alternative. Imported Workspace.Cat is an observed asset candidate, not a verified playable character. UIverse pack import and Studio connection verified separately through read-only inspection. No game changes. [[01 - Game Projects/Annoy Your Mother/Research/2026-11-25 - Studio connection evidence.json]].
