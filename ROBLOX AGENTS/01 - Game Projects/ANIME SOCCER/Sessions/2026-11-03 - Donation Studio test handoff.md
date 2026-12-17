---
type: session
scope: project
project: Blade Strikers
created: 2026-11-03
updated: 2026-11-03
status: manual-test-pending
---

# Donation Studio test — 3 November 2026

User asked to test Roblox donations. After Studio was stopped during the native
flow check, the user chose “Let me test it myself—show the steps.” Do not resume
Play/Stop or complete a purchase on their behalf as part of this handoff.

## Ready for the user

1. Press Play/Test in Roblox Studio, using one client.
2. Walk to Top Donators in the waiting lobby and hold E to open donations.
3. Confirm the menu status says STUDIO TEST, then select the 1 Robux button.
4. Inspect Roblox's confirmation and confirm only the Studio test purchase.
5. Expect STUDIO TEST / Simulated total in the menu, BSDonated updated by the
   receipt handler and the Top Donators board within its normal five-second draw.
6. Cancel another prompt to check that cancellation leaves the total unchanged.
   A second completed purchase should increase the total again. Stop/Play resets
   the test ledger.

These are manual acceptance steps, not a claim that the native purchase passed.
If the prompt does not identify itself as a test, stop and report its message.

## Changes and scope

- `src/Shared/DonationConfig.luau`: StudioTestEnabled=true, honored only while
  RunService:IsStudio(). All seven existing Developer Product IDs are unchanged.
  Set this false to return Studio to disabled purchase preview.
- `src/Server/Donations.luau`: a fresh volatile receipt store for Studio tests;
  existing receipt validation/deduplication and actual CurrencySpent accounting
  are reused. Production continues to require its existing durable ledger.
  Initialization is idempotent. Runtime-only inspection is available through
  Get() on the application's normal server require context.
- `src/Client/Donate.client.luau`: buttons enabled in configured Studio test mode,
  explicit simulated/memory-only menu and thank-you labels. Native StarterGui
  artwork and board models are unchanged.
- Backups: `ServerStorage.BladeStrikersArchive.BeforeDonationStudioTest20261103`,
  `exports/qa/backups/donation-before-test-sources.json` and
  `donation-before-test-session.json`.
- No Studio API access was enabled. Test storage never opens a DataStore.
  Nothing was published. No real charge, live receipt or cloud save/rejoin was
  verified. Studio ledger totals are not evidence of money received.

## Actual evidence

- All seven IDs were returned by GetDeveloperProductsAsync for universe
  10773764003/place 98732023665160. Current session prices were 1/2/4/10/20/30/40,
  for the products originally named 1/5/10/25/50/75/100. These are observed API
  values, not an asserted reason for the difference. Buttons display actual
  GetProductInfoAsync prices. Donor totals use the server receipt amount.
- 93 isolated receipt/memory-store checks passed: seven products, repeated
  delivery, adjusted charge amount, invalid receipts, failed/no store, conflicting
  replay, copy isolation and fresh-session reset. Private ModuleScripts were
  disposed; the application callback and live donor total were not injected.
- Existing private lobby/time/donation regression suite: 120 checks passed.
- 97 installed production sources compile; all three changed sources match disk.
- Fresh one-client Play had all seven Interactable buttons with actual prices
  and BSDonationStudioTest=true. The initial, disabled menu was already observed
  opened by the user before the test changes.
- Current Studio-memory profile was captured and restored into a guarded fresh
  memory record: 50,000 temporary coins, Fire/Water, Wooden Sword, zero commerce
  and spin sequence. Existing Developer grant and offline seterdaw JP flag
  override were preserved. This was memory continuity, not cloud persistence.
- A native test confirmation was NOT reached. E/menu clicks were inconclusive
  during movement/Play changes; a screenshot showed Daily Login rather than a
  purchase prompt. No purchase was confirmed. Temporary QA scripts were removed.
  User then explicitly chose to perform the native check themselves. Last
  observed Studio mode was Edit; no subsequent Play was started by the agent.

## Follow-up

Native purchase/cancel/repeat flow, Roblox-generated receipt delivery, donor-board
update and actual simulated amount await the user's check. Production purchase,
durable donation save/rejoin and cross-server ranking remain unverified. No
multiple clients were used. Missing local Rojo/Lune/Selene/StyLua gates are not
claimed; Studio parsing and private tests are the recorded evidence.

Official API references reviewed 3 November 2026:
[Developer Products](https://create.roblox.com/docs/production/monetization/developer-products)
and [MarketplaceService](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService).
ProcessReceipt is the credit authority; PromptProductPurchaseFinished is UI
feedback and never awards a donation.

Evidence: `exports/qa/donation-studio-test-evidence.json`,
`tools/verify_donation_test.luau`, `tools/verify_lobby_systems.luau`.


Related: [[CURRENT STATE]], [[KNOWN ISSUES]].


## Supplied donation celebrations found — 3 November 2026

Read-only inspection found the intact original TopDonators kit at
ServerStorage.BladeStrikersArchive.BeforeLobbyRefinement20261102.OriginalTopDonators.
Kit/Kit_ServerStorage/DonationFXAssets contains Blimp, Meteor, Portal,
ImpactVisuals, FloorAmbiance and RobuxNuke. Original DonateFXPoint contains15
particle emitters. DonationWorldFX defines a parachuting Robux crate with donor
avatar/name/amount for each donation, plus Blimp500+, Nuke1000+ and Starfall10000+.
Archived client DonationFX adds tiered particles/text/sounds/camera effects.
These are inspected script definitions/templates, not verified rendered behavior.
Current donation code updates BSDonated and purchaser Thanks only; it does not
fire either original FX event, and the live donor board has no FX emitters.
Original scripts remain inactive and no receipt authority was replaced. No Play,
Stop, purchase, camera movement or FX preview was performed for this inspection.
Next integration must adapt just the cosmetic handlers to confirmed new receipts,
prevent replayed celebrations, preserve originals and avoid the kit's old receipt
manager or arbitrary client donation-grant endpoint. Current small-product catalog
does not reach the kit's larger single-donation thresholds. Evidence:
exports/qa/donation-effects-inspection.json. No new product/animation IDs created.
