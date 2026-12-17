---
type: session
scope: project
project: Blade Strikers
created: 2026-11-03
updated: 2026-11-03
status: installed-scoped-checks
---

# Supplied donation celebrations — 3 November 2026

User requested including the original TopDonators celebrations, then supplied
four real Developer Product IDs. All four were found in this game's product
catalog (universe10773764003, place98732023665160).

| Product tier | ID | Celebration | Price returned in this session |
| --- | --- | --- | --- |
| Existing1–100 | Existing seven IDs retained | Parachuting Robux crate, donor avatar/name/amount, board particles, announcement and sound | Existing live price display |
| 500 | 3727939583 | Blimp plus crate/particles | 200 |
| 1,000 | 3727939612 | Robux Nuke plus crate/particles | 400 |
| 10,000 | 3727939638 | Portal/meteor Starfall plus crate/particles | 4,000 |
| 20,000 | 3727939677 | Starfall plus crate/particles | 8,000 |

These are observed API prices, not an explanation for the difference from product
names. Buttons request each viewer's current GetProductInfoAsync price. Large
buttons show the product tier separately from price. The configured product
selects the cosmetic tier, while the ledger, donor ranking, world signs and
announcement amount use the receipt's actual CurrencySpent. No IDs were invented.

## Integration

- The existing Donations.ProcessReceipt callback remains the sole receipt path.
  Donations.Process first confirms the existing replay-safe ledger entry. Only
  then does an asynchronous cosmetic relay claim that purchase using a unique
  FxToken in the same ledger entry and send DonationCelebration to waiting
  viewers. No currency/total is changed by a visual claim.
- The claim is at-most-once across retries/relay instances. UpdateAsync transform
  functions never broadcast. If a server fails after claiming but before sending,
  a cosmetic may be lost; the paid receipt remains confirmed. A visual failure
  cannot block, reverse or double-credit the donation.
- No client donation-grant endpoint, imported receipt manager or kit demo grant
  was activated. The new remote has no OnServerEvent purchase/grant handler.
- The supplied world/UI cosmetic code is adapted to the actual donor board and
  lobby floor. Six original model templates and all15 board emitters are cloned
  to ReplicatedStorage.BladeStrikersAssets.DonationFX, with embedded scripts
  stripped and collision/touch/query disabled on cosmetic clone parts. Mesh,
  texture and sound identifiers are preserved. Imported originals remain intact.
- Models, particles, camera effects and flashes are client-local for Waiting
  viewers. Selected/playing actors do not receive a celebration. Role changes,
  respawn and admin-panel opening clear active effect work, connections, tweens
  and objects; camera values are restored. Match physics and server lighting
  are unaffected. Optional local night is disabled by default.
- Client queues are bounded (12), recent keys deduplicated (256), and overlapping
  crate drops capped (3). Large scenes queue through the imported presentation
  timing with26/32/36-second Blimp/Nuke/Starfall intervals.
- A donor's donation panel closes when their effect starts so it does not hide
  the celebration. Studio payloads are marked [TEST]. Studio totals remain
  memory-only; test claims never open a DataStore.

## Editable native assets and source changes

- `StarterGui.BladeStrikersDonate.Panel.Products` is now a native ScrollingFrame
  with11 editable product buttons. Existing art, panel size and close controls
  remain. `StarterGui.BladeStrikersDonationFX` is the native container for the
  kit's transient announcement artwork.
- New shared: `src/Shared/DonationFxRules.luau`.
- New server: `src/Server/DonationCelebrations.luau`.
- New client: `src/Client/DonationFxScope.luau`, `DonationWorld.luau`,
  `DonationCelebration.client.luau`.
- Updated: `src/Shared/DonationConfig.luau`, `src/Server/Donations.luau`,
  `src/Client/Donate.client.luau`.
- Build/QA: `tools/build_donation_fx_native.luau`,
  `tools/adapt_donation_fx.py` (guarded one-shot baseline adapter),
  `tools/verify_donation_fx.luau`, revised private-fixture dependency in
  `tools/verify_lobby_systems.luau`.
- Original cosmetic sources preserved under `assets/vfx/DonationKit`.

Guarded live/disk comparisons preceded the8-source install. Existing native menu
and previous changed scripts are archived under
`ServerStorage.BladeStrikersArchive.BeforeDonationCelebrations20261103`.
Original kit remains under BeforeLobbyRefinement20261102.OriginalTopDonators.
Local baseline: `exports/qa/backups/donation-fx-before-sources.json`.

## Actual checks

- **144** private relay/claim/tier checks passed for all11 products, retries,
  another relay instance, optimistic transform re-execution, mismatched receipt,
  storage failure, missing confirmation, payload validation and renderer failure.
- **10** actual engine cleanup checks passed: owned objects, signal disconnect,
  cancellation of delayed work/tweens, idempotent Clear and released references.
- **137** existing receipt/memory-store tests passed with the expanded catalog;
  **120** existing lobby/time/donation regressions passed. Private fixtures never
  started the application's receipt callback or credited a real donor.
- **102** installed production sources compile; all **8** affected sources match
  disk. Eleven native product buttons exist. **98** mesh/texture/sound identifier
  comparisons passed against the six originals. The15-emitter source is intact.
- A phase-frozen **Edit-mode** preview used the actual adapted parachute geometry
  and eight original streaming emitter layers at the small-tier scale. After the
  first view showed the card behind the canopy, the donor card was moved above
  it and visually reviewed with visible avatar, name and amount. This is a static
  phase review, not a real paid donation or full animation timing test.
- Initial MCP captures were blank while Studio rendered in the background.
  Bringing Studio forward with the computer-use skill made the actual viewport
  visible; captures then showed the effect. Temporary scene, frozen emitters,
  private modules, selection, GUI Enabled flags and camera were cleaned/restored.
  No Play/Stop was issued during this task, respecting the user's manual test.

Evidence: `exports/qa/donation-celebrations-evidence.json`,
`donation-fx-payload.json`, `donation-crate-preview.jpg`.

## Remaining manual checks

In the next one-client Studio Play session, open Top Donators with E and confirm
a Studio test donation. Check the crate descent, text/amount, particles, sound,
donor-board refresh and cancellation. Then test the500/1000/10000/20000 products
and verify camera return and cleanup when leaving Waiting. No real purchases,
full live cinematics/audio, separate-client visibility, production persistence or
performance certification is claimed from the private checks/static preview.
Studio profiles and donation test ledgers remain memory-only. No Studio API access
was enabled, no multiple clients were launched, and no game publish or cloud-save
verification occurred. Last observed mode: Edit.

Official receipt API reviewed3 November2026:
[MarketplaceService.ProcessReceipt](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService#ProcessReceipt).
Confirmation authority remains the server receipt, not the purchase-finished UI event.


[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-03 - Confirmed donation celebrations]]; [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-03 - Donation product tier and receipt amount]].
