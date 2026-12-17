---
type: development-session
project: Blade Strikers
created: 2026-11-02
status: implemented-with-scoped-studio-evidence
---

# Delegated admin roles

The user explicitly replaced the earlier owner-only panel policy with delegated
roles and approved the following permission matrix. The Owner identity remains
hardcoded to **jayycreation / 11762459807**. Only that account can assign/remove
roles; it cannot be demoted and no second Owner can be assigned.

| Role | Tabs |
| --- | --- |
| Owner | All nine tabs, including Roles and Settings |
| Developer | Practice, AI/Arena, Animation Lab, Style Lab, Diagnostics |
| Moderator | Players, Logs |
| Tester | Practice, AI/Arena |
| Unassigned | No admin access |

## Using the panel

Press F2 in Play, open Roles, enter a Roblox username or numeric UserId, select
Developer/Moderator/Tester, then Assign Selected Role. Remove Role revokes access
for the entered account. Roblox account lookup resolves the authoritative numeric
identity. No additional real account was granted a role during this work.

**Grants last for this server only.** They survive a reconnect to that same living
server, but do not persist after it shuts down and are not distributed to other
servers. This scope is stated in the UI. Permanent/cross-server roles have not
been implemented or verified. The fixed Owner identity is available on each boot.

Practice controls retain their existing Studio-only restrictions. Roles do not
change the GDD's real-player minimum, match eligibility, voting, soccer controls,
ball physics, rarity benefits or progression rules. Bots remain practice-only.

## Implementation

- `src/Shared/AdminPermissions.luau`: frozen permission definitions, ID validation
  and pure action-to-permission rules. `BSAdminRole` is distinct from soccer's
  `BSRole` (Playing/Waiting).
- `src/Server/AdminAccess.luau`: private server-session grants, fixed Owner,
  grant/revoke rules and command checks against the connected sender's UserId.
  No username/DisplayName/client-attribute or Studio-wide authorization bypass.
- `src/Server/AdminConsole.luau`: owner-only account lookup and role changes,
  revalidation after yielding, authorization publication, filtered snapshots,
  read-only roster/diagnostics and bounded last-60 action history. Lookup requests
  are serialized per sender. Logs are session-only, not permanent audit storage.
- `src/Server/Game.luau`: every protected practice action checks its required
  permission; practice map selection requires Arena, while ordinary voting keeps
  its existing rules. The existing Action remote carries the validated Admin
  request. The declared `Remotes.AdminState` event returns filtered snapshots;
  the client cannot choose which privileged data it receives.
- `src/Client/AdminPanel.luau`: binds the native GUI, collapses unauthorized tabs,
  selects an allowed page after role changes and preserves the existing modal
  action gate. It updates data every five seconds while open. `Get().Open(tab)`
  is a permission-checked local UI integration method, not a server authority.
- `src/Client/AdminLab.luau`: one client-local avatar clone, existing run/hold/swing
  assets and authored dash/jump samplers. Style Lab fits copied sword models with
  their original effects and invokes existing style VFX, placement/yaw and
  fallback rules. It never equips, unlocks or purchases real items. Closing,
  changing tabs or losing UI access clears the scene and restores the camera.

Nine editable native pages now live under
`StarterGui.BladeStrikersAdmin.CanvasFrame.Panel.Main`: Roles, Practice, Arena,
Players, AnimationLab, StyleLab, Diagnostics, Logs and Settings. The sidebar is a
native scrolling list. Settings controls local blur and panel size, with reset;
F2 remains fixed. Players is read-only. Moderator does not gain kick/ban or
economy controls. The imported rank/command framework remains disabled.

The final native GUI contains **652 descendants and zero embedded scripts**.
`tools/build_admin_ui.py`, the JSON/page projections and the Edit-only
`tools/install_admin_ui.luau` adapter share geometry. Procedural PNG/model exports
approximate imported art; Studio captures are the visual evidence. The preceding
native panel/sources are preserved in
`ServerStorage.BladeStrikersArchive.BeforeAdminRoles20261102`; inspected source
and temporary-profile snapshots are in `exports/qa/backups`.

## Evidence and limits

- **129** isolated grant/service checks pass, including all role/tab combinations,
  self-promotion denial, immutable Owner, grant/revoke publication, privacy-filtered
  snapshots, invalid commands, disconnected actors, bounded logs and unchanged
  ordinary gameplay/voting scope. Factories/private remote doubles are isolated;
  no test identity enters the application's actual grant cache.
- **60** installed sources compile, and all **six** changed/new runtime modules
  exactly match disk. Ten strict layout projections pass with zero failures or
  warnings. All 14 dynamic labels are bound, with a deliberate binding rename
  rejected; runtime contains zero unbound labels. The legacy project does not
  have the Rojo/Lune/Selene/StyLua toolchain here; those gates were not claimed.
- Actual owner opens the native Roles page. An attempted self-revocation was
  rejected and recorded. Final actual grant list is empty.
- Display-only local role simulations show Owner=9 tabs, Developer=5,
  Moderator=2, Tester=2 and unassigned=0; non-Owner Roles opening is rejected.
  The actual server remained Owner throughout. This is separate from the private
  server tests and is not a second real-account network test.
- The existing run asset loaded and played on the local dummy (length about
  0.5333 s). Native Hold/Swing/Dash/Jump preview controls were exercised; Jump
  produced 13 nonidentity sampled joints. The preview camera/dummy were at
  Y=12000 while the real actor stayed in the lobby. Water/Aetherblade effects
  were visually reviewed while the real loadout stayed Thunder/Wooden Sword.
  No new style-facing approval is inferred from using existing placement rules.
- Native blur/compact settings changed to enabled/0.9, reset to disabled/1;
  preview cleanup restored Custom camera and removed the stage. Early preview
  captures were inconclusive because destroying a temporary script disconnected
  the connections it created. Persistent runtime-only fixtures established the
  later evidence; no such fixture ships in Edit.
- Owner Practice still starts with two bots; Q/F/Shift while the panel is open
  leave readiness unchanged, charging false and the mouse free. Leave returns
  to Waiting. Startup console had no observed application errors.

Evidence is recorded in `exports/qa/admin-roles-2026-11-02.json` and native images
under `assets/ui/Admin/review`. Source guards protected both actual baselines and
known transport/newline differences; no unrelated source edit was overwritten.

Studio reconnected during development and the user had bought Lightning/Thunder.
Before required restarts, the current profile was captured and restored only to
a fresh Studio-memory record, with identity/status/sequence guards. Final test
data remains **46,000 temporary coins**, five owned styles including Lightning
and Thunder, Thunder equipped, Wooden Sword, and commerce sequence 2. This is
temporary in-memory continuity, not cloud saving or a permanent test grant.
No restorer is installed in Edit. Studio is left in one-client Play with Roles
open so that the temporary test profile remains available.

Real delegated-account concurrency, production role delivery, cross-server or
permanent roles, mobile/gamepad and a complete visual pass over every animation,
sword and style remain unverified. No extra clients were launched, Studio API
access was not enabled, and the game was not published or cloud-save verified.
