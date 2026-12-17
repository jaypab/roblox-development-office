---
type: session
scope: project
project: Blade Strikers
status: needs-review
created: 2026-11-02
updated: 2026-11-02
---

# Editable lobby and arena GUIs

Implemented in place **98732023665160**, with desktop visual/interaction checks.
This is the first editable GUI pass, awaiting the user's appearance review.
No game publishing or cloud-save completion is claimed.

## Where to refine in Studio

All five interfaces are actual **StarterGui** ScreenGuis, with zero embedded
source scripts. Edit their objects in **Edit mode**, rather than PlayerGui during
Play. Keep names used by controllers; drag/resize/recolor objects and replace
Image properties freely. Gameplay labels are updated from server attributes.

| ScreenGui | Editable content |
| --- | --- |
| `BladeStrikersHUD` | `CanvasFrame.LobbyPage` navigation, wallet/loadout/waiting; `ArenaPage` scoreboard, charge, possession, hints and Studio practice buttons; `LobbyPanel` voting |
| `BladeStrikersMenus` | `CanvasFrame.MenuShell.Face` header/tabs; `MenuContent` contains SwordsPage, StylesPage, CratesPage, RobuxPage, DailyPage, SettingsPage |
| `BladeStrikersCrates` | Five crate cards, their buttons/art, exact-odds drawer |
| `BladeStrikersRoll` | Existing reel/CardTemplate, pointers and reward popup |
| `BladeStrikersPracticeSetup` | AI/arena practice setup window |

For hidden menus, temporarily enable the ScreenGui and the desired page while
editing, then restore its default disabled state before testing. LobbyPage is the
default editor preview. ArenaPage and LobbyPanel start hidden. Do not enable both
lobby and arena pages for the final saved defaults.

Runtime controllers bind existing objects; they do **not** rebuild the UI at
startup or inventory refresh. `CanvasFrame` is a 1280x720 design canvas whose
UIScale fits the available ScreenGui area. Authored child geometry is retained
on desktop. `CompactLayout` is an editable, hidden geometry template for narrower
viewports; marked overrides are applied to the same bound objects, without
duplicating runtime button connections. Mobile/gamepad development remains
deferred per the user's later project instruction. Do not claim compact/device
sign-off from the desktop evidence.

## Connected functionality

- MainHUD supplies the preserved stud/gradient lobby button assets. Backpack
  combines Swords and Styles tabs. The bag glyph is drawn; other navigation icons
  reuse imported assets.
- Lootbox supplies menu background, cyan header, red close artwork, cards and
  coin purchase artwork. Its originals are not modified.
- Swords bind existing ownership, counts, preview, equip and spare-sale actions.
  Styles bind all 15 existing style entries, server prices/unlocks/equipment.
- Shop exposes existing coin crates and a separate Robux-items tab. Daily Login
  opens its own screen. **Robux products, IDs/prices, daily reward schedule and
  claim backend are not configured**; these screens state that they are unavailable.
  No invented purchase/reward endpoint or product ID was added.
- Existing server crate result/receipt flow and Roll select the actual reward;
  UI changes do not choose rewards or change prices, odds, power or physics.
- Settings currently toggles the arena's control hints locally.
- Phase/role changes switch lobby and arena presentation. Existing voting,
  waiting minimums, AI practice, possession and shot/charge controls remain wired.
- All menu/roll/practice modal predicates gate actions. Shift is ignored while a
  modal is open so opening a menu cannot change the saved lock preference.

The optional local icon pack was inspected. The MCP upload could not fetch its
localhost URLs; the local-file route only accepts HTTP URLs, and Open Cloud
credentials were absent. No successful icon upload or new image ID is claimed.
The delivered UI uses imported images and the drawn bag instead.

## Actual evidence

- Final **49 Studio sources compile**, seven changed/added UI sources exactly
  match disk. Native StarterGui counts are 646 HUD, 525 Menus, 271 Crates,
  162 Roll, 120 PracticeSetup descendants, including hidden compact templates.
  All five contain zero LuaSourceContainers. Original MainHUD remains 1,627
  descendants; original Lootbox remains 249.
- Strict skill layout checks: LobbyLayout, ArenaLayout, VoteLayout and shared
  MenuLayout have zero failures/warnings across the checker's four viewports.
  These are procedural layout checks, not full native mobile certification.
- Actual desktop captures reviewed lobby, Backpack/Swords, 15-style scrolling
  collection and arena practice HUD. Final captures are in
  `assets/ui/Frontend/review/Backpack-Desktop.jpg` and `Arena-Desktop.jpg`.
- Actual UI input equipped Water and reflected EQUIPPED. Shop to Crates and
  View Odds opened; the odds drawer contained the server catalog's 1,160-character
  listing. A Training purchase charged 250 (50,000 to 49,750), awarded a second
  Coal Sphere in its server receipt, and entered Roll; Skip input was exercised.
  Later user activity changed equipment/purchases; no older profile was restored.
- Actual practice start displayed Playing/Practice, hid LobbyPage and showed
  ArenaPage, score/timer, style and current ball owner. Final startup log had no
  runtime startup errors. A diagnostic used an unsupported IsWindowFocused API;
  that AssistantCommand error was QA-only and is not production source.
- Positive control: native Q outside a modal advanced BSDashReady while Playing.
  With Roll enabled, native Q left it unchanged while Playing. Broader Backpack/
  AI setup/Shift resume attempts were inconclusive as visibility/phase/focus
  changed between calls; those failed preconditions are **not** counted as passes.
  Complete that human modal input review before claiming all cases verified.
- The earlier Samsung A06 layout probe found undersized targets. Compact
  templates were subsequently authored and compiled, but final physical mobile
  testing was stopped on discovering the user's explicit device-work deferral.
  Studio is reset to the default viewport and left in Edit, HUD selected.

Evidence: `exports/qa/editable-frontend-2026-11-02.json`. The sentinel binding gate
checks actual StarterGui names against runtime controllers, excluding generated
builders, and proves its missing-binding detection with a renamed-name sabotage.

## Files and preservation

Active runtime changes: `src/Client/Controller.client.luau`, `Frontend.luau`,
`MenuController.luau`, `CrateController.luau`, `UISkin.luau`.
Edit-time builders: `FrontendLayout.luau`, `MenuLayout.luau`,
`tools/build_frontend_ui.py`, `install_frontend_assets.luau`,
`install_editable_frontend.luau`, `install_compact_ui.luau`.
JSON specs/previews/model outputs: `assets/ui/Frontend/`.
The earlier `Menus.luau`/`Crates.luau` adaptations are superseded by the static
controllers and are not invoked by the current entrypoint. Legacy Inventory/
StyleShop modules likewise remain dormant, preserved for history.

Do not rerun full construction scripts over user refinements. Their existence
guards intentionally reject existing editable interfaces. Generated builders are
transport/editor tools, not runtime constructors.

Initial source backup: `exports/qa/backups/pre-ui-redesign-2026-11-01.json`;
Studio archive: `ServerStorage.BladeStrikersArchive.BeforeGUIRedesign20261101`.
The separate profile-session-race fix prepared by another chat remains untouched
and its installation status is governed by `docs/PROFILE-SESSION-RACES.md`.

Remaining: user visual refinement, complete modal/focus input review, configured
daily rewards and Robux products, later device/gamepad work, real-player networking
and independent cloud save/reopen. No multi-client launch or publication occurred.
