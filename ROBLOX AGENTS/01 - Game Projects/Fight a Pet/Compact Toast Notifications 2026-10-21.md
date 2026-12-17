---
project: Fight a Pet
type: implementation
status: verified-client
updated: 2026-10-21
---

# Compact toast notifications

User requested smaller toast-style notifications, citing the large centered stage-clear parchment banner in codex-clipboard-e16d9f4a-4566-4026-a471-40738ad8a521.png.

## Implementation

Added Shared.ToastNotifications and packaged it in tools/package_sources.py. Gameplay H.Message now routes through this shared client toast service, replacing the large ResponsiveRoot.Notice presentation. The old backing label stays hidden/compacted for compatibility; it is optional during initialization. Staff announcements and warnings use the same service; removed the old full-width StaffMessages.Announcement label. Existing message sources, text filtering and game progression logic are unchanged.

One visible toast, with up to five pending. Exact duplicate active/pending text is ignored; full queue drops the oldest pending item. Priority warnings/announcements are inserted next. Default duration3.5seconds; staff messages retain7seconds. Entry fades/slides over.18seconds; exit.15seconds; token checks prevent obsolete timers dismissing newer messages. A44x44dismiss target closes the current toast early. Body is noninteractive and uses one native TextLabel, preventing duplicate lettering from the old banner skin.

Supplied Button_Utility_Gray art keeps the natural/slate visual style. Max width420px, height at least44px and grows to fit wrapped text; font14desktop/13compact. Stage-clear example measured420x44, vs the original wide70%-screen banner. Normal landscape phone widths reserve the side menu space. Portrait and very short landscape use the header area, temporarily overlaying stats rather than touch/gameplay actions. ToastNotifications ScreenGui uses CoreUISafeInsets and device clipping. Legacy banner is hidden in saved StarterGui too.

## Verification

Actual Quests click reached the compact toast. Stage-clear preview rendered420x44 with14px text, full body text, single label and visible supplied frame. Actual dismiss click worked; expiry hides the toast. Settings still opened/closed and restored the HUD.

Local production-module regression tests/toast_notifications.client.luau passed69assertions: empty/duplicate suppression; entry opacity; auto dismissal; priority order; preservation of queued normal messages; bounded pending queue dropping oldest entries and draining; eighteen real TextService/layout measurements across1541x695,750x323,640x320,568x262,390x780,320x568. These are layout measurements and actual desktop client lifecycle checks, not physical-phone certification.

Server Notice render preview sent only to owner jayycreation's Studio client forwarded correctly and left the legacy banner hidden. StaffSignal Warn render preview, explicitly labeled UI preview/no moderation action, displayed the shared warning toast and confirmed old Announcement label absent. No moderation command, global broadcast, profile grant/reset, purchase, claim, crafting, sale or rebirth was submitted. Normal passive Play progress occurred.

Three changed/new runtime source copies match Studio Edit after CRLF normalization.96scripts packaged;565-node authored HUD export retained, standalone build/MainHUD.rbxm and separate build/fightApet-current.rbxl rebuilt (16617instances/96sources).22748independent decoded GUI assertions pass. Temporary LocalScript previews/regression and their client attributes ended when Play stopped. Studio left in Edit, no root-place overwrite or publishing.

## Editing

Toast runtime layout, durations, font and queue behavior are in src/ToastNotifications.luau / ReplicatedStorage.Shared.ToastNotifications. Existing HUD frame geometry is unchanged except the dormant legacy Notice label. Full modal menus, hatch reveals and death presentation remain their existing interactive/game-state flows.
