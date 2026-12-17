# Shared menu artwork and overlay cleanup — 4 November 2026

User requested bringing other menus closer to the faithful imported style-shop
artwork, removing extra black overlays across menus and checking controls/tabs,
coins and layout. Existing native ScreenGuis and names were retained.

## Changes

- Backpack/Swordsmith/Daily/Settings and sword-crate odds shells retain the imported
  blue Lootbox artwork/header/close icon. Repositioned headers, close controls and
  wallets to avoid the tabs; grouped the local coin icon with the balance. Backpack
  balances now have commas. Footer is bounded below content at smaller text size.
- Backpack live sword/avatar preview masks now render cropped portions of the
  imported shell, replacing plain dark blocks around the preview window. Existing
  camera, avatar animation, sword VFX and preview cleanup behavior remain. The
  extra opaque3D stage backdrops are transparent: sky can be visible outside the
  menu while a live preview camera is active. This does not render the lobby behind
  that isolated preview. Closing restores the player's Custom camera.
- Both owned/shop style action buttons retain a full imported gold artwork face,
  including equipped rows. Tabs retain original colored controls and bindings.
- Modal click blockers remain functional but have BackgroundTransparency1. The
  extra visual layers Modal, AdminDimmer and FreeSpin Shade are transparent in
  StarterGui; runtime-created legacy/style reel Modal frames are also transparent.
  Actual menu panels, preview surfaces and effect/card art are preserved. Optional
  Admin blur preference remains separate from its removed visual dimmer.
- Existing Donate/Free Spin content and staff-only Admin functionality are not
  rebuilt. This pass updates their overlay presentation and verifies opening.

## Actual checks

One-client native Backpack button opened owned Swords; native Styles tab switched
and displayed the avatar/style effects. Native close restored Custom camera and
removed avatar/sword preview stages. Header, balance and footer TextFits passed;
coin image loaded; final inspected client error log empty. Imported mask-art
presence verified. Snapshot wallet67,749 was preserved; no purchases/grants issued.

Daily opened its expected page with irrelevant tabs hidden. Settings opened;
native control-hints toggle changed the attribute and was toggled back. Both
native close buttons worked. F2 opened Admin with dimmer transparency1, then closed.
Walking to Donate and holding E opened its existing Studio-preview menu; native
Close worked. Walking to Free Spin and holding E opened the wheel with transparent
Shade. No spin/purchase action was requested. Runtime overlay audit returned six
transparent overlay objects across the affected ScreenGuis.

115 project sources compiled. Five source edits were guarded against inspected
live source and read back; all native originals backed up under
BladeStrikersArchive.BeforeAllMenuPolish20261104. The adapter is
tools/refine_all_menu_surfaces.luau. Evidence is exports/qa/all-menu-polish.

Limits: not a test of every Admin action, purchase, individual ownership cell,
rare reveal or network/device behavior. Admin permissions, reward rules and cloud
transport unchanged. First MCP require probe returned nil due to the tool's module
cache; native input succeeded. Native screenshots were the ground truth for
retained imported art and preview crop arrangement. No publish/multiple clients.
Latest Play session is in the lobby with Backpack closed and camera restored.
