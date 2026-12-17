---
type: session
scope: project
project: Blade Strikers
created: 2026-11-03
updated: 2026-11-03
status: implemented
---

# Lobby free spin — 3 November 2026

Implemented in existing place **98732023665160**. User requested a lobby model
and the supplied `Workspace.Spin Wheel GUI`, then approved Boneharvest Reaper,
Sickles style and 15-minute 2x/3x match-coin boosts. These later mixed rewards
supersede the initial coins-only direction. No Robux spin purchase is included.

## Player behavior and prototype rewards

Visit the blue/gold wheel and press **E**. The first spin is available immediately;
the next successful spin becomes available 900 seconds later. There is no bank
of accumulating free spins. Production timestamps include offline time; Studio
profiles deliberately reset when Play stops. Natural elapsed 15-minute sessions
and cloud persistence are not verified by the injected clock tests.

| Prize | Chance |
| --- | ---: |
| 50 coins | 30% |
| 100 coins | 25% |
| 250 coins | 15% |
| 500 coins | 8% |
| 2x match coins, 15 minutes | 10% |
| 3x match coins, 15 minutes | 6% |
| Boneharvest Reaper, Epic | 4% |
| Sickles style | 2% |

Amounts, weights, duration and duplicate conversions are prototype settings in
`src/Shared/FreeSpinConfig.luau`. The visible odds match the server weights.
The existing Epic Reaper is the user's selected prize; its original source is
preserved and the menu displays an actual model in a ViewportFrame. Sickles
unlocks the existing style; no new ability or damage is introduced. Equipment
is added to Backpack without forced equip. Extra swords add copies; at the
copy cap the prize converts to 400 coins. Already-owned Sickles converts to
300 coins, disclosed in the native odds panel. Full wallets do not consume a
coin/conversion spin; near-full wallets receive the remaining capacity.

Boosts multiply the completed official match reward and win bonus, using the
server clock. Sales, wheel prizes, Robux donations, wins and soccer physics are
unaffected. A 3x boost takes priority; the remaining 2x time waits behind it.
Repeated boosts extend their own duration. They never combine into 6x.
An editable small HUD badge shows the active multiplier and countdown.

## Native model and GUI locations

- `Workspace.BladeStrikersWorld.Lobby.FreeSpinStation`: 33 anchored native parts,
  including the invisible interaction point. Origin (-14, 6.15, -258), front +Z.
- `StarterGui.BladeStrikersFreeSpin`: supplied wheel/base/pointer/hub, button,
  close and odds-panel artwork, with draggable native labels and reward slots.
- `StarterGui.BladeStrikersBoosts`: editable boost badge. Controllers bind these
  saved-place objects; they do not rebuild the layout during gameplay.
- Originals and previous revisions are retained in
  `ServerStorage.BladeStrikersArchive.BeforeFreeSpin20261103`,
  `FreeSpinSourceBackup20261103` and `BeforeMixedSpin20261103`.
  The original Workspace Spin Wheel GUI is also unchanged.

The explicitly requested roblox-3d-model skill routes hard-surface props to
Kiln. Kiln/KILN_HOME and upload credentials were unavailable on this machine.
No tools were installed. This task used a deterministic editable native-part
fallback, with a front concept gate and actual Studio visual checks, rather
than claiming an AI-generated/imported mesh. No mesh asset ID was invented.
The front concept is `assets/models/free-spin/concept.png`; the actual supplied-art
menu is shown by the native screenshots below. `concept-initial.png` preserves
the earlier coins-only concept. Concept art is not the native menu rendering.

## Sources and transport

New: Shared/FreeSpinConfig, FreeSpinRules; Server/FreeSpinService,
FreeSpinBootstrap.server; Client/FreeSpin.client. Modified:
Shared/ProgressionRules, Server/ProfileService, Client/MenuController.

The additive profile migration retains cooldown, spin sequence/last result and
both boost expiry timestamps through the existing session-locked save adapter.
Legacy profiles default to no boosts and a ready spin. New profiles still own
only Fire/Water and Wooden Sword. Cosmetics and official participant rewards
retain their previous rules. ProfileService passes its server clock into the
pure match-reward function. Existing saved ownership is preserved.

