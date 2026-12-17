# Larger style cards and fitted chance preview — 4 November 2026

User preferred the earlier large crate artwork and explicitly accepted vertical
scrolling. Supersedes the five-small-cards single-row choice in
STYLE-SHOP-REFINEMENT.md. Three large cards form the first row; the remaining two
are reachable below. Grid height is capped at98% of the visible scroll area so a
whole card, including its gold purchase button, can be seen at once. The responsive
cell height recalculates when the scroll viewport changes. All previous structured
rarity/style odds and removed full-screen dim stay intact.

The screenshot's ill-fitting chance thumbnail came from the imported Roller
Vector using2.5×parent-height and an unusual anchor, inside an oversized grid.
The Roller is preserved but hidden. Each card now has a separate bounded preview
frame, an image using Fit and a percentage label below it with a clear gap. The
existing MoonV2 icon/probability sample is retained; it is one example reward's
individual chance, not the full Mythic tier total. Full odds remain behind Inspect.

Native one-client review: five preview images loaded, five percentage labels fit,
and image/label overlap checks pass. Vertical scrolling changed CanvasPosition and
reached the second row. Final cells approximately302×363 at1668×753 desktop;
previous cramped row used180px-wide cards. Final audit confirms each card height
fits the scroll viewport. An initial taller464px candidate was capped after review.
No rewards, prices, odds, profiles or server authorization code changed.

Sources/spec: src/Client/StyleCrates.luau,
assets/ui/Frontend/StyleShopLargeCards.json, tools/large_style_cards.luau.
Original menu/source archived under BeforeLargeStyleCards20261104. Exact live source
guarded before both presentation edits. Current controller compiled/readback.
Evidence exports/qa/style-large-cards. Studio Play left with shop open for review.
No multi-client or mobile/gamepad verification claim; no publication.
