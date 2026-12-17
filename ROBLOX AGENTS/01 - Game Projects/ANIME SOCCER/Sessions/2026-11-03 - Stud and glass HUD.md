# Stud and glass HUD — 3 November 2026

Supersedes the purple card styling from COMPACT-HUD-2026-11-03.md. User supplied a
widened green Backpack reference, requested the same stud surface for navigation,
glass WaitingCard and Loadout, a background-free coin wallet and scale-based HUD
refinement using roblox-ui.

## Installed result

- Four original navigation art frames now fill the rows: green Backpack, red
  Daily, gold Shop and blue Settings. Native icons/glyphs and input targets remain.
  The user's widened Backpack edit was inspected and retained in the new sizing.
- WaitingCard and Loadout use translucent dark glass styling with a subtle pale
  border. Arena score, style, possession and controls cards use the same glass.
  Charge track uses a neutral dark tint; staff-only Admin UI is unchanged.
- Wallet has no panel, shadow or border. It shows the selected coin icon and
  comma-formatted numeric balance; the redundant COINS suffix is removed.
- Source icon: `C:/roblox stuff/assets/UI Icon Pack/01 Currency/Coins/Coin_1_Sim.png`.
  Copied into assets/ui/Frontend/icons/Coin.png and imported as image
  `rbxassetid://111895354862987`. Actual native ImageLabel.IsLoaded was true.
- All 96 authored GuiObject descendants across LobbyPage, ArenaPage and HUDNotices
  use scale-only Size/Position values. Aspect constraints preserve card proportions
  in wide views. Existing viewport fitter, text caps and compact-mode behavior
  remain; this does not certify device support merely because coordinates scale.

## Safety and evidence

Live sources inspected before editing. Disk/live source differed only in line
endings before the balance formatter change. Installer guards exact live source;
original GUI/source archived in
ServerStorage.BladeStrikersArchive.BeforeStudGlassHUD20261103. Native originals,
other ScreenGuis, gameplay and economy rules are preserved. No full GUI rebuild.

`assets/ui/Frontend/StudGlassHUD.json` supplies styling/coin/wallet data to the
native adapter and preview builder. Native imported stud texture/icon artwork is
the Studio ground truth: procedural previews use a dots approximation and blank
native-icon slots, so they are geometry/typography probes, not exact art replicas.
The PNG/model/Luau probes share one generated scale-coordinate tree.

Actual evidence in `exports/qa/stud-glass-hud`:

- Both procedural desktop layouts: zero failures/warnings at four PC resolutions.
- All 14 sentinel labels have controller references. A deliberately renamed Coins
  label was rejected by the binding gate. Probe files never entered Studio.
- All-device checker retains 20 small-phone legibility failures. Mobile/gamepad
  development remains deferred. No assertion of mobile readiness.
- 103 project sources compile; 19 dynamic HUD bindings are unique; Frontend source
  matches disk. Scale-only audit passed for 96 authored HUD descendants.
- Native lobby and default one-client bot practice screenshots reviewed at
  1668×753 (safe GUI area 1668×695). All visible lobby and arena text fitted;
  live coin image loaded and Shop opened its existing menu after an actual click.
- Offscreen disposable clone fitted 1,000,000,000 with no player-data mutation.
  Normal practice exit returned to lobby; compact toggle restored native labels
  and desktop captions; temporary clone removed.
- Final neutral charge-track tint checked in Edit. Last Studio mode Edit. No
  publication, API setting changes, extra local clients or production-store writes.

## Tool limitations resolved

Sandbox socket restrictions initially prevented the image upload from loopback.
Automatic approval review rejected a substituted external catalog URL because
the user authorized the local pack. That external upload did not run. The actual
local PNG was subsequently served on loopback with approved socket access,
verified via a local GET and successfully imported through Studio. Temporary
loopback servers were stopped. No credential values were read or exposed.

An initial verifier invocation passed a Path instead of its expected icon map;
corrected before recording a pass. A centering heuristic flagged the second
loadout row beginning halfway down its parent; explicit centre=false records that
intent without changing the resolved rectangle. Broader development stays paused.


### Backpack icon accepted
User requested local UI Icon Pack Inventory/Backpack_Glossy.png; image139628491768393 imported, native loaded and Edit screenshot reviewed. Glossy red backpack replaces procedural purple glyph; green stud button/input unchanged. Original icon/glyph archived under BeforeBackpackIcon20261103. User accepted with “nice”. Studio Edit; no gameplay change or publication.
