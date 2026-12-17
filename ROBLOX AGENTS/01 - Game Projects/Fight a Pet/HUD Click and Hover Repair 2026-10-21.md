---
project: Fight a Pet
type: implementation
status: verified-input
updated: 2026-10-21
---

# HUD click and hover repair

User reported all HUD controls unresponsive and cursor hover enlargement missing. Live inspection confirmed two independent causes.

## Cause and changes

Saved StarterGui.HUDZones.ControlsTip was absent. DungeonHUDController.Init asserted at get/line90 (called at line111), aborting ClientMain/line4. Buttons received their native Activated event, but later menu/controller bindings and state updates had never been installed. Fresh Play showed zero/stale HUD data and no client-ready log.

Optional RunStage, ControlsTip and Persistence captions now receive hidden runtime backing labels if absent. This keeps controller/layout references valid without restoring removed visible text in the authored design. Saved ControlsTip remains absent. Other required HUD controls retain explicit validation.

FantasyTheme.Style's HUD role returned through FloatingButton, skipping buttonText's feedback binding. Added independent idempotent ButtonFeedback shared by icon HUD and ordinary text buttons:1.05hover,.96press,1rest. Disabled/hidden state resets hover/press and cancels the prior tween. Feedback scales the control without moving authored child geometry. Selection feedback is also bound. Shadow labels are recognized by FantasyShadowFor as well as names, avoiding new shadows on renamed generated shadow labels.

## Actual Studio interaction verification

Fresh Play with ControlsTip still absent: warning reports hidden optional backing label, FightAPet client ready reached, coins968.05M/live data restored. Settings opens/closes and health/menu visibility restores.

Actual game-input API clicks passed open/close for Shop, Index, Rebirth, Daily Rewards and My Pets; owner Admin opened/closed too. Each tested main menu blocked the underlying HUD while open and restored it on close. No confirmations or reward claims submitted.

Quests, Spin and Event each changed the notice text to their existing coming-soon messages. Their full features remain unimplemented; these are handler-response passes, not feature-completion claims. Some notice visibility reads occurred after their3second timeout.

Hatch with0eggs reached the existing server/context response Visit the egg incubator. No hatch purchase or pet grant occurred. Dismount changed Mounted=false, PlatformStand=false, and hid its button. This reversible gameplay change was intentional; no unchanged-mount-state claim is made.

All11visible gameplay HUD controls were individually hovered using game input; their scales reached1.04999995. Final-version Quests press held at.95999998, moving away restored1.0. These checks are actual Studio desktop inputs, not physical touch tests.

Production layout regression reran325assertions across five phone sizes. Its isolated host now supplies the hidden optional tip just as production initialization does. The actual missing-caption startup regression is verified separately by the fresh Play ready log. Evidence: tests/hud-click-hover-results.json and tests/mobile_hud_layout.client.luau.

## Saved artifacts

Two changed module sources match Studio Edit after CRLF normalization. Re-exported the currently authored565GUI nodes (the omitted tip subtree is preserved), rebuilt build/MainHUD.rbxm and separate build/fightApet-current.rbxl with16616instances/95packaged sources.22748independent decoded GUI-property assertions pass. No root-place overwrite or publication. Studio stopped in Edit; temporary input listeners and QA attributes ended with Play. Normal passive Play progress occurred; no grant, reset, sale, crafting, purchase, claim or rebirth confirmation submitted.
