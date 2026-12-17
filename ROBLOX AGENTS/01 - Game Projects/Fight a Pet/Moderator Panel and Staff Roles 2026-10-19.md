---
project: Fight a Pet
type: implementation
status: verified-local-release-review-pending
updated: 2026-10-19
---

# Moderator panel and staff roles — 2026-10-19

Implemented locally in Studio/current separate build. No moderators assigned in the real StaffRoles store by this task. Not published.

## Requirement audit

- Owner remains exact jayycreation/UserId11762459807, immutable through the manager. Single bottom-right private toggle says ADMIN for Owner or MOD for Moderator; anchor/position retained.
- StaffRoles DataStore/keyModerators_v1 stores `{Revision, Ids={UserIdString=true}}`. Startup loads saved list; owner-only AddModerator/RemoveModerator use verified numeric Roblox UserId and atomic UpdateAsync merging. ListModerators refreshes the owner roster. Add/remove confirmation in UI. Saves must succeed before local grant/revoke.
- MessagingService FAP_StaffRoles_v1 prompts other servers to reread authoritative roles;30second polling recovers missed notifications. Moderator requests reread roles uncached before execution; outage/corrupt data refuses permission. A missing/deleted role list removes cached privileges. Owner retains access during role outages.
- StaffRuntime is the single remote entry point: role authorization runs before command parsing/dispatch. Moderator command whitelist contains Spectate/Unspectate/TeleportTo/ReturnToGarden/Bring/Warn/ServerAnnounce/Kick only. Economy/progression/pet/destructive owner tools and staff-manager calls from Mods immediately kick before dispatch. Owner legacy cross-server commands retained; owner Kick reason now filtered before routing.
- AdminHandler builds two private server templates; grant/refresh clones only the permitted one into PlayerGui. Mod GUI contains ONLY the Moderation tab/commands, no disabled Economy/Pets/Staff Manager/Owner Tools or pet picker. Saved-role changes grant/remove UI for online players and revoke active staff camera/travel. New character clears obsolete camera/travel flags.
- Owner has Economy/Progression/Pets/Moderation/Staff Manager/Owner Tools tabs. Staff manager loads current saved UserIds and adds/removes IDs. Responsive cream/rounded/black-stroke/FredokaOne design, single tab selection and scrollable commands.
- Imported5 relevant local PNGs: icon_23 face/eyes→Spectate, icon_55 shield→Staff, icon_61 pin→Teleport, icon_68 alert→Announce, icon_70 warning→Warning. Added mapped asset IDs and source provenance to IconMap; temporary icon server stopped. Existing16 maps retained.
- Spectate fires StaffSignal only to authorized staff and sets CameraSubject to the target Humanoid; shared StaffClient follows respawns, handles target exit, and offers UNSPECTATE. PetMountClient yields camera control and sends zero movement while spectating; client controls/camera restore on exit. Already-authorized camera exit remains available during a role-store outage.
- TeleportTo moves staff root/mount to a local target, pauses own active run while visiting, temporarily overrides mount bounds to avoid snapping back, and provides RETURN restoring previous run/state/location. Bring requires caller Safezone, ends target active run before moving them to caller (unextracted run eggs follow ordinary run-ending rules). Busy profile movement refused. Moderators cannot punish/bring protected staff.
- Warn sends a filtered warning; ServerAnnounce filters and broadcasts a7second bold framed message through common StaffClient loaded for every player; Kick filters reason. Messages fail closed on filter error and role is checked again after filtering. Per-command/rate limits and10second announce cooldown. New moderation tools operate in current server; owner existing cross-server economy/progression/pet/Kick tooling retained.

## Verification evidence

- tests/staff_system.luau, staff-system-results.json:40 passing checks using production access/runtime/moderation/factory, fake roles/filter/signals/router and real fixture character roots. Ten owner-only commands deny/kick Mods without reaching router; all8 allowed staff actions dispatch; movement, pause/return/bounds, filtered warn/announce/kick, spam/filter failure, staff protection and exact role UI/tab structure verified.
- tests/staff_roles_native.luau, staff-roles-native-results.json:11 checks with actual isolated DataStore and actual role MessagingService. Two service instances observe saved grants, merge independent writers, load roles after service restart, save removal, preserve other ID, and block owner-role edits. Uncached backend inspected. Temporary role key removed and subscriptions stopped. Default StaffRoles untouched.
- tests/staff_ui_grant.luau, staff-ui-grant-results.json:5 checks execute the exact handler apply function with fake player/isolated GUI container and real private templates. Ordinary user gets no UI; grant clones restricted MOD, repeated refresh does not duplicate, removal destroys/revokes, Owner gets full Admin+Staff Manager.
- tests/staff_failure_security.luau, staff-failure-security-results.json:8 checks on outages/corruption/deletion, failed role save, owner availability, economic exploit kick and camera cleanup during outage.
- Actual owner client opened Staff Manager tab and loaded empty saved roster via real RPC. Self-spectate/unspectate through real endpoint changed/restored camera subject and stop toggle. Native TextService filter succeeded. No warnings/announcements/kicks were sent to real other players in testing.
- Restricted Mod GUI temporarily previewed on owner's client without granting a real Moderator role. Screenshot RestrictedModeratorPanel visually checked at1360x441: MOD toggle, only Moderation tab, imported eye/face icon, complete first card visible, styles match HUD. Preview removed and owner UI restored.
-87 source hashes/classes match Studio/build (16043instances), including StaffClient LocalScript and StaffSignal RemoteEvent. Real private templates/common StaffMessages load on fresh normal Play. No profile/currency/pet changes, actual staff grants, or publication by tests.

## Practical limits

Other live servers must run the newly published scripts to support the role UI and update listener. Actual native API testing used independent services within one Studio job; two separate live client/server accounts have not been exercised. User can assign the first real moderator in Staff Manager by UserId. Broader device/full multiplayer acceptance remains a release review. Existing owner-only security documentation is superseded by the new explicit moderator whitelist, not weakened for economy commands.

Sources changed: StaffRoles, StaffAccess, ModerationService, StaffRuntime, AdminHandler, AdminUIFactory, AdminClient, StaffClient, ServerMain, PetMountClient, IconMap; package_sources.py/build_place.py.

Vault read: AI Instructions, Home, Master Index, Project Overview, Current Development State, recent Development Log, Secure Owner Admin Panel and Technical Decisions. Official sources checked2026-10-19: https://create.roblox.com/docs/reference/engine/classes/TextService and https://create.roblox.com/docs/reference/engine/classes/TextFilterResult (broadcast filtering); existing cross-server documentation consulted from prior implementation.