The new declared native `ReplicatedStorage.BladeStrikers.Remotes.FreeSpin`
RemoteEvent accepts only State/Spin requests. Server checks valid movement,
alive character, Waiting role, official participation, proximity and an
unobstructed approach. Requests are rate limited. Only the server draws the
ticket, commits reward/cooldown/receipt, and then sends presentation data. The
client's angle, close action and animation completion cannot award anything.
Retrying the current sequence returns its recorded result; older sequences
cannot reroll. Save failure retains the existing retry/session behavior; no
stronger cloud durability claim is made for this new free reward.

Build sources: `tools/build_free_spin.py`, `build_free_spin_native.luau`,
`prepare_free_spin.py`, `prepare_free_spin_upgrade.py`; native specification
`assets/models/free-spin/station.json`. One-shot installers guard live source
baselines and archive old objects. Do not rerun them over user refinements.

## Actual evidence

- **101 pure checks passed** in Studio's isolated Edit evaluator: exact odds,
  all reward kinds, timestamp migration/rejection, retry/cooldown boundaries,
  wallet/copy caps, duplicate conversion, boost scheduling, profile snapshots,
  receipt-safe match multiplication, normal expiry and unchanged sale/wheel value.
- **46 one-client runtime checks passed** using actual ProfileService and
  FreeSpinService with a private memory profile and injected clock/tickets:
  all eight prizes, retries, cooldowns, server-clock 2x/3x match payouts,
  world distance/obstruction/death/role/participant checks. These private checks
  did not give the real player their fixture prizes.
- **92 sources compiled**, no parse errors, under the inspected Shared/Server/
  StarterPlayer source roots. All **8 affected runtime sources** exactly match
  disk on the final Server readback after line-ending normalization.
- Native model: 33 anchored parts, supplied sword source exists, **17 grounded
  approach samples** hit the real Plaza. The first floor fixture incorrectly
  hit the non-colliding LobbySpawn; corrected probes use RespectCanCollide.
  These floor probes are not a whole-lobby reachability or mesh-budget proof.
- Real E opened the menu. Actual Reaper ViewportFrame model rendered. Native
  click produced a server-selected **250-coin** result, balance **50,000 to
  50,250**, sequence 1, a 900-second next-at value, pointer on the 250 wedge
  at rotation 270, result text and disabled cooldown button. The earlier
  coins-only test awarded 50 before the deliberate upgrade restart; it is not
  part of this final session's balance.
- Odds toggle and close passed. Dynamic labels have no unbound sentinel.
  Personal world sign counted down. Final camera Custom, root unanchored,
  temporary QA scripts removed. One client only, no bots spawned.

Screenshots: `exports/qa/free-spin-menu.jpg`, `free-spin-result.jpg`.
Structured evidence: `exports/qa/free-spin-evidence.json`.
Fixtures: `tools/verify_free_spin.luau`, `verify_mixed_spin_runtime.server.luau`.

## Limits and final state

Startup emitted delayed WaitForChild warnings for FreeSpin and the existing
Donate GUI; both subsequently appeared. Final console had no FreeSpin runtime
error. The tooling's camera-reset message also appeared. An earlier superseded
floor fixture failed as recorded above; it is not counted as a passing run.

No real cloud save/rejoin, real networking, natural-duration 15-minute cooldown
or boost session, low-end frame-time benchmark, mobile/gamepad validation,
publish or independent cloud place-save confirmation occurred. The one-client
Play session is left active with the tested temporary profile, menu closed and
camera/root restored; subsequent user/editor Stop ends that memory session.
Rare grants/boost payouts were proved through private runtime fixtures rather
than by forcing rare rewards into the real player inventory. Next: user visual
review of placement, then the previously requested lobby HUD/menu refinements.

Primary references checked 3 November 2026: Roblox Creator Hub
[client-server security](https://create.roblox.com/docs/scripting/security/client-server-boundary)
and [TweenService](https://create.roblox.com/docs/reference/engine/classes/TweenService).
