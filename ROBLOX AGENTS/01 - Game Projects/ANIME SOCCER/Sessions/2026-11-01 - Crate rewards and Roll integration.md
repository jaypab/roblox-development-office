# Crate rewards and Roll integration

# Crate rewards and Roll integration — 1 November 2026

CRATES opens the imported crate-art shop with five prototype tiers: Training 250,
Elemental 750, Elite 1,500, Royal 3,000 and Mythic 6,000 coins. Config remains in
CommerceCatalog/assets/catalog/commerce.json. Values and odds are development
defaults, not final economy balance. The odds drawer lists all six rarity totals,
eligible swords and individual percentages rounded to six decimals. Swords in a
selected rarity are equally likely. Higher tiers improve chances, not guaranteed
same-name rarity. No Robux or purchasable currency is introduced.

The server validates profile readiness, official match participation, crate ID,
sequence, funds and capacity. Its own Random selects a 1–10,000 rarity ticket and
an item sample. Price, candidate pools and reward do not come from client fields.
The profile deducts coins, adds one sword copy and commits its receipt without
yielding. A repeated transaction returns the original result before any random
draw or mutation. Stale/future/mismatched requests are rejected. Sale and crate
transactions share one monotonically increasing sequence and bounded receipts.
Copy-cap rejection does not charge. Existing injected save/retry/session locks
retain in-memory outcomes; no actual DataStore/reconnect proof is claimed.

Dedicated CrateResult replies drive the adapted imported Roll. It preserves the
reel, pointers, gradients, easing, sounds and popup, replacing demo cash/gift
selection with server sword IDs. Fifty text cards are cosmetic; there is one static
winning model preview. Skip only shortens presentation. Inventory already owns
the reward. Cosmetic presentation errors leave the reward intact and clear blur.
UI request timeout keeps the pending sequence so the same crate can safely retry.
Opening a crate modal blocks gameplay actions and releases Shift Lock's cursor.
The copied shop hides old demo Robux/gifting/multi-buy controls. Originals remain
in ServerStorage.BladeStrikersArchive; runtime copies have no embedded scripts.

Studio-memory profiles receive 10,000 temporary test coins, with server IsStudio,
nil-store and normal-session gates. Production starts at zero; isolated tests do
not receive developer grants. Existing Studio all-sword access stays enabled so
rolls demonstrate duplicate copies/sales. During the final input-fix restart,
the user's test swords/receipts were carried into the new memory session and the
test wallet replenished. This is not persistent saving or a public grant endpoint.

Validation: 307 deterministic crate checks cover every nonzero rarity boundary
and item slot, forged prices/winners, insufficient funds, copy cap, shared sale
sequences, replay and injected save failure/recovery. Existing 127 sales, 55 profile
and 15 reward checks pass. Six real-runtime dispatch checks reject future/unknown/
unaffordable requests and preserve a replay without paying/drawing again. Actual
UI purchases were observed for Training, Royal and Mythic; completed reveals match
receipt items. A controlled skipped Training reveal at sequence 6 awarded Iron
Spear, retained its extra copy, charged 250 and cleared blur. Native all-five-card
shop was visually inspected. Odds text/pools and actual drawer dimensions checked.
One TextFits reading was false at the exact automatic text bounds; typography is
part of the deferred GUI review, not claimed as a passed strict layout gate.

The user tested concurrently. Earlier hard-coded sequence/item QA assumptions
were invalidated by their extra purchases; actual receipt conservation and latest
reveal were checked instead. Do not label those initial inspectors as passed.
The user explicitly deferred Roll animation/GUI refinement until the whole-GUI
pass and wants current black-and-gold styling removed then. Functional receipt
agreement is verified; human visual approval of the animation is still deferred.

37 live sources compile; all 8 changed/new sources match disk. All 410 sword
emitters, 94 sword beams and 3,839 style VFX descendants remain. No map or imported
Workspace sword-pack edits were made by this phase. That reimport changed during
the user's work and is not claimed to retain its earlier count. No multiple local
clients, publishing, cloud-save completion or final mobile/gamepad proof.

Evidence: exports/qa/crate-integration-2026-11-01.json. Backups:
exports/qa/backups/pre-crate-integration-2026-11-01.json and
ServerStorage.BladeStrikersArchive.BeforeCrateIntegration20261101.
Spinner adapter is reproducible with tools/build_roll_adapter.py from the preserved
assets/ui/Roll/SpinnerOriginal.client.luau. tools/install_crate_assets.luau sets up
the script-free GUI copies and result remote without overwriting existing copies;
the legacy package installer includes it. Rojo/Lune/Selene/StyLua are unavailable
in this legacy workflow; no four-gate claim. Workspace is not a Git repository.

[[CURRENT STATE]] [[GAME DESIGN DOCUMENT]]
