# Style Master rolls and saved copies — 4 November 2026

## Current user-approved direction

Style Master NPC opens the imported **CrateShop / Skin Crates card menu** shown
by the user. That is the crate menu the user meant; the physical sword crates do
not select between swords and styles. Their original sword-only E/reveal and R/odds
flow was restored after correcting the initial misunderstanding.

The STYLE CRATES shop reuses the original Luxury, Enchanted, Ocean, Energy and
Silver card artwork, coin purchase button and inspect button. All five existing
CommerceCatalog crate price/weight definitions are used: Training250, Elemental750,
Elite1500, Royal3000, Mythic6000. No new roll price or probability table. Buy5/gift
controls are hidden; each purchase rolls one style. The inspect drawer names every
style with its actual individual probability, equally split within the rarity.
Fire and Water are in Common, so starter duplicates can roll. Existing free-spin
reward conversion policy remains separate from these purchased style rolls.

Current user rarity table: Common Fire/Water; Uncommon Shockwave/Thunder; Rare
Mist/Insect/Butter; Epic Beast/Ice/Blood/Sickles; Legendary Sound/Lightning; Mythic
MoonV1/MoonV2. Both moons remain separately named. Rarity is cosmetic.

## Reward authority and storage

BuyStyleRoll passes the existing Style Master vendor-session/range/character
validation. Server selects style using existing crate weights, charges coins and
commits ownership/copy count and a StyleRoll transaction receipt before animation.
The client cannot provide the winning style. Retries replay the receipt without
charging or drawing again. Receipts remain bounded and share the commerce sequence
with existing purchases; cross-kind or different-crate replay is rejected.

Styles ownership remains a boolean map for existing equip/UI checks. New
StyleCopies holds positive counts. Existing owned styles migrate to one copy;
new purchased duplicate styles increment their saved count. Existing BuyStyle and
free-spin first unlocks initialize counts. Valid old profiles and receipts remain
readable; unknown valid style ownership is retained. Corrupt counts fail validation.
No autoequip, copy-sale feature or strength boost was added.

The style reel adapts the prior imported roll animation into its own presentation
module and GUI, leaving sword crate reveal/legacy fallback unchanged. Cards and
result use the exact15 integrated BladeStrikersAssets.GUI.StyleIcons IDs, style
names, rarity colors and confirmed copy counts. No new icon upload. Crate art on
the shop cards remains original. Source modules are disk-backed and native GUIs
are editable. Cloud Studio transport stays BladeStrikersQA_StudioDevelopment_v1.

## Actual verification

- 50,063 private checks pass across all50,000 tickets for all five crate definitions,
  including exact weight counts, odds totals, duplication, insufficient funds,
  invalid draws, sequence replay, caps, copy serialization and fake-store reload.
-55 existing profile foundation checks and4 session-race cases pass. The foundation
  check's stale three-starter expectation was corrected to the current Fire/Water
  policy. These are private checks, not real cloud/network proof.
-112 project sources compile. Ten initial and four correction source writes used
  exact baseline guards/readback, preserving concurrent physical-crate authorization
  and native menu changes. Originals archived under BeforeStyleRoll20261104 and
  BeforeStyleMasterCards20261104. Imported asset originals remain untouched.
- Native one-client E at Style Master opened the original card shop. Imported card
  icons and buttons loaded. Ocean/Training inspect showed all15 actual style odds.
  A native Roll1 click with200coins returned Not enough coins with no debit/receipt.
- Labeled VISUAL PREVIEW ONLY run displayed the integrated icons in motion and
  MoonV1 Mythic result with copies2. No reward request was sent by that preview.
  Its helper/timing override were removed and its local no-charge check passed.
  It is not evidence the player owns MoonV1. An earlier fast screenshot caught
  the initial/closed animation state; the later long preview showed the actual reel.
- During the session the real profile independently advanced FreeSpin4→5 (+50)
  and CommerceSequence1→2 (Training250, Thunder1). This was observed, not seeded or
  restored by QA. Uncached development-cloud read after Stop confirmed Thunder1,
  zero coins, exact StyleRoll receipt2 and a released session lock. This actual
  receipt is distinct from the MoonV1 visual-only preview. Live production store
  was not accessed. Final fresh-session reload evidence is in the QA export.

## Limits and corrections

The first UI adapter assumed every imported card had Buy5; Energy does not. That
failed before source changes, leaving an archived/restored physical GUI. Optional
controls were handled and installation completed. No imported originals replaced.
Earlier draft scripts prepare_style_roll.py/prepare_style_crate_controller.py are
superseded preparation history and must not be rerun over current integration.
Current disk runtime files and final-source snapshots are authoritative.

No real-player concurrency, mobile/gamepad, real Robux or publication claim.
No artificial player currency or ownership grant. Bots were not spawned. The user
may have been interacting concurrently; unrelated changes and observed real
rewards were preserved. No cloud save is claimed solely from a save dispatch.
