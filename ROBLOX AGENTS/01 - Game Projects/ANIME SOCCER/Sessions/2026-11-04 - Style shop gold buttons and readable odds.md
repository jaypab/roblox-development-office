# Style shop readability refinement — 4 November 2026

User reported cropped card parts, inconsistent purchase buttons, missing readable
odds and an unwanted dark full-screen backdrop. Refined the existing Style Master
card menu, preserving imported artwork and all reward/price/server logic.

- Five complete cards now fit in one row with14px approximate gaps at the native
  desktop view. Removed horizontal overflow and inherited aspect/layout constraints
  that conflicted with the explicit card/button geometry.
- All five buttons clone the imported gold Energy purchase button and display
  ROLL1 plus the existing coin cost. Kept original crate pictures, inspect and close.
  Icon sizing is bounded to the card, and button label/options anchors are explicit.
- Removed full-screen Frame dim overlay. The actual blue shop shell remains.
- Replaced the concatenated odds paragraph with six tinted rarity headers and15
  icon/name/rarity/percentage rows. Headers show the crate's tier percentage; styles
  show equal-within-tier percentages to six decimals. Automatic vertical canvas,
  scrollbar and row gaps keep everything reachable. Inspect opens correct odds.
- The original bug was a literal backslash-n separator in the controller, so the
  intended lines did not break. Structured rows remove this failure path.

## Verification

Native desktop Play reviewed: all five matching gold IDs, purchase buttons within
cards and cost text fits. Native Ocean inspect shows Common65%, Fire32.500000%,
Mythic0.01%, MoonV1 0.005000%; all checked odds labels TextFits and scroll canvas
height934px. Final icon/button/cost bounds audit is in the evidence export. No
purchase clicked in this refinement; observed user wallet74,499 preserved. Reward
system tests from STYLE-ROLL-REWARDS.md were not repeated because no economy rules
changed. Latest project compile count115 includes unrelated concurrent additions.

An early native review caught inherited Options UIListLayout and anchors moving
buttons; corrected on disk and StarterGui before final review. Initial API Get()
probe from MCP had a separate require cache, so it returned nil; real native Shop
button succeeded. Early captures before image loading were not treated as missing
asset failures. Final images were preloaded for inspection.

Backup: BladeStrikersArchive.BeforeStyleShopRefinement20261104. Exact live
StyleCrates source was captured and compared before targeted editing. JSON data:
assets/ui/Frontend/StyleShopRefinement.json; native adapter tools/refine_style_shop.luau.
Existing UI artwork is the rendering ground truth. No new image upload, production
store operation, reward grant or publication. One-client only; mobile/gamepad
validation remains deferred. Current Studio Play left for visual review.
