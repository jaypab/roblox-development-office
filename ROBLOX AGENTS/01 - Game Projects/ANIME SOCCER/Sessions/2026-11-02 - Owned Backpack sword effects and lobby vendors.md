---
type: session
scope: project
project: Blade Strikers
status: needs-review
created: 2026-11-02
updated: 2026-11-02
---

# Owned Backpack, sword effects and lobby vendors

This revision supersedes the collection/store/sale presentation in
`EDITABLE-FRONTEND.md`. The user requested an organized owned-only Backpack,
sword effects in both Backpack and Roll, and NPCs for spare sales and crates.
The user explicitly chose to turn off the old all-48-swords Studio grant.

## Implemented behavior

- Backpack has Swords and Styles collection tabs. Every visible entry must be
  owned in the server inventory snapshot. The all-swords toggle, unowned style
  prices and sword selling are removed from Backpack's reachable UI.
- Swords use a scrolling collection grid with mesh thumbnails, quantities,
  equipped badges and a selection outline. The selected sword has a larger
  live-effects showcase, rarity/copy information and Equip action. Only visible
  thumbnail meshes are loaded; they do not emit particles. Empty states exist.
- Styles show owned entries with Equip/Equipped actions. Purchases now belong
  to Shop's Breathing Styles page. The existing Robux and Daily screens remain
  unconfigured; no products or rewards were invented by this revision.
- `StudioTestSwords=false`. Fresh memory sessions start with Wooden Sword plus
  normal crate rewards; the old automatic 48-copy grant is disabled. The existing
  50,000 temporary test-coin budget is retained. Production grants are unchanged.
- Selected swords use a single client-local Workspace scene to display their
  actual imported particles, beams, lights and model. The editable transparent
  UI slot frames that scene. Window masks hide the other UI behind it; the HUD
  hides while menus are open. Only one effects scene is active. Closing or changing
  the page restores the camera and destroys the local scene. Runtime smoke
  repairs from SwordVisualConfig are applied to preview copies, too.
- Roll keeps its server-confirmed result/receipt and reel. The final reward
  becomes a large live-effects showcase with Continue. Skipping the reel does not
  discard the award. The server already owns the reward before presentation.
- Clicking the dark background absorbs input; Close X closes a menu. This avoids
  accidental dismissal/click-through during interaction and focus changes.

## Lobby NPCs and access rules

Two authored, editable R15 vendor models/stalls live in
`Workspace.BladeStrikersWorld.LobbyVendors`:

| NPC | Role | Position | Interaction |
| --- | --- | --- | --- |
| KAI | Swordsmith | (-25, 9.15, -237) | E opens spare-sword selling |
| MIRA | Crate Merchant | (25, 9.15, -237) | E opens the existing coin crate shop |

The seller lists owned swords and makes last-copy protection clear. One spare is
sold per action at the existing server catalog price; the last copy stays owned.
The HUD Shop no longer opens crates directly. Crate and sale requests require a
matching server vendor session. The server validates actor movement/position,
living character, Waiting role, nonparticipation, proximity, obstruction, session
kind, expiry and character lifetime. It revalidates on each transaction.
The client cannot grant a permit by opening a GUI or firing VendorMenu.

Prototype range 12 studs and permit duration 120 seconds are centralized in
`LobbyVendorConfig`. Native prompts use E; F/Q/Shift and the approved soccer
controls are unchanged. Prompts are suppressed locally while another menu is
open. NPCs do not count as players, practice bots, voters or team members.
The existing price/odds/power/physics rules are unchanged.

## Verification actually performed

- **52 sources compile; 10 changed/new sources exactly match Studio.**
- **31 actual sentinel label names bind to runtime code**, including dot-property
  bindings in Roll. The missing-binding sabotage is detected. These gates exclude
  generated builders from the runtime binding search.
- Fresh Studio profile displayed exactly Wooden Sword and Fire/Water/Beast.
  After purchases, native GUI assertions compared every sword/style entry's
  visibility against server ownership: six owned swords and three styles, with
  no unowned entries. HUD hidden and live effects scene active were verified.
