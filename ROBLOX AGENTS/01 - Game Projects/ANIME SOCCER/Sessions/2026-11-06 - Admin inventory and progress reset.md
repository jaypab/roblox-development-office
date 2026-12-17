# Admin inventory grants and selected-player reset — 6 November 2026

Implemented user request in the existing Admin GUI. Economy keeps coin grants and
adds SWORDS/STYLES mode buttons, a click-to-browse dropdown (48 swords/15 styles),
a copies field (1–100) and Grant button. User explicitly requested dropdowns rather
than typing item names. No item search textbox remains. Selected target is shown
near the grant action. Added DATA / RESET tab, connected-player selection, server
profile review, exact username confirmation and red Wipe Selected Player button.
Existing admin artwork reused; nested scroll keeps all controls available.

Owner only, enforced server-side by Owner UserId plus server role permissions.
Developer/Moderator/Tester cannot grant inventory or reset data. Targets are real
connected Players, never bots or arbitrary offline profile keys. Reset requires
that target is in lobby, not a match/practice participant. Confirmation expires
after60s and is bound to actor, target, profile session, request ID and token.
No grants or resets were executed against a real connected player during agent
tests; only a non-mutating self preview was requested.

Grants add copies and unlock the selected style; they do not auto-equip or alter
rarities. Reset restores the current ProgressionRules.Default gameplay profile:
coins/wins/playtime, swords/styles/skills and equipment, daily/spin progress,
commerce history and boosts. Personal settings, separate admin roles/permissions
and bounded administrative receipt metadata remain. Duplicate admin receipts
survive wipe and profile validation, preventing old grant retries from restoring
items or a wipe retry from deleting subsequent new progress. Receipt window64,
like existing bounded coin/commerce retry windows.

Mutations wait for an in-flight save, use the existing profile lease/session token
and save transport, block normal mutations/time accrual while operating, validate
whole-profile copies, and report Saved only after actual save success. Transient
save failures retain same-request retry; session loss is an error without cloud
confirmation. No RemoveAsync on player profile keys. The only RemoveAsync used
was cleanup of a unique temporary AdminProof test key in Studio QA storage.

Sources: Shared/AdminProgressRules, Shared/AdminPermissions, Shared/ProgressionRules;
Server/AdminProgressService, Server/AdminConsole, Server/ProfileService;
Client/AdminPanel. tools/install_admin_progress_ui.luau updates native GUI.
Newest live sources compared before guarded writes; originals plus GUI retained
in ServerStorage.BladeStrikersArchive.AdminInventoryReset20261106. Private candidate
verification modules retained in that archive as PrivateVerificationModules.

Verification:50 private assertions passed, covering permissions/spoofing, copy
grants, ownership/counts/limits, invalid requests, durable retries, target/token/
username/expiry checks, in-match reset denial, reset defaults/preferences, failed
save reporting, untouched other profiles, and new private-session reload.
Actual QA-cloud proof used the same selected BladeStrikersQA_StudioDevelopment_v1
store with unique AdminProof_85ef11452f2e4e66_Player_1234567001 key. Sword and style
grants saved/reloaded in a fresh ProfileService session; reset saved/reloaded in
a third session, defaults and settings/receipts checked. Temporary test key was
removed. This is real cloud persistence on private fixture data, not a reset of
a real account or a fresh Studio/network concurrency test.

157 active non-archive sources compiled before final dropdown-fitting edit; final
controller edit compiled separately. Native UI selected Swords/Styles, showed48/15
choices, accepted item selection and safely rejected grants to nonexistent target
NoConnectedQA123; real wallet remained8247 coins/1win. Data preview showed selected
real username/UserId, stats and inventory counts; empty/wrong confirmation kept
Wipe disabled. No valid real-player wipe was submitted. Initial item list refresh
and button artwork issues were caught and corrected before dropdown conversion.
Dropdown auto-scroll was added after an observed clipped list. Last numeric fit
check/screenshot was inconclusive because user was actively navigating/testing
(Data page/MoonV1 selection); no final fitted-viewport pass is claimed. At user
request, stopped all Studio interaction and left Play running for their own testing.
No place publication or multi-client tests. Rojo/Lune/Selene/StyLua toolchain is not
configured in this existing project; no gate result claimed for those tools.

Evidence: exports/qa/admin-progress/verification.json. Reproducers:
tools/verify_admin_progress.luau; tools/qa/AdminProgressCloud.server.luau.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
