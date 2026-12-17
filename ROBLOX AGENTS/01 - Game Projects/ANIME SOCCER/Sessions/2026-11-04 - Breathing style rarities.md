# Breathing/style rarities — 4 November 2026

User confirmed sword crates now use item reveal presentation and wants to reuse
the old roll animation for breathing/styles. The requested first step is assigning
rarity to every current style. These assignments are prototype catalog/design
data; style roll purchase costs, odds, duplicate handling and reward integration
remain a subsequent step.

| Rarity | Styles |
| --- | --- |
| Common | Fire, Water |
| Uncommon | Beast, Thunder |
| Rare | Mist, Insect, Butter |
| Epic | Lightning, Ice, Blood, Sickles |
| Legendary | Moon Style V1, Sound, Shockwave |
| Mythic | Moon Style V2 |

All15 StyleCatalog entries now have Rarity. The catalog exposes RarityOrder and
Rarities with the same six tier names/colors as swords. Rarity is cosmetic and
does not grant soccer strength. Existing Fire/Water free starter flags, paid
prices, VFX paths/colors/scales/facing corrections and dash fallbacks remain.

Existing Backpack and Shop style rows show a tier-colored description. Free
starters show COMMON • FREE. No additional menu or reward remote was created.
The newer live native MenuController was inspected/exported and merged directly;
the older local variant was not installed. NPC/Donate/Get/Active integration and
other newer live behavior remain in that baseline.

## Authoring and verification

- Canonical prototype assignment: assets/catalog/style-rarities.json.
- tools/build_style_catalog.py reads it and emits styles.json/StyleCatalog.luau.
  Its stale Beast row was corrected to the existing1500 paid value, so generation
  preserves the live two-starter catalog instead of restoring an old free Beast.
- Private deep comparison removed only the new rarity metadata and proved all
  previous catalog data equal. All15 styles have one known tier; tier colors match
  sword rarity colors. Counts2/2/3/4/3/1.
- Two installed sources exactly read back;30 native description labels updated.
- All108 project sources compiled. Existing GUI native preview reviewed in Edit;
  one label from each of six tiers reported TextFits=true at the native dimensions.
- Preview was a disposable clone and was destroyed. Its action captions remained
  unbound because no menu controller/player was injected; the screenshot validates
  rarity descriptions only, not purchase/equip or native button behavior.
- Backup: ServerStorage.BladeStrikersArchive.BeforeStyleRarities20261104.
- No Play/Stop, player grant, currency/ownership mutation, cloud/profile API call,
  production-store access or publication. Studio remains Edit. Existing cloud test
  namespace and source routing were not changed.

Actual source snapshots, guarded installer, validation and native preview results
are in exports/qa/style-rarities. No roll probability or style reward behavior is
implied by a rarity label. New style slash textures still require their existing
per-style facing review; this metadata change is not such approval.
