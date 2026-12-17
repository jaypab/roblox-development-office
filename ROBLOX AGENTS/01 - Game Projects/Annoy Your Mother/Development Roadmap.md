---
type: guide
scope: project
project: Annoy Your Mother
status: draft
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# Annoy Your Mother Development Roadmap

Build one complete, enjoyable house match first, then expand to the five-house content target. The sequence below is the proposed delivery plan based on approved game rules. Milestone completion requires its checks to pass; listing future work does not mark it implemented. Dates can be assigned after the first playable establishes actual build and testing effort.

## Current position

As of 25 November 2026, the imported four-legged cat spawns as the player, with controlled walking, jumping, camera follow and respawn checks recorded. The user accepted walking. A neutral airborne pose corrects the reported moving-jump distortion; user review of that correction remains pending. A custom cat leap is still needed for final animation polish.

The imported animation controller currently runs as a Legacy/server Script through StarterCharacterScripts. Its multiplayer responsiveness and eventual client animation setup need verification. Original Cat and UI source models are preserved. UIverse UI Pack is imported, but the game HUD is not integrated. Five house and four character concept sheets exist; actual house maps and Mom gameplay are not built.

Local setup helpers and test evidence exist. A complete saved place checkpoint has not been verified. The earlier generic roadmap and historical implementation notes are superseded by this plan where their current-state descriptions differ.

## Approved game rules to preserve

| Area | Requirement |
| --- | --- |
| Players | Maximum 10; exactly 1 human Mom and the remaining participants cats. At 4 players: 1 Mom and 3 cats. |
| Start | Minimum 4 eligible players; 30-second countdown. |
| Mom selection | Random eligible player; avoid the previous Mom when another eligible player is available. Same Mom throughout the match. |
| Match timing | Four cycles, each 60 seconds Chaos and 180 seconds Hunt: 16 scheduled active minutes. Lobby, voting and results are additional. |
| Capture | Normal Mom cannot capture. Monster Mom uses a short-range grab with cooldown. |
| Victory | All participating cats simultaneously captured ends the match immediately for Mom. At least one free cat after the fourth Hunt gives Cats victory. |
| Rescue | Teammate holds a 3-second rescue interaction at a cat carrier. Captures persist between cycles until rescue. |
| Protection | Joining and rescued cats receive 3 seconds of capture protection. |
| Joining | Cats may enter during either phase within capacity; safe spawn, no timer reset or extension. |
| Anger | Resets each Chaos phase; more anger increases reward potential and upcoming hunt difficulty. Exact curves remain open. |
| Progression | Free starter Orange Cat; Black Cat unlocked using earned coins. XP, abilities and catch-based Mom rewards are part of the design; values remain open. |
| Departures | Mom leaving ends the match with no winning side and eligible participation rewards. Rejoining cats retain capture state. |
| Presentation | Walkable indoor lobby, UIverse UI Pack, map voting, at least five house maps and actual four-legged cats. |

## Milestone sequence

| Stage | Deliverable | Depends on | Current status |
| --- | --- | --- | --- |
| 0 | Stable cat prototype and recoverable project | Existing prototype | In progress |
| 1 | One playable house blockout and Mom test rig | 0 | Planned |
| 2 | Multiplayer roles and four-cycle match controller | 1 | Planned |
| 3 | Mischief interactions and anger | 2 | Planned |
| 4 | Capture, carriers, rescue and victory | 2–3 | Planned |
| 5 | Joining, departures and complete first-house playtest | 4 | Planned |
| 6 | Walkable lobby, voting and UIverse integration | 5 | Planned |
| 7 | Results, rewards, progression and saving | 5–6 | Planned |
| 8 | Five finished houses and presentation polish | 5–7 | Planned |
| 9 | Release testing and launch preparation | 8 | Planned |

### Stage 0 Stabilize the player and project

- Review the corrected moving jump in normal play; test camera, obstacles and controls on intended devices.
- Record cat body dimensions, collision behavior and movement settings for map construction. Final animation quality remains a separate task.
- Test the imported animation controller with multiple clients and choose the final client animation setup before expanding character systems.
- Create and verify a full place checkpoint, source baseline and restore procedure.
- Configure the local code project and required build, logic, lint and formatting checks before authoring gameplay scripts. Tools were not found in the earlier inspection; setup remains pending.

Completion check: a fresh session can restore the project, spawn and respawn the cat, walk and jump without the reported distortion, and show consistent animation to another client. Required code checks run successfully on the initial project before new gameplay logic is added.

### Stage 1 Build the first house blockout

