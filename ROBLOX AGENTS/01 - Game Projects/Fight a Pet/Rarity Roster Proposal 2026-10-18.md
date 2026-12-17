---
type: proposal
project: "Fight a Pet"
status: approved-implemented
date: 2026-10-18
---

# Rarity roster proposal — 101 species

User requests removing the 33 riding exclusion candidates from Pet Index and hatching, while retaining them as mobs/bosses. User explicitly requests suggestions first and agreement before implementation. No production sources changed.

Counts are species counts, not hatch probabilities. Three mutations give 303 proposed index entries. All proposed species are existing riding keepers; new rarity sizes still require re-testing.

| Rarity | Count | Proposed species |
| --- | ---: | --- |
| Common | 20 | Australian Cattle Dog, Boston Terrier, Bunny, Capybara, Cat, Chicken, Cow, English Bulldog, Frog, Goat, GoldenRetriver, GuiennaPig, Muscovy Duck, Pigeon, Pony, Quokka, Snail, Akita, Great Dane, Turtle |
| Uncommon | 20 | Aardvark, Anteater, Badger, Binturong, Caracal, Dingo, Fossa, HoneyBadger, Jackal, Jackalope, Koala, Kookaburra, Lizard, Llama, Parrot, Crab, Cuttlefish, DumboOctopus, Nautilus, stingray |
| Rare | 15 | Bear, Bull, Crocodile, Elephant, Giraffee, Gorilla, Horse, Hyena, Kangaroo, Lion, Polar Bear, Serval, Tiger, Wolf, Zebra |
| Epic | 15 | Bunyip, COCKATRICE, Kappa, Kitsune, Albatross, Cassowary, Emu, Ostrich, SecretaryBird, Shoebill, Shark, GoblinShark, Swordfish, Whale, Yak |
| Legendary | 10 | Gallimimus, Velicoraptor, Ankylosaurus, Triceratops, Brachiosaurus, Mamoth, SABER_TOOTHED_TIGER, PTERANODON, PTERODACTYL, YI_QI |
| Mythic | 5 | GRIFFIN, CHIREMA, CERBERUS, MANTICORE, Lindworm |
| Ancient | 5 | T-Rex, Spinosaurus, Mosasaurus, PLESIOSAUR, MEGALODON |
| Divine | 5 | PEGASUS, QILIN, Unicorn, SPHINX, Raiju |
| Void | 3 | Fenrir, KRAKEN, Chupacabra |
| Celestial | 3 | CLASSICDRAGON, WYVERN, Amphiptere |

## Additional keepers proposed as reserves

AZHDARCHID, Anglerfish, BichonFrise, Blobfish, Boxfish, Cavalier King Charles Spaniel, ChowChow, CoralGoby, FangtoothFish, GiantIsopod, Jellyfish, Maltese, Mandarinfish, MantisShrimp, PREHISTORIC_DRAGONFLY, PREHISTORIC_MOTH, Papillon, QUETZALCOATLUS, Seal, Snake, Surgeonfish, Wrasse, archerfish, barracuda, cowfish, hawkfish, pufferfish, trumpet, tuna, wobbegong

These 30 are not rejected riding assets. Recommend reserving them outside the initial 101-species hatch/index roster; preserve models and dungeon availability.

## Riding exclusions retained for enemies

Goldfish, Hamster, Bat, Butterflyfish, LeafySeaDragon, Lionfish, Moorish idol, Owl, Regal, Seahorse, Tanuki, sailfish, Cobra, TripleCobra, GARUDA, HARPY, MINOTAUR, ROC, SIMURGH, STYMPHALIANBIRD, THUNDERBIRD, WINGED_IMP, ARCHAEOPTERYX, ARGENTAVIS, DIMETRODON, MICRORAPTOR, STEGOSAURUS, HYDRA, LEVIATHAN, CALADRIUS, Dullahan, GARGOYLE_BAT, MOTHMAN

## Implementation review after agreement

- Separate the ownership/hatch/index roster from the complete dungeon model catalog. Current dictionary inserts every species into both pools; changing rarity classification alone does not exclude pets.
- Preserve existing owned pets and saved discoveries; review legacy equip, index bonus, reward and mutation behavior without destructive save migration.
- Keep dungeon eligibility for all 164 models; do not remove assets.
- Re-test changed rarity sizes across Normal/Gold/Diamond.
- Existing models only; reclassification does not create new themed skins.
- Prior riding acceptance used the old rarity sizes; changed rarities require new Normal/Gold/Diamond ride verification.
- PEGASUS, CLASSICDRAGON, WYVERN, MANTICORE and COCKATRICE have documented wing visibility caveats; Lindworm has a borderline low saddle.
- 30 additional keepers are proposed as reserves outside the 101-species hatch/index roster, not additional rejected riding assets.
- Hatch probabilities are separate from species counts and are not changed by this proposal.

## Evidence

Validated 106 unique species against current 164-row riding review ledger: all 101 are keepers, all requested tier counts match, 30 additional keepers and 33 exclusions remain. Reviewed current RarityConfig, PetDictionaryBuilder, PetIndexConfig, HatchService and MountConfig. No runtime changes or new Studio tests performed.

Vault context read: AI Instructions; Home; Master Index; Development Log; Fight a Pet Project Overview, Current Development State, Technical Decisions, Known Issues and Bugs, Development Roadmap, Egg Rarity and Rewards, Pet Riding and Combat, and Riding Suitability Summary 2026-10-18. Historical baseline notes are superseded where current source and final riding audit differ.

## Amendment — Common reduced to 20

User reduced Common from 25 to 20; all other tier counts unchanged. Proposed reserves added: BichonFrise, Cavalier King Charles Spaniel, ChowChow, Maltese, Papillon. The original 106-species proposal is superseded. Revised total: 101 species / 303 mutation entries, 30 suitable reserves, 33 riding exclusions retained for enemies. Final roster selection still awaits user agreement. No production changes.

## Approved and implemented — 2026-10-18

User confirmed "yes approve and proceed" after reducing Common to20. The revised 101-species /303-entry proposal above is approved and implemented locally. Earlier awaiting-agreement statements are historical. See [[Rarity Roster Implementation 2026-10-18]] for 3,800 passing runtime/parity checks, source/build evidence, legacy pet and reward preservation, limits and screenshot. No publishing or player DataStore writes.
