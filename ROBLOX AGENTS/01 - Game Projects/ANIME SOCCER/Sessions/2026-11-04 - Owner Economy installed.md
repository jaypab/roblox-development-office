---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-11-04
updated: 2026-11-04
---

# Owner coin grants — installed 4 November 2026

User requested admin economy manipulation for their own account or a selected account. It was first staged while another editor completed style-roll work. The user subsequently authorized installation: "okay install it now". The final merge preserved the newer Game.BuyStyleRoll authorization through the Styles vendor and existing StyleCopies/BuyStyleRoll wallet/profile behavior.

Usage: F2 → ECONOMY → USE MY ACCOUNT, or choose a connected player / enter their username or UserId → enter a positive whole coin amount → ADD COINS. The list and balance are refreshed from the existing server snapshot. Only jayycreation (11762459807) has the Economy permission. Developer, Moderator and Tester remain denied. Targets must be connected real players. The configurable maximum is1,000,000 per grant; wallet overflow is rejected. No offline account writes, subtraction, reset, Robux or match-stat controls were added.

Editable native objects live under StarterGui.BladeStrikersAdmin.CanvasFrame.Panel.Main.EconomyPage and Panel.Sidebar.NavigationScroll.EconomyTab. The targeted builder cloned existing UIverse artwork and input/button templates. All previous pages remain. Layout specification and builder: staging/admin-economy-20261104/EconomyLayout.json and build_native_page.luau. Original GUI and six changed existing modules are backed up under ServerStorage.BladeStrikersArchive.BeforeAdminEconomy20261104; disk baselines are exports/qa/backups/admin-economy-install-disk-20261104.json and admin-economy-install-live-20261104.json.

Nine installed/matched sources:

- Shared/AdminEconomyConfig: grant/receipt/request settings.
- Shared/AdminEconomyRules: pure amount/receipt validation and bounded retry ledger.
- Server/AdminEconomyService: owner authorization, connected-account resolution and existing profile save.
- Shared/AdminPermissions: Owner-only Economy tab.
- Shared/ProgressionRules: additive AdminCoinGrants default/migration/validation.
- Server/ProfileService: GrantCoins mutator with existing readiness/lease validation, revision and published wallet attributes.
- Server/Game: pass progression to AdminConsole without regressing newer style-roll routing.
- Server/AdminConsole: GrantCoins command, owner-only acknowledgement/snapshot data and existing session audit log.
- Client/AdminPanel: native Economy form, connected-account list and stable retry-ID behavior.

Existing session-locked profile saves are reused. The last32 grant receipts per target persist in AdminCoinGrants; repeated IDs with matching actor/target/amount within retained history do not add twice. Altered requests sharing an ID are rejected. Save exceptions preserve the same pending client request ID; save failures explicitly report retry-needed. Old retries beyond retained history are outside its guarantee. Admin grants do not apply match-coin boosts or consume commerce/free-spin sequences. Admin logs remain session-only, as before.

Evidence:94 isolated rules/service/profile/console assertions passed after the final merge;14 chunks compiled, including tests/dependencies. An unparented native GUI clone passed8 rectangle and editable-control checks before installation. Final9 live sources match the reviewed disk/payload; native page/tab and backup exist. Layout verifier reports0 failures/0 warnings (3 informational notices). No Rojo/Lune/Selene/StyLua four-gate claim; those local tools were unavailable.

During the first normal one-client session, an actual native form request added99,999 coins to jayycreation from0, with a single durable receipt and server audit message: "Added 99999 coins to jayycreation [11762459807]. Balance 99999 | Saved". The assistant did not issue a grant or seed a profile. Subsequent user style purchases changed the balance normally and retained StyleCopies/commerce receipts. An actual read of BladeStrikersQA_StudioDevelopment_v1.Player_11762459807 confirmed that same grant receipt persisted; the inspected saved balance was74,499 and commerce sequence11, a point-in-time observation while the user continued shopping. Runtime SavedRevision matched Revision in the captured ready record. These observations prove the reviewed QA write/read, not a subsequent rejoin or production-player save.

Studio cloud transport remains BladeStrikersQA_StudioDevelopment_v1, separate from production BladeStrikersProfiles_v1. No API setting, production profile or role grant was changed. Selected-account/denied-role/retry/outage tests used private fixtures; no second real player or extra local client was launched. Existing Donate/FreeSpin startup wait warnings and asset85675345100990 access warning were observed; no Economy runtime error appeared in the inspected log. Read-only diagnostic Scripts removed themselves; temporary diagnostic attributes cleared after evidence capture. Studio left in single-client Play for user testing. No game publish or cloud place-save completion claim.

Evidence JSON: exports/qa/admin-economy-installed-20261104.json. Prior staging records remain historical and are superseded for installation status by this document.


Related: [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]], [[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]].
