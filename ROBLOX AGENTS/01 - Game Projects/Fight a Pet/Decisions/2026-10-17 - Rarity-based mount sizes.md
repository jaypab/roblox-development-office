---
type: decision
scope: project
project: "Fight a Pet"
status: verified-locally
date: 2026-10-17
---

# Rarity-based mount sizes

Rarity-based riding sizes â€” 2026-10-17

Implemented the user's exact mapping in MountConfig.MountScaleByRarity:

| Rarity | Longest dimension / rider body height |
| --- | --- |
| Common, Uncommon | 2x |
| Rare | 2.5x |
| Epic, Legendary | 3x |
| Mythic, Ancient, Divine | 3.5x |
| Void, Celestial | 4x |

MountManager passes the saved pet rarity into MountGeometry.Fit. Normal, Gold and Diamond share their rarity's multiplier. Saved rarity takes precedence over later species catalog changes. Missing/unknown rarity falls back to Common (2x). Existing proportional seat overrides, effect scaling, bounds-based camera clearance and combat geometry continue to derive from the fitted size. Garden pets are unaffected.

Actual isolated Studio verification: tests/rarity_mount_size.server.luau passed 1108 checks: 984 catalog fits (164 species x 3 mutations x 2 avatar rigs), 60 actual equips (10 rarities x 3 mutations x R6/R15), expected camera clearance, template preservation and saved rarity precedence. tests/rarity-mount-size-results.json records the result; tests/rarity-mount-size-final-parity.json records deployed sources and cleanup. Test used NPC actors and did not load/save player profiles. Initial anchored test actor caused a test-fixture NetworkOwnership error; corrected by unanchoring the actor before Equip, then reran the complete suite successfully.

Three production sources changed: MountConfig, MountGeometry, MountManager. Existing mount_scaling and mount_r6 test expectations updated. Separate build refreshed. Temporary test script removed, ServerMain restored, Studio Edit; no publication or root-place overwrite. Original sources retained in build/rarity-mount-size-source-backup.json.

The broader visual riding audit remains paused and incomplete. Earlier uniform-3.5x evidence must not be claimed as visual verification of the new sizes. RIDE_AUDIT_RESUME.md now records the superseding size requirement.
