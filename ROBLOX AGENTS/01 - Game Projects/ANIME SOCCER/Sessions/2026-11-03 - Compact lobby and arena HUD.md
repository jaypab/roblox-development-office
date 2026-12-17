# Compact lobby and arena HUD — 3 November 2026

User selected retaining the purple/stud artwork with smaller controls at the
screen edges, then explicitly included the arena HUD. Installed in existing place
98732023665160. Existing imported icons, purple faces and gameplay bindings remain.

## Result

- Lobby: four 176×58 navigation rows at the left; 480×64 waiting card top-center;
  180×46 coin card bottom-left; 248×68 equipped style/sword card bottom-right.
- Arena: 400×64 scoreboard top-center; team/mode top-right; 168×40 style card
  bottom-left; 220×40 possession card bottom-right; 500×72 control/readiness/charge
  group bottom-center. Existing announcements and feedback use a transparent
  edge-fitting container. No new ScreenGui, menu or gameplay system was added.
- Frontend expands these HUD roots to the safe viewport while capping their
  effective scale at 1. Other menus retain their existing layout. Comma-formatted
  coin totals and bounded timer text remain readable in the smaller cards.
- Native originals are backed up in BladeStrikersArchive under
  BeforeCompactLobbyHUD20261103 and BeforeCompactArenaHUD20261103. Installers guard
  exact live source to protect concurrent edits. Arena installation verified that
  native lobby geometry did not change.

## Evidence

`exports/qa/compact-lobby/verification.json` records actual tool results.
`pc-layout.json` records the procedural PC layout check. JSON geometry specs,
native adapters and reproducible preview builders are in assets/ui/Frontend and
tools. Preview slots represent imported art; native Studio screenshots were the
visual review of the actual retained icons and faces.

- 103 project Luau sources compiled; 18 arena/navigation bindings are unique.
- Both procedural PC layouts pass with zero failures/warnings at 1280×720,
  1024×768, 1668×753 and 1920×1080. Offset-size informational entries are expected
  for the bounded HUD cards.
- Native desktop viewport 1668×753, safe GUI area 1668×695: live lobby and arena
  reviewed. Arena text fits for practice timer, phase, role/mode, style, possession,
  controls and readiness. Backpack, Daily, Shop and Settings opened correctly.
- One client entered default bot practice, showed ArenaPage and hid LobbyPage;
  normal ExitPractice returned to Waiting with LobbyPage visible and ArenaPage
  hidden. Shift-lock changed the live readiness text and was restored to OFF.
- Offscreen disposable GUI clones fitted regulation/OT/practice timer samples,
  Moon Style V2, long owner text, overtime/goal announcements and targeted-pass
  feedback. Maximum prototype coin text also fitted. These are typography checks,
  not evidence of a naturally completed match or a real pass in this session.
- Yielded compact-attribute regression check restored legacy icon labels and
  desktop captions correctly. No temporary text-test clone remains.

An earlier immediate attribute read occurred before signal handlers ran and was
inconclusive; the yielded check passed. An initial readiness lookup used an
incorrect direct-child path; the recursive native binding read succeeded.

## Limits and current state

The original all-device checker reported small-phone text legibility failures.
Mobile/gamepad development remains deferred by the user; the PC-only checker is
explicitly scoped and does not certify mobile support. A tiny touch/compact view
was observed before resetting Studio device simulation to default; final native
review used the desktop viewport. Bots do not prove network concurrency. No
multiple local clients, publication, production-store mutation or API setting
change. Last verified session is running in the lobby after practice exit.

This completes the requested HUD refinement only. The broader development goal
remains paused; unrelated menu/admin/donation work was preserved.
