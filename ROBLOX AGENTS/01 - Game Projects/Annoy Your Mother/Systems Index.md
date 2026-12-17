---
type: index
scope: project
project: Annoy Your Mother
status: draft
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# Systems Index

Design systems: mischief/interactions, Mom anger and detection, Monster Hunt, hiding and temporary capture/rescue, rounds/lobby, coins/rewards, account-wide XP/level, cat collection and hybrid abilities. Full requirements and status labels: [[01 - Game Projects/Annoy Your Mother/Game Design Document]].

Mischief drives anger and reward potential; anger creates danger; survival uses movement, hiding and abilities; rewards feed collection and shared progression. Round rules determine individual credit and team outcomes. The role layout is confirmed: exactly one player Mom and every other participant a cat, with a maximum of 10 total; the game selects Mom for the four-cycle match, using random eligible-player selection that avoids the previous Mom when another eligible player is available. Temporary capture and teammate rescue are confirmed; rescue details and reward eligibility remain TBD.

Implementation: **not-assessed**. [[01 - Game Projects/Annoy Your Mother/Technical Architecture]] · [[01 - Game Projects/Annoy Your Mother/Project Overview]].

## Confirmed round-end condition

Mom automatically wins the current round as soon as all participating cats are captured at the same time. This ends the entire match immediately. Cats rescued earlier do not count as currently captured. Rescue availability therefore lasts only while the round is active and at least one cat remains free. Exact rescue mechanics and simultaneous-event resolution remain TBD.

## Confirmed Cats round-end condition

Cats win the current round when its timer expires with at least one participating cat free. This is a Cats team victory; individual rewards remain a separate, unfinished design. Mom's all-captured victory remains immediate. The schedule is four cycles of one-minute Chaos Time and three-minute Monster Hunt. Cats win after hunt four with at least one free; simultaneous capture/rescue/timeout ordering and detailed late-join/departure eligibility remain TBD; joining during either Chaos or Hunt is confirmed.

## Four-cycle schedule

One match contains four cycles. Each cycle has one minute of Chaos Time followed by three minutes of Monster Hunt, giving 16 minutes of scheduled active gameplay. The same player remains Mom throughout the match. Lobby, results and any additional transition time are outside those 16 minutes. Captured cats carry over until teammate rescue; no cycle auto-release. Anger resets at each Chaos Time; object/ability carryover remains open. Cats win at final hunt expiry with at least one free. Mom's all-captured victory ends the whole match immediately.

## Confirmed any-phase active joining

Confirmed: newcomers may join the active match as cats during either Chaos Time or Monster Hunt in any cycle, while a player slot is available within the 10-player maximum. The existing Mom remains Mom. Detailed spawn, reconnect, reward and simultaneous-admission/final-capture handling remain open.

## Confirmed capture continuity

Captured cats remain captured across Chaos/Hunt phase changes and between all four cycles until a teammate rescues them during the active match. A new cycle does not automatically release them. This is design approval only; rescue interaction details, reconnect handling and post-match cleanup remain undefined.

## Approved core mechanics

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

Implementation not-assessed. Complete accepted rules: [[01 - Game Projects/Annoy Your Mother/Game Design Document]] Section 8.9.


## Latest development status - cat prototype, 25 November 2026

Development started with the authorized imported-cat task. This supersedes earlier inspection-only/player-integration-unimplemented statements above for this limited scope. Workspace.Cat was cloned to StarterPlayer.StarterCharacter; original model and Animate source preserved. Standard Roblox movement/camera retained. Provisional settings: speed 10, jump-power 50, camera zoom 4–14; player avatar appearance disabled. No new runtime script sources authored.

Controlled single-client tests verified spawn, movement, loaded animation tracks and motor motion, jump/landing, camera follow and new-character respawn/camera reattachment. Physical keyboard input, mobile/controller, multiplayer, obstacles and final cat gait still require review. Nineteen imported UI demo scripts were restored to their original enabled states after isolation; UI installation is still pending. No Mom, house, rounds, economy or breed selection implemented in this step.

Studio returned to Edit as requested. Changes are in the open place; no full local place copy or cloud save completed. Local baseline/configuration/helpers and final test evidence are saved. [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]] contains measurements, paths, limits and next work. The living Markdown GDD records this implementation status; historical Word snapshots are unchanged.

## Cat jump correction - 25 November 2026

Walking accepted by user; moving-jump distortion reproduced and corrected with a neutral airborne prototype pose. Unchanged imported Animate now lives at StarterPlayer.StarterCharacterScripts.Animate (Legacy/server) to survive default-controller replacement. Walk clip and physics unchanged. Controlled moving/stationary jump and respawn passed; final Edit, UI scripts restored. Custom leap, multiplayer/latency and human visual recheck remain pending. No full place/cloud save. Latest evidence and supersession details: [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]].