# Progression foundation — 1 November 2026

The user supplied the remaining development backlog and chose **completed-match
reward plus a win bonus**. This authorizes the progression phase after playable
soccer; shops/crates/art/mobile remain subsequent work within that backlog.

## Implemented

- Server-authoritative profile owns coins, unlocked styles/swords and equipped
  style/sword. Starters are Fire/Water/Beast and Wooden Sword. Only the three
  already fitted cosmetic sword profiles are shown; Iron/Deflection stay locked
  until a later acquisition system exists. The 48-source sword library is not
  silently assigned rarity or all declared ready to equip.
- Prototype rewards: **100 coins** for a connected selected participant completing
  an official match, **50 extra** for a winning participant. These are tunable
  amounts, not final economy balance. No rewards for waiting players, bots,
  cancelled matches or practice. No extra AFK/performance reward rule is selected.
- Server-generated per-round receipts prevent duplicate payout; bounded receipts
  persist with the profile. Clients cannot request a currency grant or equip an
  unowned/unknown item. Sword swaps are restricted to lobby/practice and do not
  change competitive stats.
- Inventory button and wallet display; generated loadout panel shows owned/free
  styles, equipped sword and locked fitted swords. Actual button input selected
  Water and equipped Wooden Sword. Dynamic captions update the generated child
  labels to avoid overlapping text; the timed-start caption received the same fix.
- Persistent adapter uses UpdateAsync session leases, bounded retries, periodic
  saves, player-leave/shutdown release and a versioned validated schema. Read
  failures/unknown data never become writable defaults. Failed final saves retain
  their record for retry; expired or lost leases reject progression mutations.

**Studio uses memory only and clearly states progress resets when Play stops.**
The live client confirmed no store is opened. Actual cloud save/reconnect and
shutdown persistence remain unverified; no public release or API-access setting
was enabled. The adapter follows Roblox's [player-data guidance](https://create.roblox.com/docs/cloud-services/data-stores/player-data-purchasing).

## Actual verification

55 pure/profile injected-storage checks passed: schema, ownership, rewards/cap,
duplicate/reconnect receipt, lock conflicts/takeover, read/save failure recovery,
repeated UpdateAsync callback, mutation during a write, leaving during load and
throttled recovery after load failure. Reopening inventory can retry an unavailable
profile after the prototype 60-second retry interval without resetting ready data.
These fake-store tests do not prove live cloud transport.

15 Match/Progression integration checks passed, including the actual completion
hook, winning/losing rewards, waiting/bot/disconnected exclusion, cancellation,
practice, repeated finish and equip restrictions. All 59 official match regressions
passed. Final compilation passed for all 33 scripts, including caption and recovery
updates. Ten final affected sources matched disk through Studio assertions.

13 one-client progression integration checks passed with real dispatch, starter
mesh/grip, no duplicate grip, no practice payout and no fixture balance. Client
remote attempts for unowned Iron and a forged Reward action were rejected, with
coins 0 and Wooden equipped. Actual inventory clicks and final visible child
caption values passed. Strict layout verification: zero failures/warnings; preview
inspected. Full mobile/gamepad control testing remains outside this check.

Retained failures: initial layout had three legibility/text-fit failures; generator
multiline strings failed compile before staging and were escaped correctly; first
mouse path omitted the generated Face wrapper; a same-batch open/click needed a
settled render before selecting; cleanup initially assumed a bots container. Safe
final cleanup confirmed Waiting, one client, zero bots and no runner/result folder.
VFX remains 3,839 descendants. No imported assets/animation IDs changed.

Evidence: exports/qa/progression-foundation-2026-11-01.json and final source payload.
The final recovery follow-up is in progression-recovery-final-2026-11-01.json;
its 55 profile checks supersede the initial 53-check checkpoint. The settled
inventory refresh kept Water selected, balance 0 and the Studio-memory label.
Backups: exports/qa/backups/pre-progression-foundation-2026-11-01.json and
ServerStorage.BladeStrikersArchive.BeforeProgressionFoundation20261101.
Rojo/Lune/Selene/StyLua gates remain unavailable in this legacy workflow; only the
listed Studio, fixture and generated-layout checks are claimed.

## Still to implement/verify

Paid additional-style catalog and shop; sword rarity assignments and fitting for
the remaining assets; crate prices/odds/server awards and Roll integration; broader
inventory presentation; actual cloud persistence; final environment/distinct arena
geometry and mobile/gamepad controls. No crate or shop purchase is exposed yet.
