---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-11-05
updated: 2026-11-05
---

# Selected-player skill cooldown access — 5 November 2026

The user requested no skill cooldown for selected users, a personal on-screen toggle, and User Management. They clarified that no additional user actions were needed, then explicitly requested a list of users who already have access.

## Behavior

F2 → User Management replaces the previous read-only Players page. Search usernames, display names or UserIds, select an online account, then grant or revoke skill cooldown access. Only jayycreation's fixed Owner identity can grant/revoke. Existing Moderator Players access remains read-only; other role permissions are unchanged. All Players and With Access filters show counts. With Access includes both ON and OFF grantees, and each row distinguishes GRANTED: ON/OFF from NORMAL.

A fresh grant starts OFF. The selected player's editable Skill Cooldown HUD card appears outside menus, with a personal ON/OFF button. Enabling bypasses only SkillService's recharge check. Arena participation, position validation, charging/dash/busy/knockback restrictions, skill windups/recovery, eligibility, active-object limits and all other ability rules remain. The skill HUD shows NO COOLDOWN while active. Turning OFF or revoking restores the actual remaining deadline from the latest use, so the toggle does not erase the normal cooldown clock. Granting access again preserves a player's existing choice. Access is held in a server table, never trusted from replicated display attributes. Clients can toggle only themselves and cannot grant access by changing attributes or sending another target.

Grants end when the player leaves or the server closes; they do not enter profiles or role grants. Owner commands are audited in the existing admin log. No kick/ban, teleport, stat manipulation or additional management action was added.

## Editable objects and sources

- StarterGui.BladeStrikersAdmin.CanvasFrame.Panel.Main.PlayersPage: native UIverse controls, searchable roster, grant filters, selected account and grant/revoke buttons. Existing PlayersTab binding is retained, labelled USER MANAGEMENT.
- StarterGui.BladeStrikersSkillOverride.CanvasFrame.SkillCooldownCard: editable title, toggle and scope text. Controller only binds and updates it; the HUD is not constructed at runtime.
- src/Server/SkillService.luau, AdminConsole.luau and Game.luau; src/Client/AdminPanel.luau and Skills.luau; new pure src/Shared/AdminUserView.luau.
- tools/build_admin_users_ui.py and install_admin_users_ui.luau; shared rectangle/text specs and generated PNG/model/Luau artifacts in assets/ui/AdminUsers. Imported UIverse artwork stays intact. Background children were normalized to fill their resized controls after a real screenshot exposed their retained source offsets.

## Evidence and limits

tools/verify_skill_cooldown.luau passed 34 private checks against actual service/command modules, including forged-attribute rejection, nonowner denial, malformed/disconnected targets, grant OFF by default, selected-player isolation, repeated use inside cooldown, retained deadline, action guards, OFF/revoke behavior, auditing and leaving cleanup. External players and clocks were adapters; no actual profile, live role or match was modified by these fixtures. Nine pure roster checks passed inclusion of granted-OFF users, sorting, All filter, display-name/UserId filtering, plain-text matching and empty roster behavior.

Real one-client readback observed the Owner grant active, BSSkillReady=0 while the actual service retained a future normal recharge deadline. The user exercised the native grant/toggle and skills during practice; readback and screenshots are observation, not a claim of automated second-client or physical-input coverage. The initial native screenshot exposed overflowing imported button art; the corrected HUD and native Admin layout were visually reviewed. Native access-filter runtime results are in exports/qa/admin-skill-cooldown-20261105.json.

Both UI specs pass the existing verifier with the declared desktop 1280×720/1920×1080 scope: zero failures/warnings. The default all-device verifier reported undersized HUD text/touch targets on phones; mobile remains deferred under the existing project scope. Rojo/Lune/Selene/StyLua remain unavailable and were not claimed as passing. Final sources compile in Studio and are compared to the installed source baseline. Network concurrency, mobile and long-session performance remain unverified.

Backups: ServerStorage.BladeStrikersArchive.BeforeAdminSkillCooldown20261104, with BeforeLayoutPolish and BeforeAccessList20261105 subfolders. Disk baseline: exports/qa/backups/skill-cooldown-live-20261104.json. Fresh comparisons preceded writes; the latest staged behavior was merged rather than replaced by an older disk version. The original VFX library remains 3,839 descendants. Private Edit helpers and preview rows are removed. The Owner's observed grant/toggle, selected skill and two-bot free-practice setup were restored across the necessary UI reload. No inventory reset, coin grant, profile-transport change, extra local clients, publishing or cloud-save claim.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
