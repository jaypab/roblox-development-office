---
type: source-analysis
scope: project
project: Annoy Your Mother
status: draft
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# UI UX Documentation

## Observed reference 1
Blade Strikers screenshot visibly shows a walkable 3D space, stations, leaderboards, a wheel and HUD buttons. Text includes unbound placeholders. No gameplay, queue, teleport or countdown behavior was observed from this still image.
![[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Lobby references/REF-001 - Blade Strikers walkable lobby.png]]

## Observed reference 2
Prop Hunt screenshot visibly shows a logo and Play, Settings and Credits buttons against a 3D backdrop. What Play does is unknown; the image cannot establish whether there is a later walkable lobby or global queue.
![[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Lobby references/REF-002 - Prop Hunt main menu.png]]

## Confirmed lobby presentation
The user approved a walkable lobby on 25 November 2026: "hmmm ill go with the walkable lobby". Cat theming, cat selection, progression viewing and shared waiting are proposed details. Keeping the lobby in the same running server remains the architecture recommendation. An optional entry menu is unapproved. Presentation choice and matchmaking architecture are separate decisions. Reference stations, spin systems, daily rewards and shops are not automatically in scope.

Proposed flow: join → choose cat → countdown at four eligible players → house match → four Chaos/Hunt cycles → results/rewards → lobby. Four cycles totaling 16 active minutes are confirmed, with the same game-selected Mom throughout: one-minute Chaos Time and three-minute Monster Hunt each. Any-phase active joining is confirmed. Minimum four players and 30-second countdown are confirmed. Safe joining and three-second capture protection are confirmed; exact spawn placement and reward/reconnect details remain open.

[[01 - Game Projects/Annoy Your Mother/Game Design Document]] · [[01 - Game Projects/Annoy Your Mother/Research/Source Inventory]] · [[01 - Game Projects/Annoy Your Mother/Decisions/2026-11-25 - Multiplayer capacity and lobby options]].

## Results and catch-reward reference

User-supplied REF-003 shows a Chasers Win banner, MVP/Survival/Catches tabs, a podium-style ranking, XP/coin reward feedback and a level progress bar. This still image does not establish catch-credit calculations or implementation behavior. User direction: Mom remains for the four-cycle match and is rewarded based on catches.

Proposed adaptation: Mom Wins or Cats Win, Mom catch total, player contributions and an itemized reward summary. Exact tab/podium arrangement, currency numbers, XP multipliers, bonus rules, progression track and next-map voting remain unapproved.

![[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Results reference/REF-003 - Catch rewards and match results.png]]

## Confirmed active-match joining

Confirmed: newcomers may join the active match as cats during either Chaos Time or Monster Hunt in any cycle, while a player slot is available within the 10-player maximum. The existing Mom remains Mom. The earlier Chaos-only cutoff recommendation is superseded. Four cycles remain confirmed; Mom wins the whole match immediately on all cats captured. Entry-screen text, safe-spawn feedback, terminal-result timing and late-arrival reward presentation remain TBD.

## Approved interaction requirements

Show a three-second hold interaction to rescue one cat from a designated carrier. Newly joining/rescued cats have three seconds of capture protection. Monster Mom has a short-range grab with cooldown feedback; Normal Mom cannot capture. Show anger restarting each Chaos Time, final-hunt win results and participation-only outcome on Mom departure. Exact layout, art, audio, input mapping and feedback effects remain to be selected from references; no UI is implemented.

## Latest lobby, voting and HUD references
User supplied REF-004 indoor circular lobby, REF-007 thumbnail map voting and REF-008 minimal edge HUD. This refines presentation direction; exact menu layout, map candidate count/vote timing/ties, camera mode and controls remain open. Source screenshot mechanics such as infinite lives, push/banana items, flashlight, slide and BPM do not become game requirements. Original earlier lobby/menu screenshots remain historical references.

[[01 - Game Projects/Annoy Your Mother/Visual References and Concepts]] · [[01 - Game Projects/Annoy Your Mother/UI Template Selection]]. Proposed adaptation uses existing local coin/paw/settings/protection/interact icons, MainHUD pieces and card-panel components; no UI implemented.
