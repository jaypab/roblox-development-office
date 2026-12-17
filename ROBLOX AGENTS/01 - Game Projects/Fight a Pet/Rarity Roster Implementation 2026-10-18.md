---
type: verification
project: "Fight a Pet"
status: verified-local
date: 2026-10-18
---

# Approved rarity roster — implemented 2026-10-18

User approved the revised proposal with Common reduced to 20. Implemented targets: Common20, Uncommon20, Rare15, Epic15, Legendary10, Mythic5, Ancient5, Divine5, Void3, Celestial3. Total 101 species / 303 Normal-Gold-Diamond Index entries.

PetRosterConfig is the explicit ownership roster. PetDictionaryBuilder retains the complete 164-species registry, all model resolution, and DungeonSpawnPool, while populating HatchPool/HatchByRarity only for approved species. RarityConfig consumes HatchByRarity. The 33 riding exclusion candidates and 30 additional reserves cannot hatch or appear in Pet Index; they remain available as dungeon enemies at their eligible ranks. No models were deleted. Existing Gold/Diamond-only FIREPHOENIX orphan assets are preserved; this task does not add a missing Normal model.

Existing owned pets retain IDs, mutations, saved rarity, equip/model access, mutation crafting and selling. PetStatsConfig now uses saved rarity consistently for base HP/damage, matching mount size, UI and sell value after catalog reclassification. Existing discovered/claimed Index records are retained. Retired entries cannot be newly discovered or claimed; already earned valid retired bonuses remain permanent. The collection progress counter counts only the 303 active entries. Hatch rarity weights and luck behavior are unchanged; species counts are not probabilities.

## Verification

- tests/roster-restructure-server-results.json: 1,290 passing integration checks. Exact tier counts; 101 unique species; all 303 model/Index combinations; 63 enemy-only species hidden in all mutations; all dungeon species reachable as normal enemies and high-rank species reachable in boss pools; actual paid and banked hatches for each approved species; ten-hatch cost; failed-save rollback; old pets, stats, discoveries, bonuses and mutation crafting preserved.
- tests/roster-restructure-sizes-results.json: 2,428 passing checks. 606 fits and 606 actual equip cases cover all 101 species x three mutations x R6/R15, including size ratios, camera bounds, rider saddle attachments and template scale preservation. Saved rarity override still works.
- tests/roster-restructure-client-results.json: seven passing rendered UI checks; 303 cards, no Hydra or reserve Maltese, Celestial Amphiptere, denominator303 and preserved retired bonus.
- tests/roster-restructure-parity-results.json: 75 checks pass; all 73 production sources match Studio, no temporary test scripts, normal ServerMain/ClientMain enabled.
- python tests/verify_roster_restructure.py passes, independently checking approved membership against prior riding decisions, runtime coverage names, generated dictionary metadata, all 73 packaged/build sources and nonblank UI screenshot.
- build/fightApet-current.rbxl refreshed: 16,022 instances / 73 verified sources. Root fightApet.rbxl untouched. Studio restored to Edit. No publishing or player DataStore loads/writes.

## Scope and limits

The existing riding visual audit remains the art evidence; this task rechecks mount size/equip/attachment across new rarity assignments, not a new full movement-photo or attack-animation audit. Prior wing visibility caveats for Pegasus, Classic Dragon, Wyvern, Manticore and Cockatrice, and Lindworm's low saddle, remain documented. The UI screenshot uses a synthetic profile. Multiplayer/mobile/published verification is outside this local change.

Initial test harness failures were corrected: the pack already has two orphan Fire Phoenix mutations; and JSON object key order cannot prove rollback equality. Final tests compare recursive profile values and verify mutation completeness for all 164 Normal species. No production change was needed for those test assumptions.

## Changed implementation

src/PetRosterConfig.luau (new), PetDictionaryBuilder.luau, PetDictionary.luau, RarityConfig.luau, PetIndexConfig.luau, PetStatsConfig.luau; tools/package_sources.py. New isolated roster server/client/size tests, build verifier, results and screenshot. Current proposal JSON records approval and verification. No enemy assets or hatch animations changed.

## Vault context consulted

AI Instructions; Home; Master Index; Development Log; Fight a Pet Project Overview, Current Development State, Technical Decisions, Known Issues and Bugs, Development Roadmap, Egg Rarity and Rewards, Pet Riding and Combat, Riding Suitability Summary 2026-10-18 and Rarity Roster Proposal 2026-10-18. Older baseline claims are historical; current sources and the saved runtime results establish the state above.

Next step: user gameplay review of the approved roster. No unresolved implementation blocker.

[[Rarity Roster Proposal 2026-10-18]]

![[Attachments/Rarity Restructure 2026-10-18/roster-index-101.jpg]]
