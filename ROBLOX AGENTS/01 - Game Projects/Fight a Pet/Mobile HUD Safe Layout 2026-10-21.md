---
project: Fight a Pet
type: implementation
status: verified-layout
updated: 2026-10-21
---

# Mobile HUD safe layout

User requested a mobile correction after the desktop authored-layout fix. Reference: codex-clipboard-0855ff28-bb62-44a9-983f-c98751551222.png (landscape phone preview).

## Implemented

FantasyHUDLayout now has a separate compact arrangement when the safe viewport is narrower than600px or shorter than500px. Existing ScreenGui.CoreUISafeInsets and device clipping remain in place. Normal landscape has two2x2menu grids and48px buttons. Short landscape (<315px safe height) uses horizontal44px menu rows. Portrait uses52px buttons, with health/actions raised above the lower touch-control corners. Gold/Diamond, eggs and bonuses have compact upper-left positions. Mobile stat cards are opaque for contrast. Staff button is at the upper right, clear of jump.

Hatch, My Pets and Dismount stay centered. During dungeon runs, Return and Next use the inactive hatch/dismount sides of the action row. Short-landscape current-stage captions are shortened. Mobile helper text uses stick/tap wording. Desktop positions, sizes, anchors, image transparency and limits restore from the saved template after resizing; overall authored desktop baseline remains0.7.

DungeonHUDController no longer shrinks the mobile My Pets button back to its desktop fractional width during state refresh. Mobile shows the main My Pets action; extra follower shortcuts are hidden there, while followers remain accessible in inventory and desktop retains its existing shortcuts.

## Verification and scope

Live750x323safe area reviewed with the actual MountControls.TouchStick at(25,178),120x120 and native JumpButton at(655,233),70x70. Final left menus end at172, giving6px vertical clearance above the custom stick. My Pets remains48x48 after live state updates; correct mobile helper string confirmed.

Production layout fixture tests/mobile_hud_layout.client.luau passed325assertions across750x323,844x332,568x262,390x780and320x568. Checks cover button bounds and minimum44px targets, joystick/jump reserved rectangles, health clearance, separate status/stats, and return to0.7 plus nine saved desktop frame geometries. These are fixed-size GUI hosts, not physical device certification. No profile changes or synthetic clicks occur in this fixture.

Separate Studio game-input probes did not reliably hit the intended Settings/Close controls in the emulated viewport; one opened Rebirth. They are not counted as click acceptance, and no rebirth confirmation was submitted. Play was stopped afterward, removing review state and event listeners. No successful physical touch review is claimed. Normal passive Play progress occurred.

Changed sources FantasyHUDLayout and DungeonHUDController exactly match their Studio Edit copies after CRLF normalization. Packaged95sources and rebuilt separate build/fightApet-current.rbxl (16620instances). Existing569-node desktop HUD template is unchanged;22896independent decoded GUI assertions still pass. No root place overwrite or publication. Studio left in Edit.

## Authoring

Edit the desktop layout under StarterGui.PlayerHudScreenGui.HUDZones. The compact runtime arrangement lives in ReplicatedStorage.Shared.FantasyHUDLayout (workspace src/FantasyHUDLayout.luau); it intentionally adapts those frames for mobile without writing into StarterGui. Press Play with phone emulation to inspect the runtime mobile layout; Edit-mode static frames show the desktop authoring baseline.
