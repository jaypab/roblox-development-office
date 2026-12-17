# Required wipe reason and automatic kick — 6 November 2026

User requested a reason field and automatic kick after a selected-player progress
reset, with message such as moderator wiped your data, reason: ... . Added a
required multiline DataReason field below the online player list in Data/Reset.
Both UI and server require3–160 Unicode characters after whitespace/control
normalization (maximum640 raw bytes). Existing exact-username and60s server
confirmation remain; permissions remain Owner-only. Grant sword/style unaffected.

Server filters the reason with TextService.FilterStringAsync from the authenticated
actor UserId, then GetNonChatStringForBroadcastAsync. Only this filtered text is
placed in published profile receipts and kick messages; unfiltered raw input is
not stored/published. Reason and moderator username are retained with the durable
wipe receipt. Legacy receipts without reason remain loadable. Retries reuse the
original filtered reason and do not reset progress again. A filter outage aborts
before reset and permits same-request retry. Revalidates session, target, lobby
status and actor authorization after yielding to filtering.

After Profiles.Save returns confirmed success and no SessionLost state, schedules
a .25s deferred selected-player kick. No kick on failed saves or filtering. Replay
does not duplicate a scheduled kick. Kick message:

    A moderator wiped your game data.
    Reason: <filtered reason>
    Please rejoin to start again.

Existing memory opt-out still reports Session only; Save is session-local there.
Current selected Studio transport remains persistent isolated QA cloud. Cosmetic
refresh is isolated so it cannot suppress the kick after a successful reset.
Console result reports scheduled kick vs unconfirmed save.

Changed sources: Shared/AdminProgressRules; Server/AdminProgressService;
Server/AdminConsole; Client/AdminPanel. Updated tools/install_admin_progress_ui
and private test reproducers for required reason/mock kick. Newest live baselines
were captured and byte-guarded. Original sources/GUI retained under
ServerStorage.BladeStrikersArchive.AdminWipeReason20261106. No publication.

Verification: all4 changed sources compiled in Edit;29 private fixture checks
passed for reason validation/normalization/Unicode, filtering failure, no mutation
on absent reason, no kick on failed save, filtered receipt/identity metadata, no
raw reason in publish data, save retry preserving later progress, deferred kick
after save, selected target only, correct filtered message, duplicate scheduling
protection, legacy receipt migration and unchanged profile lock. Filter/save/kick
were injected private stubs; zero real-player kicks or wipes performed by agent.
Actual TextService, UI and disconnection were intentionally left for user testing.
Subsequent full-regression/full-game-compile attempts were unavailable because
the user had already started Play; no pass claimed for those attempts. Original
50-check suite and isolated-cloud proof retain their earlier pre-reason scope.
User subsequently confirmed: "nice working now on my end". Human acceptance
recorded for this update; no additional Studio interaction after that confirmation.

Evidence: exports/qa/wipe-reason/verification.json and tools/verify_wipe_reason.luau.
API references: https://create.roblox.com/docs/reference/engine/classes/TextService
and https://create.roblox.com/docs/reference/engine/classes/TextFilterResult .


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
