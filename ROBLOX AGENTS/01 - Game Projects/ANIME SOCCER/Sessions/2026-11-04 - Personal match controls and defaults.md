# Personal match controls and defaults — 4 November 2026

Settings now allows personal keyboard/mouse rebinding for shot/pass, targeted pass, dribble/block/steal, dash and shift lock. Reserved movement, interaction and Roblox menu keys are rejected, as are duplicate bindings. HUD hints follow the saved keys. Remapping cancels an active charge safely.

Reset Controls restores LMB, RMB, F, Q and Shift while preserving audio and visual preferences. Reset All Settings restores all personal preferences and bindings; it does not reset progress, coins or inventory. The existing server Setting action validates and changes only the requesting player's profile. Existing Studio QA cloud transport is preserved.

Evidence: 27 private validation/isolation checks passed. Native Settings clicks changed Dash Q to G, reset it to Q while preserving Music 80 and ReducedEffects on, and Reset All restored defaults. Original preferences were restored after testing. A changed G binding survived stop/restart into a fresh one-client Studio session. All 121 active sources compiled with no errors. The latest live goal-celebration startup and banner changes were merged before guarded installation. Visual review showed the five gold key buttons and both resets fitting the existing scrolling settings guide.

Limits: no second-client or real-network test; keyboard/mouse only. Actual dash execution with a remapped key has not been playtested. No publishing.