Use the Victorian exterior and furnished-house references to guide one test house. Its precise room count and floor plan remain to be selected. Start with simple geometry and a temporary waiting area; finish the decorated lobby later.

- Build connected rooms, chase routes, cat-sized hiding areas and Mom-sized passages around measured character dimensions.
- Mark safe cat entry points, Mom start, carrier locations and mischief-object locations.
- Add temporary Normal Mom and Monster Mom representations with readable scale and collision. Final art is not required to test routes.
- Test each intended route with both bodies, including exits from hiding areas and carrier access.

Completion check: cats and Mom can traverse every intended route, spawns are usable, hiding areas have usable exits, and players cannot leave the intended map. Layout supports both the minimum 3 cats and the maximum 9 cats without known trapping or spawn obstruction.

### Stage 2 Implement roles and the match controller

- Build waiting, countdown, role selection, Chaos, Hunt, results and reset states with a minimal debug HUD.
- Enforce capacity and exactly one Mom; distribute all other active participants as cats.
- Implement four 60/180-second cycles, keeping the same Mom and transforming between normal and monster forms.
- Keep match state and outcome decisions on the server. Clear match-specific state when returning to the next match.

Completion check: sessions at 4 and 10 participants produce the correct roles and phase order. Full production timing completes correctly; testing may use a separate accelerated configuration. No duplicate phase starts or overlapping matches. Decide AFK eligibility and countdown cancellation behavior before implementing those paths.

### Stage 3 Add cat mischief and anger

Proposed first interaction set: knock over an object, scratch furniture and steal food. These come from the GDD's prototype suggestions; exact objects and effects need selection.

- Give each action clear feedback, interaction range, repeat limits and provisional anger/score values.
- Reset anger at each Chaos start; preserve the approved phase duration.
- Connect anger to clearly readable hunt difficulty and reward inputs using tunable values.
- Give the Mom player useful Chaos-phase feedback and activity. Normal Mom still cannot capture.

Completion check: intended interactions work for multiple cats, invalid or repeated requests cannot award unlimited credit, and anger visibly affects the next hunt as configured. Players can explain what creates anger and what greater anger changes.

### Stage 4 Add capture and rescue

- Implement Monster Mom's grab with agreed reach, cooldown, target validation and protection handling.
- Put captured cats into designated carriers with a clear captured state and teammate rescue prompt.
- Implement the 3-second rescue hold and 3-second post-rescue protection.
- Preserve capture between cycles; release it through rescue or match cleanup.
- Resolve all-captured Mom victory immediately and Cats victory after the fourth Hunt.

Completion check: Normal Mom cannot catch; protected cats cannot be caught; rescue returns a cat to play; new cycles do not release captured cats; both whole-match outcomes work. Test simultaneous captures/rescues, cancelled rescues and competing grab attempts. Carrier capacity, interruption rules and repeat-catch credit must be defined first.

### Stage 5 Finish the first playable house match

- Admit cats safely during Chaos or Hunt within capacity; apply protection and preserve phase timers.
- Retain capture on reconnect according to an agreed reconnect window.
- Handle Mom leaving with a no-winner result; define cat departures, empty-cat rosters and match-ending event priority.
- Test back-to-back matches with 4, intermediate and 10 participants, including a late join near the final capture.
- Play the complete loop with temporary scores and result feedback before connecting permanent currency.

Completion check: a group can complete a full 16-minute scheduled match or trigger an early Mom win, then start another match cleanly. Joining, capture, rescue and departure events cannot produce duplicate results or an invalid roster. Record fun, pacing and balance findings separately from technical pass/fail results.

This is the first playable checkpoint: one house, one Mom, cats, mischief, anger, all four cycles, capture/rescue and clear match outcomes.

### Stage 6 Build the lobby and player interface

- Build the approved walkable indoor lobby with clear cat selection, play/waiting status and map voting access.
- Adapt the imported UIverse source pack to the game's real state; replace demo behavior where needed while preserving the source models.
- Add phase timer, cycle count, role, anger, free/captured cat count, abilities/cooldowns, rescue progress and protection feedback.
- Build map-vote cards based on the supplied reference. Test with at least two valid map choices before the complete set is available.
- Add touch-friendly interaction controls and readable keyboard/controller prompts for the devices selected for release.

Completion check: players can find their next action without developer guidance. Voting selects a usable map, vote ties/missing votes have defined behavior, and the HUD reflects server state on spawn, join, capture, rescue and phase changes. UI remains readable at target screen sizes.

### Stage 7 Add results and progression

