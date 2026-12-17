# Blade Strikers — native sword smoke repair

## Native sword smoke repaired in runtime copies — 1 November 2026

The actual client fails to load texture 14390491754 on four Smoke emitters: two in Candy Cane Scythe and two in Garden Scythe. Both use 4×4 flipbooks. Loaded same-pack Smoke sibling 12915044353 is now substituted only in equipped copies through SwordVisualConfig and PlayerService. BSOriginalTexture records provenance. All source templates, imports, archives and VFX remain untouched; their original unavailable references remain for provenance and can still warn if rendered directly.

3,064 fresh-loader Edit checks pass across all 48 swords: exactly four replacements, original 410 emitters/94 beams retained, emission/color/alpha/flipbook/lifetime/orientation preserved, and other 46 swords unaffected. Smoke-only copies reviewed at .15/.45/.7 seconds; close later-phase captures show white Garden smoke and colored Candy Cane smoke. Temporary stage removed, camera restored, lighting unchanged. The production Actors instance equipped isolated copies of both scythes without modifying the player; each produced two replacements. All four repaired emitters then preloaded Success in the actual client. Fixtures removed. Forty-two sources compile and two changed/new sources match live; VFX remains 3,839.

Studio switched between Edit and Play during checks; mode-rejected calls made no changes and were retried when available. An older carry was not restored over new user interactions. One-client Play is running. No cloud or publish claim. Initial raw bridge preloads incorrectly reported the known Mist replacement unavailable; actual LocalScript instance preloads succeeded for the native sibling and Mist texture and are the authoritative evidence. See docs/SWORD-SMOKE-REPAIR.md, exports/qa/sword-smoke-repair-2026-11-01.json and sword-smoke-final-sources-2026-11-01.json. Backup: Archive.BeforeSwordSmokeRepair20261101. Other milestones remain open.

[[CURRENT STATE]]
[[GAME DESIGN DOCUMENT]]
