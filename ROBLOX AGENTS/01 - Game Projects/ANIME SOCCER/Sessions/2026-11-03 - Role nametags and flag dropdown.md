---
type: session
project: Blade Strikers
date: 2026-11-03
---

# Role nametags and country flags — 3 November 2026

User requested the supplied Workspace Nametag Kit for Owner, Developer and
Moderator, immediate updates after role assignment, and flag management in the
admin panel. Follow-up: use a dropdown listing the flags.

## Implemented

- Existing PlayerIdentity now clones one native
  `ReplicatedStorage.BladeStrikersAssets.GUI.NametagTemplate`. It shows the kit's
  role art, country flag, display name, existing win rank and total wins. Names
  keep team tinting. Default Humanoid names are hidden, avoiding duplicate tags.
- Owner: gold crown; Developer: purple developer art; Moderator: blue shield.
  Tester and ordinary players keep their name/rank/wins without a staff badge.
  UIverse credit and original kit sources are retained. No demo authority,
  mic indicator, custom role system or second admin panel was activated.
- AdminAccess publishes grant/replacement/revocation notifications.
  PlayerIdentity reads the authoritative server role cache and refreshes the
  affected online tag immediately. Respawn creates a fresh tag and continues
  following role changes. Client attributes cannot grant a badge or permission.
- F2 → Roles → Flags is Owner-only. Select an online/overridden account or enter
  a Roblox username/UserId, open Choose a Country, search by name or code, pick a
  flag and press Set Flag. Automatic restores Roblox country detection; Hide
  removes the flag. The dropdown lists 250 validated codes with flag and name.
  Selection itself does not change a player's flag until Set Flag is pressed.
- The initial flag uses LocalizationService's country lookup; unavailable lookup
  leaves the flag empty. Overrides may be set for an offline account and apply
  if it joins this server. Flags have no effect on role permissions.
- SetFlag uses the existing Admin command path, with owner checks before account
  lookup and again after yielding, validated countries/modes, busy protection,
  owner-only snapshot data and an audit entry. No new client-authoritative grants.

## Editable native instances and sources

- `StarterGui.BladeStrikersAdmin.CanvasFrame.Panel.Main.RolesPage`: existing
  Roles controls plus RoleModeFlags/RoleModeRoles and FlagManagement.
- `FlagManagement.FlagPicker`: searchable ScrollingFrame and editable
  FlagCountryTemplate cloned for each country at runtime. FlagChoose is the
  dropdown toggle. The old FlagCode textbox is hidden internal selected-code
  state; it is not an additional visible input.
- `ReplicatedStorage.BladeStrikersAssets.GUI.NametagTemplate`: editable BillboardGui.
  Automatic player-name width keeps the flag 6 pixels beside the name, capped
  at 250 pixels with truncation. Existing wins/rank UI remains visible.
- Changed: `src/Server/AdminAccess.luau`, `AdminConsole.luau`,
  `PlayerIdentity.luau`, `src/Client/AdminPanel.luau`.
- Added: `src/Server/NametagFlags.luau`, `src/Shared/NametagConfig.luau`,
  `NametagRules.luau`, `NametagCountries.luau`.
- Layout/data/build tools: `assets/ui/Admin/FlagManagementLayout.json`,
  `FlagCountries.json`, `tools/build_nametag_native.luau`,
  `build_flag_dropdown.luau`, `prepare_nametags.py`.

## Preservation and install

Live sources were inspected and compared before installation. Newer live arena
SetMap command and theme bindings were reconciled to disk and preserved, instead
of replacing them with stale local files. The initial installer compared other
admin pages before/after and reported unchanged.

Original kit, original admin GUI and changed-source backups are in
`ServerStorage.BladeStrikersArchive.BeforeNametagRoles20261103`. The supplied
Workspace Nametag Kit was moved intact into that inactive archive because its
demo server script was enabled and installs a conflicting role manager. Original
sources also exist in `assets/ui/NametagKit`. The dropdown has its own full admin
GUI/source backup in `BeforeNametagDropdown20261103`. Baseline local backups are
under `exports/qa/backups/nametag-before-*`.

The generated installer targets the protected pre-feature baseline; it is not
an unconditional reinstall/update script. It intentionally refuses an existing
installation or concurrent source changes. No gameplay physics, ball controls,
body animation, uploaded IDs, sword carry or production access policy changed.
The user accepted the preceding hands-free waist sword change with “looks cool.”

## Evidence

- **76** isolated Luau checks passed: notifications, grant/replacement/revoke,
  native tag creation and respawn, flags, offline overrides, spoofed attributes,
  owner-only service/console paths, wins/name preservation and role filtering.
  Uses fresh private caches and real disposable native tags; no real user grants.
- **129** existing admin-role regression checks passed against private revised
  Access/Console modules. All prior tab permissions and owner protection retained.
- **97** installed production sources compile. All **8** affected sources match
  local files. All **250** dropdown entries have unique, accepted country codes
  and nonempty names. These are Studio parse/source checks; unavailable local
  Rojo/Lune/Selene/StyLua gates were not claimed.
- One-client Play: actual jayycreation has one OWNER tag, JayCreation display
  name, Rookie rank, 0 wins and automatic PH flag. Native F2/Roles/Flags/dropdown
  clicks worked. Searching “japan” left Japan only; native selection chose JP;
  Set Flag immediately produced JP/🇯🇵 while the Owner badge stayed unchanged.
  Hide produced empty/invisible flag; Automatic restored PH/🇵🇭. Invalid search
  “zzzz” displayed No matching countries; PH search found Philippines only.
- Final fresh Play: one tag, Owner, automatic PH, 250 runtime country rows,
  player-name width 105 and adjacent flag gap 6 pixels. A roster click was dispatched; its final target-selection result was not
  captured. Temporary camera/test scripts were removed.
- Native dropdown and Owner visuals were inspected. Screenshots:
  `exports/qa/nametag-flags-dropdown.jpg`, `nametag-owner.jpg` (earlier fixed-width
  name layout); adjacent-name correction was subsequently visually reviewed and
  verified in fresh Play. Raw results: `exports/qa/nametag-roles-evidence.json`.

## Limits / final state

Role assignments retain the existing **server-lifetime** scope; fixed Owner and
configured bootstrap Developer remain as before. Flag overrides are likewise
server-only. No cross-server/permanent role or flag storage was added. Studio
profiles remain memory-only. No API access enable, game publish or cloud-save
verification was performed. No additional local clients were launched.

Real separate-account/network concurrency, gamepad/mobile and localization of
country names remain unverified. Developer/Moderator behavior is verified with
private caches/native fixtures; actual owner is the real-account visual proof.
Startup intermittently warns that FreeSpin/Donate LocalScripts wait for their
GUIs; this was outside the touched admin/nameplate code and is not certified
resolved by this feature. No nametag/admin error was observed. The final UI later showed the admin panel closed with seterdaw/Japan selected
but not applied to the owner. Actual owner flag remains Auto/PH. This later
state supersedes the earlier left-open view. No disposable tag fixtures or
camera helper remains; Studio is in one-client Play in the waiting lobby.


[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Role nametags and flag dropdown]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Staff tags follow existing roles]].