- Present Cats/Mom victory or no-winner results, individual statistics and XP/coin breakdowns using the results reference.
- Reward cats for eligible activity and Mom for valid catches and other selected contributions. Define anti-farming and partial-match eligibility before paying currency.
- Grant Orange Cat by default, unlock Black Cat with coins, and restore the selected cat on later sessions.
- Implement the first approved breed abilities and XP unlocks; decide whether abilities are shared or breed-specific before expanding the set.
- Save progression and make match settlement safe to retry without paying twice.

Completion check: cat and Mom payouts match the recorded rules, each match pays at most once, purchases/unlocks persist, and interrupted saving does not silently erase established progress. Test late arrivals, repeat catches, Mom departure and reconnects. Prices, reward curves and unlock thresholds remain provisional until balanced.

### Stage 8 Finish the five-house content set

Expand after the first house loop is stable. Proposed themes from the existing concepts are Lavender Victorian, Sunflower Farmhouse, Brick Townhouse, Seaside Villa and Woodland Chalet. Names and individual themes still await selection; the minimum five-house target remains confirmed.

- Give each house a distinct route structure, hiding opportunities and mischief placements rather than changing decoration alone.
- Verify entry points, carriers, camera clearance, cat/Mom routes and performance for each map before enabling it in voting.
- Finish Orange/Black appearance, Normal/Monster Mom visuals, custom quadruped animations, transformation, audio and interaction effects.
- Tune chase readability and lighting without hiding essential gameplay information.

Completion check: five playable house maps are available through voting, each supports the same complete rules, and each has passed route, multiplayer and performance checks. Concepts alone do not count as delivered maps.

### Stage 9 Test for release

- Repeat full-session testing across intended devices and player counts; include slow connections, reconnects and extended sessions.
- Check movement/animation replication, grab fairness, reward security, saving, map resets, UI and performance.
- Run private group playtests and fix recorded release-blocking defects.
- Prepare the final saved/versioned checkpoint, onboarding, game description, thumbnails and release settings.

Completion check: all prior milestone checks pass, no known release-blocking defects remain, the five-map scope is delivered, and a fresh release session works from join through rewards and replay. Publishing is a separate final action after the release build is reviewable.

## Decisions to make when their stage begins

| Before | Open decisions |
| --- | --- |
| 1 | First-house floor plan, cat/Mom scale and movement limits, safe spawn and carrier layout. |
| 2 | Eligible/AFK players, countdown drops, lobby-to-match flow and initial server/place arrangement. Walkable lobby does not itself decide separate-place or global matchmaking architecture. |
| 3 | Initial mischief objects, Normal Mom Chaos activity, anger gains/cap and hunt-difficulty effects. |
| 4 | Grab reach/cooldown/hit rules, carrier capacity, rescue range/interruption, camping counterplay and repeat-catch credit. |
| 5 | Cat disconnects, reconnect window, empty roster, last-capture versus join/rescue/timeout ordering and object/ability cycle resets. |
| 6 | Voting duration/ties/AFK behavior and final HUD/input arrangements. |
| 7 | XP/coin formulas, anger reward curve, late-player participation, Black Cat price and breed/ability unlock rules. |
| 8–9 | Final map themes, animation/art sign-off, supported devices and measurable release performance targets. |

## Immediate next work

1. Review the corrected moving jump and record the outcome.
2. Establish the saved place/source checkpoint and code tooling baseline.
3. Measure the cat and scope the first house blockout plus temporary Mom rig.

Stage 0 is in progress. Stages 1–9 remain planned; the next milestone is a tested first house, not a finished five-map game.

## Evidence and related notes

- [[01 - Game Projects/Annoy Your Mother/Game Design Document]] — approved design, especially Section 8.9; later accepted rules override earlier proposals.
- [[01 - Game Projects/Annoy Your Mother/Current State]] and [[01 - Game Projects/Annoy Your Mother/Feature Backlog]] — implementation status and remaining work.
- [[01 - Game Projects/Annoy Your Mother/Sessions/2026-11-25 - Playable cat movement prototype]] — scoped implementation and follow-up correction.
- [[01 - Game Projects/Annoy Your Mother/Research/2026-11-25 - Cat moving jump fix.json]] — controlled test evidence and limitations.
- [[01 - Game Projects/Annoy Your Mother/Visual References and Concepts]] and [[01 - Game Projects/Annoy Your Mother/UI Template Selection]] — supplied references, proposed concepts and imported UI choice.

This planning update does not modify Studio or revise approved gameplay rules. Historical Word GDD snapshots remain unchanged.
