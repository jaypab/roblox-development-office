---
type: roadmap
project: Blade Strikers
status: implemented-in-studio
created: 2026-11-09
---

# Blade Strikers development roadmap

This plan captures all five items from the first player feedback and the requested NPC and crate direction. Each phase is proposed development work. Implementation starts when requested.

| Order | Feedback | Planned outcome |
|---|---|---|
| 1 | Solo and fewer-player play | A new player can start practice from the lobby while waiting for a match. |
| 2 | Tutorial | A short, skippable drill teaches the core soccer controls and ends with a goal. |
| 3 | NPC enhancement | Five imported characters replace the current lobby NPC visuals, with their character names on signs and interactions. |
| 4 | Chest area refinement | Three player-facing crate displays have readable names, prices and custom interactions. |
| 5 | Player menu enhancement | All player menu windows use UIverse layouts filled with Blade Strikers content. |

## 1. Solo and fewer-player play

- Put a clear **Practice While You Wait** action in the lobby arrival flow. Connect it to the existing private practice flow through a validated public entry path. The Practice Coach remains a world entry point.
- Reuse the current private arena, ball and optional return-pass partners. Give players a clear exit and a smooth handoff if they are selected for a normal match.
- Preserve the six-player normal match requirement, voting and reward rules. Solo practice gives no coins or wins. The existing admin Lobby Bots option remains separate. Evaluate a public bot-match option later if practice alone falls short.
- Acceptance: A fresh solo player can find the action, get onto the pitch, play and return without staff access. Test the waiting-to-match handoff separately.

## 2. Playable tutorial

- Offer **Learn the Basics** from the first-join practice choice, with Skip and Replay available.
- Use the practice pitch and a return-pass partner. Teach **control the ball → pass → shoot → dash → score** through one short instruction at a time. Confirm each step from the actual game action and show the player's current input binding.
- Acceptance: A first-time player can finish the drill or skip straight to free practice. Leaving, respawning and match selection exit the drill cleanly. Tutorial activity follows practice reward rules.

## 3. NPC enhancement

The five imported rigs were verified in place **98732023665160** and assigned to the existing stations. Signs, menu titles and prompts use the station roles.

| Station | Player-facing name and role |
|---|---|
| Breathing shop | **Style Merchant** · Breathing Shop |
| Featured showcase | **Featured Style** · Thunder |
| Starter showcase | **Starter Style** · Fire |
| Spare sword vendor | **Swordsmith** · Sell Spare Swords |
| Private practice | **Practice Coach** · Private Training |

- Adapt visual copies of the imported R6 rigs. Align feet, facing and interaction range at the existing stations. Give each character a distinct pose or lightweight idle after checking the rig and available animation. Retain style and item names as separate content labels.
- Keep stable interaction IDs and lookup paths where possible. Audit any model rename first, especially the Practice Coach path used to create pass partners. Keep vendor routing, profile checks and practice permissions attached to the correct roles.
- The imported models contain embedded scripts, including combat AI, respawn and currency scripts on several rigs. Preserve the originals in the archive and build sanitized copies with only reviewed visual behavior.
- Acceptance: The five names and roles read clearly on approach. The starter and featured showcases display Fire and Thunder. Style Merchant, Swordsmith and Practice Coach open the correct flows. Practice pass partners still work.

## 4. Crate area refinement

The reference screenshot shows three large chests on distinct colored display pads, facing the approach, with short names directly overhead and an interaction that appears nearby. Use that staging for our **Training**, **Elite** and **Mythic** crates.

- Arrange the three chests as a coherent row with even spacing, consistent scale and clear sightlines. Point the front and lock toward the path players take into the area. Give each tier a distinct pad accent and readable name. Put its price and available actions close to the chest.
- Build a custom prompt appearance for **Open Crate** and **View Odds**, with input hints for supported devices. Keep the existing prompt routing, distance checks, configured prices, odds and transaction safeguards.
- **Animation confirmed by inspection.** The original archived crate library contains three rigs with an Animator, a hinge joint and a saved KeyframeSequence. The corresponding clips in `ReplicatedStorage.BladeStrikersAssets.CrateOpening.Clips` each contain **157 keyframes over about 2.6 seconds**, with Root, Base and Hinge poses. `src/Client/CrateRevealScene.luau` already samples those clips for the reward reveal. The three current lobby display stands have no animation rig.
- Preview the authored motion on an isolated display copy first. If it fits the lobby, use a short local lid preview on approach or inspection, with a static fallback for reduced effects. Keep the purchased reward reveal tied to the existing server-confirmed result. Inspect the tier-to-rig mapping and check for lid clipping before choosing the preview.
- Acceptance: A player can distinguish all three tiers, read the price, inspect odds and reach the intended action. The display animation and reward reveal can each run without granting or charging anything during QA.

## 5. Player menu enhancement

- Use the actual UIverse window layouts, cards, spacing and action hierarchy with our real items, prices, maps and settings. Use matching artwork from `C:/roblox stuff/assets/UI Icon Pack` and generate supporting art only for a specific gap.
- Review one representative shop against the pack before extending the layout to the other player windows. Scope includes Backpack, Daily, Settings, shops, Swordsmith, odds, donations, Free Spin, practice maps, voting, results and reveal controls. HUD and admin menus are outside this phase.
- Acceptance: Existing menu actions still work and layouts remain readable on desktop and on phones in landscape, the supported mobile orientation. Preserve reward and arena transition behavior. See the [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-08 - Menu template development roadmap]].

## Development checks

Use the latest live place sources and preserve the archived originals. Run future Studio checks with one client and the approved bot setup. Verify the new-player flow before polishing the shop and crate area. This preparation used read-only Studio inspection and source review. No models, names, animations or interactions were changed.



## 9 November correction

Player-facing NPC text uses station roles. Imported names in the original mapping are asset identifiers. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-09 - Roadmap development progress]]