- Native desktop captures reviewed the organized Backpack and visible Almighty
  Sword glow/particles. The reward capture is explicitly an **already-owned,
  server-confirmed reward replay**, not another award or charge. An immediate
  replay capture was initially empty because execute_luau reset its camera type;
  a deferred normal LocalScript produced the correct native view. Normal Close X
  restored Custom camera, restored HUD and left no local showcase stage.
- Actual E interaction opened Mira's crate menu. During this shared test session,
  five completed Mythic receipts awarded Unbreakable Sword, Gold Resistance,
  Blazefury, Aetherblade and Almighty Sword. The 30,000 total deduction and Roll's
  completed sequence 5 agreed with the inventory. User activity changed selections
  during checks; no old profile was restored over those changes.
- Actual E interaction opened Kai's seller page. A **temporary Studio QA spare**
  was added to Wooden Sword (1 to 2) so a real button sale could be checked.
  Native UI sale advanced sequence 5 to 6, increased coins 20,000 to 20,025 and
  returned Wooden Sword to one copy. No fake extra sword remains. Initial click
  attempts were inconclusive because the background dismissed the modal; the
  stable-background revision's real sale passed. The final source also fixes
  acknowledgement status text so it does not remain at Waiting for confirmation.
- **13 private vendor guards pass**: absent permit, valid open/authorization,
  wrong vendor, expiry, character mismatch, role, participant, invalid movement,
  death, distance, obstruction and recovery. Fixture models/actors were destroyed;
  these checks did not alter user inventory. An earlier live fixture lost its
  nearby-vendor precondition during concurrent interaction; it is not a pass.
- Actual client purchase with a locally opened crate GUI but no vendor permit
  was rejected, coins unchanged, with `Talk to MIRA ... first` in the crate menu.
  A structured failure clears its pending UI purchase instead of hanging until
  timeout. Native Shop opens the style store; the old crate button and all-swords
  toggle are hidden.
- Final startup log has no production errors. The last normal Play session is
  left running for user review, with a single client. No multiplayer launch.

The latest Studio inventory was captured with transactions briefly frozen for
the source restart, then carried into a fresh **memory-only** session with guards
against overwriting any newer user transaction. It retains six swords, three
styles, sequence 6 and 20,025 coins. The restoration script was removed from the
Edit tree; the final carry was injected only into the running Server and destroyed
itself. It will not regrant these items on future Play runs. This is **not cloud
persistence**, an API-access change or a production grant mechanism.

Imported MainHUD remains 1,627 descendants; Lootbox 249; VFX library 3,839.
All five authored StarterGui interfaces still contain zero source scripts.
The native collection/NPCs remain editable. Menus' old compact template is archived
because it no longer matches this revised layout; PC remains the selected target.
Do not claim previous procedural layout checks certify the new native collection.
Mobile/gamepad, all-weapon visual review, prolonged performance and real networking
remain open. No publishing or cloud-save completion claim.

## Sources, artifacts and maintenance

Active changes: Client MenuController, SwordPreview, SwordShowcase, RollReveal,
Controller, CrateController; Server Game and LobbyVendors; Shared LobbyVendorConfig
and ProgressionConfig. These are the 10 source matches above.

Editable GUIs are in StarterGui; NPCs are in Workspace. Reproducible authoring
scripts are `tools/refine_owned_menus.luau`, `install_lobby_vendors.luau` and
`adapt_owned_roll.py`. Construction guards intentionally refuse to overwrite
existing native refinements. Do not rerun full builders over user edits.

Backup: `ServerStorage.BladeStrikersArchive.BeforeOwnedMenusVendors20261102` and
`exports/qa/backups/pre-owned-menu-vendors-2026-11-02.json`.
Evidence: `exports/qa/owned-menu-vendors-2026-11-02.json`;
fixtures `tools/qa/verify_vendor_guards.luau` and OwnedMenuVendorProbe.server.luau.
Native images: `assets/ui/Frontend/review/Owned-Backpack-Desktop.jpg` and
`Owned-Reward-Effects-Desktop.jpg`.

Existing profile-session-race work from the separate review remains untouched.
General native-effect reference: https://create.roblox.com/docs/effects
(accessed 2 November 2026). The actual model/texture appearance was checked in
Studio rather than inferred from documentation.
