---
type: development-session
project: Blade Strikers
created: 2026-11-02
status: implemented-with-scoped-studio-evidence
---

# Private admin panel

The user requested UIverse Admin Kit visuals and the existing Studio Practice,
Pass Test, AI/Arena and Leave controls in one admin panel. The subsequent explicit
requirement restricts access to **jayycreation only**. Roblox's Players lookup
resolved the account to **11762459807**, and reverse lookup returned jayycreation.
The active place creator is also that UserId; permission does not depend on place
ownership, account name, DisplayName, client claims or a Studio-wide bypass.

## Implemented behavior

`StarterGui.BladeStrikersAdmin` contains 282 native editable descendants and no
embedded scripts. In Play, the owner opens it with **F2** or **ADMIN / F2**. The
Practice page contains the four requested controls plus actual session, real
player and AI counts. AI/Arena contains the existing 0/2/5/9-bot selections,
four arenas, timed practice and return-to-free-play controls. Larger teams remain
opt-in and use the existing incremental avatar spawning. No extra admin actions
were introduced.

Practice commands retain their existing Studio-only restrictions. The owner can
see this panel in a published session, but these practice controls remain
disabled there. Published behavior has not been exercised in this session.
The normal six-real-player waiting/voting rule and competitive actions are
unchanged. Practice bots are not connected-player or network-test evidence.

`Server/AdminAccess.luau` hardcodes the single numeric UserId. `Game.luau` sets
`BSAdminAuthorized` on actual connected players and independently checks the
engine-provided sender before Practice, PracticeBots, TimedPractice,
FreePractice, ExitPractice and practice-map commands. Ordinary official map
voting remains under the existing voting rules. A client changing the UI flag
cannot satisfy the server's identity check.

The controller now includes the admin panel in its modal input gate, charge
cancellation, Shift Lock suspension and proximity-prompt visibility. It no
longer binds the four controls on the player HUD or the old practice setup GUI.
Other menus and admin UI do not open over each other.

## Asset adaptation and editing

The supplied `Workspace.UIverse Admin Kit` was inspected before use. Header,
crown, studs, highlights, stat cards and button artwork were cloned into the
adaptation. The unrelated command runner, HD Admin framework, moderation,
roles, outfits, emotes, broadcasts and demo controls do not ship in this GUI.
The original model remains in
`ServerStorage.BladeStrikersArchive.BeforeAdminPanel20261102.UIverse Admin Kit`.
Its 15 executable scripts were disabled in the archive, with their former
Enabled values recorded as `BSArchivedWasEnabled`; source and visual assets
remain preserved. The original local RBXM was not modified.

The same backup folder contains the previous HUD, practice setup and affected
source instances. Inspected source backups are also under
`exports/qa/backups/pre-admin-panel-2026-11-02.json`.

Edit `StarterGui.BladeStrikersAdmin.CanvasFrame.Panel` directly. Set the
ScreenGui's Enabled and Panel's Visible temporarily true for editor preview;
switch PracticePage/ArenaPage visibility under Panel.Main. Keep binding names.
Default runtime visibility is false until the server authorizes the account.
The client binds native objects; it does not rebuild their layout.

`tools/build_admin_ui.py` emits one rectangle spec, projected page PNGs, models
and Luau transports under `assets/ui/Admin`. `tools/install_admin_ui.luau` is an
Edit-only adapter applying those rectangles to original UIverse components.
The procedural preview approximates imported art; native Studio captures are
the visual evidence. The old standalone PracticeSetup builder is retired, not
used at runtime. The frontend generator no longer adds the removed HUD buttons.

## Actual checks

- 57 installed sources compile; all five changed runtime sources match disk.
- Practice, Arena and launcher layout projections pass strict verification with
  zero failures/warnings. Five dynamic labels are bound; renaming one binding
  makes the local sentinel check fail. Runtime contains no unbound labels.
- Actual owner account opens the panel with F2 and the launcher. Native captures
  reviewed both pages; label anchors and contrast were corrected after the
  first capture. The final launcher rectangle sits below the lobby loadout.
- Studio Practice starts with two bots. Pass Test changes to two stationary
  same-team targets. AI/Arena creates a balanced 3v3 roster: one real player,
  five avatar bots, Red 3 / Blue 3.
- Native Start Timed enters the timed 3v3 Playing phase. Roster changes and a
  second timed start become disabled. Return to Free Play works, AI Off removes
  bots, Glacier changes ActiveMap to Frost, and Stadium restores Classic.
- Leave returns to Waiting, Practice=false, zero bots, player role Waiting.
- Q, F and Shift while the panel is open leave dash/control readiness at zero,
  BSCharging=false and MouseBehavior=Default; regular HUD is hidden.
- Temporarily revoking the local display flag closes/hides the panel and launcher
  and restores the HUD. The server flag stays authorized for the actual owner.
- The real Backpack opens in the lobby, hides the admin launcher, and remains
  the sole open menu when F2 is pressed. Closing it restores admin access.
- 17 temporary normal-server-script checks pass: exact numeric identity,
  wrong/nonnumeric/nil IDs, disconnected owner, six forged-name/attribute command
  denials, unchanged roster and unchanged ordinary gameplay/voting gate scope.
  These are private dispatch fixtures, not a second real-player network test.
- Startup/application console contains no errors in the reviewed run. Temporary
  QA scripts/attributes do not ship. Studio was left in Edit, not published.

Initial combined input sequences did not establish timed/map success; those
were treated as inconclusive and repeated with separate native clicks plus state
readback. Two source guards refused transport text differing in encoding/newline
representation. They prevented overwrites; canonical UTF-8/LF comparisons then
passed. No competing source change was found in those comparisons.

## Files and remaining limits

Runtime changes: Client/AdminPanel.luau, Client/Controller.client.luau,
Client/Frontend.luau, Server/AdminAccess.luau and Server/Game.luau. Native
StarterGui admin/HUD objects and the retired practice setup were changed.
Builders, spec/preview artifacts, backup and QA files accompany the change.
The profile-session and win/rank work from other project sessions was preserved.

Evidence: `exports/qa/admin-panel-2026-11-02.json` and
`assets/ui/Admin/review/Admin-{Practice,Arena}-Desktop.jpg`.
No real second-account session, 9-bot run, mobile/gamepad, cloud persistence,
save/reopen or publishing was verified. Studio inventory began and remained at
the fresh test profile (50,000 temporary coins, Wooden Sword, Fire/Water/Beast);
the older feature session's carry had already ended before this work.

Recommended next additions, **not implemented**: practice-only ball reset;
read-only server/ball/performance diagnostics; isolated animation/VFX preview;
bounded admin-action history. All would remain limited to the same owner.
