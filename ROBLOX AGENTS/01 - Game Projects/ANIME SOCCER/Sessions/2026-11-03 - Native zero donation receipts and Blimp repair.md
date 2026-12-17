---
type: session
scope: project
project: Blade Strikers
created: 2026-11-03
updated: 2026-11-03
status: fixed-scoped-native-checks
---

# Studio zero-receipt and Blimp repair — 3 November 2026

The user's native20,000 test purchase completed, but no celebration appeared.
Inspection of the actual application handler found CurrencySpent=0, total0 and
Played=false. The earlier tests had used positive fixture amounts and missed the
native Studio receipt's zero-spend shape. This supersedes the earlier assumption
that Studio receipts would supply the product's simulated charge.

## Changes

- New `src/Shared/DonationReceiptContext.luau` prepares a cloned receipt only when
  the server is in explicit Studio test mode, StudioTestEnabled is true, the
  raw CurrencySpent is exactly numeric0 and the product is configured. It uses
  that product's nominal amount for the isolated simulated ledger/effects.
  ReportedCurrencySpent=0 and StudioSimulated=true identify the conversion.
- `src/Server/Donations.luau` now uses a reusable ReceiptHandler factory. It keeps
  raw and prepared diagnostics separate and retains the existing receipt
  validation, replay-safe ledger and cosmetic claim. RunService:IsStudio gates
  the test path. Published-server amounts, nonzero receipts, unknown products
  and invalid amounts are never replaced by a configured price.
- `src/Client/Donate.client.luau` uses ASCII separators in the test status, fixing
  replacement characters visible in the user's screenshot. The labels still say
  STUDIO TEST / simulated / memory only.
- A subsequent native500 test exposed a separate adapted-kit bug. The inner
  Blimp root part shadowed the outer world folder, so `m.Parent=root` tried to
  parent the model to its own child. In `src/Client/DonationWorld.luau`, that
  inner part is now blimpRoot and the parent remains the scene folder.

No new IDs, game physics, controls, data-store routing or API settings changed.
The original donation assets remain archived and unchanged. Backups are in
`ServerStorage.BladeStrikersArchive.BeforeStudioZeroDonationFix20261103` and
`BeforeBlimpRootFix20261103`, plus local `exports/qa/backups/donation-zero-*` files.

## Actual results

- First private-check attempt did not execute because automatic approval review
  hit an account usage limit. After the user said continue, the retry ran:
  **135** checks passed through the actual handler factory with private player,
  ledger and remote doubles. They cover all11 zero-value products, raw-receipt
  preservation, positive simulation, duplicate suppression, disabled test mode,
  unknown/invalid input, live zero and live adjusted positive receipts.
- Installed all three zero-receipt sources with old-source/absence guards while
  Studio was already in Edit. Four changed sources, including the later Blimp
  repair, matched live/disk. Changed sources compiled in Edit before installation.
- During the first fixed Play session, the user performed actual native Studio
  purchases. The real ledger contained seven confirmed receipts totaling32,006:
  20,000 +10,000 +1,000 +500 +500 +5 +1. Raw receipts were zero; the prepared
  receipt and test total used the product amount. A20,000 Starfall was visibly
  captured in Play, with crate/card/particles, portal/meteor and impact objects.
  The server's Played diagnostic records relay delivery, not proof of rendering.
- That session's500 tests exposed the Blimp circular-parent error described
  above. The user explicitly said Ready for one restart. Exact current temporary
  inventory, grant/flag entries and all seven simulated donation receipts were
  captured and restored only into guarded fresh Studio-memory records. Coins
  remained50,000 and donated total32,006; no production/cloud values were seeded.
- A private engine fixture then constructed the actual Blimp function and
  verified `scene/Blimp/Blimp` hierarchy. After restart, a test-only direct visual
  message rendered the flying Blimp in the actual client with correct scene
  parent. This smoke did not add a purchase or change the donor total.
- After that smoke the camera returned to Custom, the temporary camera/helper
  scripts were absent, and the user continued native tests. A later actual client
  read showed simulated total43,507 both in the menu and donor-board amount,
  confirming that subsequent native purchases and the board draw continued.
- A read-only board probe briefly failed to read the direct Amount child; a later
  descendant read found RankNum, PlayerName and Amount with43,507 R$. No board code
  was edited, and the cause of the first read failure was not established.

Evidence: `exports/qa/donation-zero-receipt-evidence.json`,
`donation-zero-starfall-live.jpg`, `donation-blimp-fixed-live.jpg`,
`tools/verify_zero_studio_receipts.luau` and the guarded session snapshot
`exports/qa/backups/donation-zero-fix-session.json`.

## Scope and next check

Studio remains a single-client memory-only donation test. No real Robux was
charged by these Studio transactions; no published-server donation/persistence or
real network concurrency is certified. The user's other chat separately tested
isolated cloud profiles (see PERSISTENCE-REJOIN-2026-11-03.md); that work was
preserved and is not evidence of a production donation-ledger test.

The user can now repeat each tier and review appearance/timing/sound. Starfall
was observed from a native test purchase; the repaired Blimp was visually checked
through a direct test message. Full human approval of every cinematic and audible
asset remains separate. No publish/save-completion claim is made. No extra clients
were launched. Existing delayed Donate/FreeSpin GUI wait warnings were observed
at startup, with both GUIs subsequently available.

Official API reference checked3 November2026:
[MarketplaceService.ProcessReceipt](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService#ProcessReceipt).
The zero-value finding comes from the inspected native test receipt, not from
assuming the amount in a purchase-finished UI notification.


Related: [[CURRENT STATE]], [[KNOWN ISSUES]].


## Final mode observation

During final bookkeeping Studio returned externally to Edit. No extra Play/Stop was issued by the agent after that observation. All four fixed Edit sources still matched disk and compiled. The43,507 simulated total is the last verified running-session value, not a claim of persistence after Stop; the preserved controlled-restart snapshot remains under exports/qa/backups/donation-zero-fix-session.json.
