# Settings contents polished — 4 November 2026

User correctly noted that the previous shared-menu pass verified Settings
functionality but left its contents plain. This follow-up adds actual native
presentation: one imported-art settings row with icon/name/description, a gold
ON/OFF control, and five separate key/action cards for LMB, RMB, F, Q and Shift.
No new setting or simulated slider was invented. Existing ToggleHints object,
event handler, player attribute and shared menu shell remain.

Toggle displays ON with gold artwork and OFF with gray artwork. Native input
changed BSProfileHideHints via the existing handler (actual attribute name
BSHideControlHints), then restored it to false/ON. Native screenshot reviewed;
all inspected Settings TextLabels fit. Imported row artwork initially retained
ScaleType.Fit, which squeezed it into a narrow decorative patch; corrected to
Stretch in the adapter and persistent GUI before final screenshot/restart.

Backup: BladeStrikersArchive.BeforeSettingsPolish20261104. Exact live menu source
captured/guarded/readback; current controller compiled. Native builder:
tools/polish_settings.luau; evidence exports/qa/settings-polish. No economy,
ownership, cloud policy or permission changes; no purchase/spin request.
Final single-client Play has Settings open for user review. Device/network testing
and broader settings features remain outside this visual edit.
