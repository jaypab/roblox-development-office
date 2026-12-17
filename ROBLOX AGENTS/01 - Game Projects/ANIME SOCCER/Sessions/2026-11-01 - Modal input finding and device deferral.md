# Blade Strikers — modal input check and device deferral

## Device support deferred; old modal input finding recorded — 1 November 2026

The user explicitly deferred mobile/gamepad development while working on HUD/menu refinement. PC remains the current target. Do not change controller/menu files or interrupt Studio installation while the existing UI chat is writing them. The active chat is titled Create Blade Strikers swing animation; its latest task is the HUD/menu redesign.

A real one-client check on the previous HUD reproduced Q dashing while Inventory stayed open: BSDashReady changed from 0 to 1793535152.949657 and position changed from (-45,9.474,0) to (-42.099,9.474,0). This is an old-runtime defect, not evidence against the new UI. A guarded controller patch failed on changed source and applied no edits. The newer on-disk controller already gates canAct and active Shift Lock through menus.IsOpen and BSPracticeMenuOpen, but it was not installed in the inspected runtime. Preserve that work. Recheck modal action cancellation and Shift handling after UI installation; do not claim the source predicate alone proves the fix.

See docs/QA-MODAL-INPUT.md and exports/qa/modal-input-baseline-2026-11-01.json. GDD records the device-work deferral. No controller changes, new bindings, Studio installation, cloud save or publish were made in this follow-up.

[[CURRENT STATE]]
[[GAME DESIGN DOCUMENT]]
