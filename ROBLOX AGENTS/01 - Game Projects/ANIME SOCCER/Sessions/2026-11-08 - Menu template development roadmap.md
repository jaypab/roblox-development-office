---
type: roadmap
project: Blade Strikers
status: implemented-in-studio
created: 2026-11-08
updated: 2026-11-08
---

# Player menus: use the UIverse templates with our content

## Latest user direction

This session is notes and development preparation only. Do not implement the
menu rebuild until the user asks to begin development. The user's correction
"with our" means the pack's menus with OUR Blade Strikers content inside them.

The user rejected the current player-menu presentation, including the previous
UIverse refinement. It applied a decorative skin to the old layouts instead of
adapting the pack's actual menu compositions. The earlier compile/functionality
checks are historical evidence, not visual approval. This roadmap supersedes
that visual approach; preserve its working behavior and original backups.

Use the supplied Rebirth, Store and Teleport screenshots as visual references:
compact windows, prominent icon/title headers, dark studded bodies, consistent
black outlines with light inner edges, bold readable lettering, saturated cards,
clear content groups and large green actions. Preserve the pack's composition
and proportions where they suit the content. Do not merely add another texture,
universal purple header or gradient to the old menu rectangles. Rebirth is a
layout reference, not a request to add a rebirth mechanic.

## Scope and boundaries

Cover all player-facing menu windows: Backpack Swords/Styles/Skills, Settings,
Daily Login, Swordsmith/selling, sword crates and odds, breathing/style shops,
skill shop, donations, Free Spin/odds, Practice Coach/map selection, map voting,
match results and roll/reveal menu controls. Inventory the actual current pages
before development; previous documentation groups these under ten ScreenGuis.

The original HUD, navigation buttons, admin/staff menus and gameplay overlays
remain outside this rebuild. Preserve currency, ownership, prices, cooldowns,
claim/purchase/equip rules, server validation and selected persistence transport.
Preserve the working reward-wallet visibility fix and arena transition behavior.
Do not introduce sample pack features, demo economy scripts or new products.
Tutorial, NPC/chest world polish and public bot-match work are separate backlog
items, not part of this menu-only preparation.

## Asset baseline

- Local icon library: C:/roblox stuff/assets/UI Icon Pack.
- Existing imported template reference: UIverse UI Pack / StarterGui / MainHUD,
  as recorded in docs/UIVERSE-MENU-REFINEMENT.md.
- Existing adaptation: src/Client/UIverseMenus.luau and
  assets/ui/UIverseMenus/spec.json. These describe the rejected skin approach;
  inspect current live counterparts before deciding what to retain or replace.
- Local source files found: FULL HUD UI PACK Simulator (1).rbxl and
  UIverse Ready to Use HUD Kit Free.rbxm. Their binary menu hierarchies were not
  decoded in this preparation session.

The icon directory inventory found 47 Menu Buttons, 13 Frames & Backgrounds,
54 Currency, 11 Controls & Actions, 37 Items, 17 Luck & Boosts and 23 Gamepass
images, alongside Eggs, Rank, Emoji and Keyboard collections. Filenames include
Backpack_Glossy, Settings_Glossy, Gift_Glossy, Trophy_Glossy, colored tiles and
button bars. Inventory counts prove availability, not suitability or upload.
Do not mix unrelated icon families simply because they are available.

Use matching pack artwork first. Generate a background or supporting illustration
only if a specific missing asset is identified. Generated art should contain no
button text, prices or interactive controls; build those as editable Roblox UI.
Review generated art beside the pack before upload. Record asset provenance and
Roblox image IDs; an existing local PNG is not an uploaded game asset.

## Development sequence

| Phase | Work | Reviewable result |
|---|---|---|
| 1. Audit | Inspect the original pack's complete menus and the newest live player GUIs/controllers. Capture reference screenshots, dimensions, fonts, layouts, textures and binding paths. Identify duplicated skins and obsolete decorations. | Screen inventory, source/GUI baselines and menu-to-template mapping. |
| 2. Representative menu | Adapt the pack's Store composition for one real shop, retaining our real items, previews, prices and actions. Use its shell, cards, icon/title spacing and action hierarchy as a whole. | One functional editor preview with our content, compared beside the original pack. |
| 3. Visual direction review | Review that representative menu with the user before propagating its treatment. The pack choice is already authorized; this checkpoint evaluates the concrete adaptation. | A settled composition that can guide the remaining windows. |
| 4. Collections and shops | Apply matching pack inventory/store structures to Backpack, skills, styles, sword crates/odds and Swordsmith. Include owned, equipped, locked, unavailable and insufficient-coins states. | Consistent collections and commerce menus with working bindings. |
| 5. Remaining menus | Adapt Settings, Daily, Free Spin/odds, donations, Practice Coach/maps, voting/results and reveal controls. Preserve the actual wheel/reel and 3D previews where required. | All player-menu pages follow the same pack language. |
| 6. Integration and QA | Verify layouts, navigation, responsive behavior, server-result states and regression boundaries. Remove obsolete duplicate decoration only after checking references. | Source readbacks, screenshots, scoped test evidence and updated handoff. |

## Initial template mapping to verify

| Our content | Pack composition to start from |
|---|---|
| Style/skill/crate shops and donations | Store: clear product cards, item art, brief descriptions and price/action area. |
| Backpack and Swordsmith | Inventory/index structures: collection grid plus selection/details and appropriate equip/sell action. |
| Practice arena selection | Teleport: readable destination cards with our map names/art and Practice action. Retain all six maps; use scrolling if needed. |
| Settings and Daily | Their corresponding pack pages, if present; inspect originals before choosing a substitute. |
| Free Spin and reveal | Corresponding pack shell and controls around the working wheel/reel, with real rewards and readable outcome information. |
| Voting and results | Pack shell/card vocabulary with our map choices, teams, scores, awards and confirmed reward breakdown. No invented pack mechanic. |

These mappings are preparation choices to validate against the actual source
pack. They are not claims that every named source page has been inspected.

## Acceptance criteria for development

1. A comparison with the original pack makes the shared composition obvious:
   header/icon scale, shell proportions, card hierarchy, outlines and actions.
2. The content is ours: real swords, styles, skills, maps, prices and rewards.
   No sample rebirth/pet/magnet content, fake purchases or invented benefits.
3. Every menu has a clear primary task, readable body text and enough spacing.
   Shorten crowded copy rather than shrinking it into unreadable labels.
4. Icons use a coherent family. Rarity/owned/equipped states remain meaningful;
   strong color is used purposefully rather than giving every surface one tint.
5. The pack's input targets/controllers are not imported blindly. Preserve or
   deliberately map our existing binding paths and prove each action still works.
6. No overlapping text, clipped preview, hidden action or off-screen close button
   in checked desktop and mobile landscape layouts. Record the actual device coverage.
7. HUD/admin fingerprints remain unchanged. Purchases/claims use existing server
   confirmation and retry safeguards; do not spend the user's wallet for QA.
8. Original imported assets remain archived. Merge the newest live behavior before
   guarded source writes. One-client Studio testing only; no publish without request.

## Preparation completed and remaining limits

Read the supplied screenshots, the existing menu adapter/spec, current GDD and
menu refinement notes. Inventoried the local icon folders and located pack files.
Studio reported no place open, so no current native menu tree was inspected or
changed. No game source, GUI, image asset, upload or runtime behavior was changed.
No images were generated and no gameplay tests were run for this notes-only task.

Next development action, when requested: open place98732023665160, inspect the
original Store and current skill/style shop side by side, then prepare one faithful
pack-template adaptation with our content before rebuilding the remaining menus.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
