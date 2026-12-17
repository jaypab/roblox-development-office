# Free spin sword preview repair — 5 November 2026

Repaired the existing Featured Sword area using the same stud artwork as the
backpack, a dedicated BONEHARVEST REAPER caption and more padding (PreviewZoom .8).
Opt-in PreviewStudBackground and PreviewIncludeGuiInset attributes affect only the
spin slot; backpack behavior is preserved. Current DeviceSafeInsets UI rendered
58px below AbsolutePosition; initial visual check caught the misalignment and the
spin-specific inset correction fills the existing 280x330 mask opening correctly.
Native sword emitters/beams retained. No full-screen overlay, reward/odds/cooldown
or profile changes. Newest live scripts were captured, compared and backed up
with original GUI in ServerStorage.BladeStrikersArchive.SpinPreviewPanel20261105.

Both changed scripts compiled. One-client native screenshot spin-reward-aligned-final
shows fitted stud background, sword and native effects within the panel, caption
separated from reward notes. Native question button toggled odds on/off: caption
hides and local sword stage clears while odds show, then restores. Native close
button disables menu and destroys preview stage. No spin was purchased/claimed.
Final Play session is in lobby with menu closed. No place publication.

Files: src/Client/SwordShowcase.luau and src/Client/FreeSpin.client.luau.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
