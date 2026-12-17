---
type: test
scope: project
project: Fight a Pet
status: needs-review
created: 2026-10-17
updated: 2026-10-17
tags: [roblox, testing, riding]
---
# Riding audit — runtime results, visual pass incomplete

Goal remains active. All 164 species / 492 Normal, Gold and Diamond variants passed the current numerical mounted-rig audit. 8554 verification checks passed. The shared Fish-family correction was re-tested across 36 species / 108 variants after the original full pass. R6 re-rides cover 46 changed species / 138 variants with 691 fixture checks passing. Nine real client regressions verify late bones, replacement bones, late clip-family metadata, late authored profile, and skeleton streaming out/back in.

This is not complete visual acceptance: only 21 final species photo groups are usable for all-three review; 143 remain. Each group contains Diamond left, Gold center, Normal right. The earlier 47 native before photos and four paused after photos remain preserved in [[01 - Game Projects/Fight a Pet/Ride Audit 2026-10-16]]. The current capture set also contains rejected images: ARCHAEOPTERYX mesh missing, Normal Amphiptere rider hidden by wing, Gold Bat flare obscuring contact, and indices 25–28 gray materials. These are excluded from verified photo coverage and must be recaptured, with a second angle or muted FX where needed. Photos marked 'POSE REVIEW' mute emitters/trails/beams only in the temporary test client; production mutation effects are unchanged.

## Confirmed corrections

- PetAnimator rebuilds the generic skeleton when bones or clips arrive/leave, reads late authored-profile metadata, and reports ready only with populated bones. The prior initial idle sample had 56/72 runs with zero bone motion despite ready=true. The current pass uses no gallery rewatch workaround.
- MountConfig contains 14 species-specific visual saddle corrections: Albatross, Amphiptere, Anglerfish, Blobfish, Boxfish, Butterflyfish, Aardvark, Bear, Bull, Bunyip, Ankylosaurus, Bat, Boston Terrier, Bunny. Bear, Bull, Blobfish and Boston Terrier were tuned again after colored-rider re-rides; Bunny moved behind the neck; Ankylosaurus raised onto the armor. Bat was centered behind the shoulders. Albatross moved from head to body, Amphiptere from the front curl to the rear body, and Butterflyfish from past the tail to the body. Some contact views are occluded and remain on the photo queue.
- MountGeometry now uses joint3 for generic Fish body placement. The prior joint7 was a tail joint: ten species had saddles beyond horizontal bounds, and four also below vertical bounds. Fish without a species override use bounded central X/Z and normalized back Y=.35. This fixes the demonstrated tail/under-body placement; the default height still needs per-species visual approval. Authored MountPoints retain priority. Known Anglerfish/Blobfish/Boxfish/Butterflyfish overrides remain intact.
- No pet statistics, saved profile schema, Garden pet geometry or mutation effects were changed. Changes are confined to src/MountConfig.luau, src/MountGeometry.luau and src/PetAnimator.luau.

## Verification and limits

The actual production MountManager Equip/Step/RiderAnimation and client PetAnimator ran with standard R15 NPC riders and session-only R6 actors. Each R15 variant was sampled at initial idle, actual Guardian movement, and stopped idle. Checks include loaded playing rider clip, rigid attachment error, PlatformStand, state transitions, changing bone transforms, actual displacement, bounds, mutation consistency and current persisted saddle data. Peak attachment error across walking samples: 0.000061510 studs; minimum sampled walking speed: 26.9919 studs/s. All 492 walking samples reported Procedural mode; this does not establish imported clip permissions or polished animation quality.

The R6 fixture checks actual looping Action4 ride playback, movement and attachment contact, proportional placement, and state restoration for every corrected saddle and Fish species. It passed 691 checks across 138 re-rides. UI clicks, real concurrent players, phone/gamepad and full progression were not re-tested by this audit. The saved generated place was inspected for source equality, not launched as a separate fresh-file acceptance run.

Source/build: all 71 production Studio sources match build/scripts.json and the separate build/fightApet-current.rbxl (16,020 instances). Normal ServerMain is enabled, audit fixtures removed, and Studio is in Edit. No publishing or root-place overwrite. Normal player profile loads/saves were disabled during tests. Temporary hot-patch modules, NPCs, remotes, review camera and streaming focus disappeared when Play stopped.

## Current blocker and resume

Windows was observed locked. Computer Use guidance requires stopping desktop actions and asking the user to unlock; no further desktop actions followed. A text request to unlock is pending. Studio numerical work was completed independently. Direct PBR-map preload also failed for all 711 attempted map IDs, while mesh-branch preload reported success; the cause is not established and should not be described as a confirmed production texture-permission defect. Compare actual native rendering after unlocking before changing appearance assets.

Resume after unlock: list Studio connections fresh; use tests/ride_audit.server.luau and ride_audit.client.luau with normal ServerMain temporarily disabled. The fixtures now anchor waiting NPCs, focus streaming on the gallery, warm mesh branches and adapt the camera to viewport width. Use the saved tools/ride_audit_batch.mjs as orchestration reference, correcting its saved store values for the new Studio/session. Run case(index), capture only after visible materials/mesh readiness, review all three mutations, fix any confirmed inconsistency live, persist tuning in MountConfig and re-ride/recapture the same species. Do not reuse stale actors/window IDs. Continue photos at index 25, plus retakes/alternate views for 1, 7, 13. Final photo coverage and default Fish height approval remain required before completing the goal.

## Versioned evidence

[[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/numeric-results.json|All 492 current R15 variant results]], [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/verification.json|Verification and coverage manifest]], [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/r6-final-results.json|138 R6 re-rides]], [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/replication-results.json|Nine replication regressions]], [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/source-parity-final.json|71-source parity]], [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/visual-review.json|Visual review/retake ledger]]. Reproducible fixtures/verifiers are in the game workspace tests/ and tools/ folders. The Fish default height is implemented and mechanically checked, visually unapproved.

![[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/verified-contact-01.jpg]]

![[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/verified-contact-02.jpg]]

![[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/verified-contact-03.jpg]]

![[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/verified-contact-04.jpg]]

![[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/verified-contact-05.jpg]]

![[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/verified-contact-06.jpg]]

| Index | Species | Final all-three photo |
| --- | --- | --- |
| 1 | ARCHAEOPTERYX | Pending capture / retake |
| 2 | ARGENTAVIS | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/002-walk.jpg|Open]] |
| 3 | AZHDARCHID | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/003-walk.jpg|Open]] |
| 4 | Aardvark | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/004-walk.jpg|Open]] |
| 5 | Akita | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/005-walk.jpg|Open]] |
| 6 | Albatross | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/006-walk.jpg|Open]] |
| 7 | Amphiptere | Pending capture / retake |
| 8 | Anglerfish | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/008-walk.jpg|Open]] |
| 9 | Ankylosaurus | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/009-walk.jpg|Open]] |
| 10 | Anteater | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/010-walk.jpg|Open]] |
| 11 | Australian Cattle Dog | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/011-walk.jpg|Open]] |
| 12 | Badger | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/012-walk.jpg|Open]] |
| 13 | Bat | Pending capture / retake |
| 14 | Bear | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/014-walk.jpg|Open]] |
| 15 | BichonFrise | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/015-walk.jpg|Open]] |
| 16 | Binturong | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/016-walk.jpg|Open]] |
| 17 | Blobfish | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/017-walk.jpg|Open]] |
| 18 | Boston Terrier | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/018-walk.jpg|Open]] |
| 19 | Boxfish | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/019-walk.jpg|Open]] |
| 20 | Brachiosaurus | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/020-walk.jpg|Open]] |
| 21 | Bull | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/021-walk.jpg|Open]] |
| 22 | Bunny | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/022-walk.jpg|Open]] |
| 23 | Bunyip | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/023-walk.jpg|Open]] |
| 24 | Butterflyfish | [[01 - Game Projects/Fight a Pet/Attachments/Ride Audit 2026-10-16/Snapshots/2026-10-17-003740/024-walk.jpg|Open]] |
| 25 | CALADRIUS | Pending capture / retake |
| 26 | CERBERUS | Pending capture / retake |
| 27 | CHIREMA | Pending capture / retake |
| 28 | CLASSICDRAGON | Pending capture / retake |
| 29 | COCKATRICE | Pending capture / retake |
| 30 | Capybara | Pending capture / retake |
| 31 | Caracal | Pending capture / retake |
| 32 | Cassowary | Pending capture / retake |
| 33 | Cat | Pending capture / retake |
| 34 | Cavalier King Charles Spaniel | Pending capture / retake |
| 35 | Chicken | Pending capture / retake |
| 36 | ChowChow | Pending capture / retake |
| 37 | Chupacabra | Pending capture / retake |
| 38 | Cobra | Pending capture / retake |
| 39 | CoralGoby | Pending capture / retake |
| 40 | Cow | Pending capture / retake |
| 41 | Crab | Pending capture / retake |
| 42 | Crocodile | Pending capture / retake |
| 43 | Cuttlefish | Pending capture / retake |
| 44 | DIMETRODON | Pending capture / retake |
| 45 | Dingo | Pending capture / retake |
| 46 | Dullahan | Pending capture / retake |
| 47 | DumboOctopus | Pending capture / retake |
| 48 | Elephant | Pending capture / retake |
| 49 | Emu | Pending capture / retake |
| 50 | English Bulldog | Pending capture / retake |
| 51 | FangtoothFish | Pending capture / retake |
| 52 | Fenrir | Pending capture / retake |
| 53 | Fossa | Pending capture / retake |
| 54 | Frog | Pending capture / retake |
| 55 | GARGOYLE_BAT | Pending capture / retake |
| 56 | GARUDA | Pending capture / retake |
| 57 | GRIFFIN | Pending capture / retake |
| 58 | Gallimimus | Pending capture / retake |
| 59 | GiantIsopod | Pending capture / retake |
| 60 | Giraffee | Pending capture / retake |
| 61 | Goat | Pending capture / retake |
| 62 | GoblinShark | Pending capture / retake |
| 63 | GoldenRetriver | Pending capture / retake |
| 64 | Goldfish | Pending capture / retake |
| 65 | Gorilla | Pending capture / retake |
| 66 | Great Dane | Pending capture / retake |
| 67 | GuiennaPig | Pending capture / retake |
| 68 | HARPY | Pending capture / retake |
| 69 | HYDRA | Pending capture / retake |
| 70 | Hamster | Pending capture / retake |
| 71 | HoneyBadger | Pending capture / retake |
| 72 | Horse | Pending capture / retake |
| 73 | Hyena | Pending capture / retake |
| 74 | Jackal | Pending capture / retake |
| 75 | Jackalope | Pending capture / retake |
| 76 | Jellyfish | Pending capture / retake |
| 77 | KRAKEN | Pending capture / retake |
| 78 | Kangaroo | Pending capture / retake |
| 79 | Kappa | Pending capture / retake |
| 80 | Kitsune | Pending capture / retake |
| 81 | Koala | Pending capture / retake |
| 82 | Kookaburra | Pending capture / retake |
| 83 | LEVIATHAN | Pending capture / retake |
| 84 | LeafySeaDragon | Pending capture / retake |
| 85 | Lindworm | Pending capture / retake |
| 86 | Lion | Pending capture / retake |
| 87 | Lionfish | Pending capture / retake |
| 88 | Lizard | Pending capture / retake |
| 89 | Llama | Pending capture / retake |
| 90 | MANTICORE | Pending capture / retake |
| 91 | MEGALODON | Pending capture / retake |
| 92 | MICRORAPTOR | Pending capture / retake |
| 93 | MINOTAUR | Pending capture / retake |
| 94 | MOTHMAN | Pending capture / retake |
| 95 | Maltese | Pending capture / retake |
| 96 | Mamoth | Pending capture / retake |
| 97 | Mandarinfish | Pending capture / retake |
| 98 | MantisShrimp | Pending capture / retake |
| 99 | Moorish idol | Pending capture / retake |
| 100 | Mosasaurus | Pending capture / retake |
| 101 | Muscovy Duck | Pending capture / retake |
| 102 | Nautilus | Pending capture / retake |
| 103 | Ostrich | Pending capture / retake |
| 104 | Owl | Pending capture / retake |
| 105 | PEGASUS | Pending capture / retake |
| 106 | PLESIOSAUR | Pending capture / retake |
| 107 | PREHISTORIC_DRAGONFLY | Pending capture / retake |
| 108 | PREHISTORIC_MOTH | Pending capture / retake |
| 109 | PTERANODON | Pending capture / retake |
| 110 | PTERODACTYL | Pending capture / retake |
| 111 | Papillon | Pending capture / retake |
| 112 | Parrot | Pending capture / retake |
| 113 | Pigeon | Pending capture / retake |
| 114 | Polar Bear | Pending capture / retake |
| 115 | Pony | Pending capture / retake |
| 116 | QILIN | Pending capture / retake |
| 117 | QUETZALCOATLUS | Pending capture / retake |
| 118 | Quokka | Pending capture / retake |
| 119 | ROC | Pending capture / retake |
| 120 | Raiju | Pending capture / retake |
| 121 | Regal | Pending capture / retake |
| 122 | SABER_TOOTHED_TIGER | Pending capture / retake |
| 123 | SIMURGH | Pending capture / retake |
| 124 | SPHINX | Pending capture / retake |
| 125 | STEGOSAURUS | Pending capture / retake |
| 126 | STYMPHALIANBIRD | Pending capture / retake |
| 127 | Seahorse | Pending capture / retake |
| 128 | Seal | Pending capture / retake |
| 129 | SecretaryBird | Pending capture / retake |
| 130 | Serval | Pending capture / retake |
| 131 | Shark | Pending capture / retake |
| 132 | Shoebill | Pending capture / retake |
| 133 | Snail | Pending capture / retake |
| 134 | Snake | Pending capture / retake |
| 135 | Spinosaurus | Pending capture / retake |
| 136 | Surgeonfish | Pending capture / retake |
| 137 | Swordfish | Pending capture / retake |
| 138 | T-Rex | Pending capture / retake |
| 139 | THUNDERBIRD | Pending capture / retake |
| 140 | Tanuki | Pending capture / retake |
| 141 | Tiger | Pending capture / retake |
| 142 | Triceratops | Pending capture / retake |
| 143 | TripleCobra | Pending capture / retake |
| 144 | Turtle | Pending capture / retake |
| 145 | Unicorn | Pending capture / retake |
| 146 | Velicoraptor | Pending capture / retake |
| 147 | WINGED_IMP | Pending capture / retake |
| 148 | WYVERN | Pending capture / retake |
| 149 | Whale | Pending capture / retake |
| 150 | Wolf | Pending capture / retake |
| 151 | Wrasse | Pending capture / retake |
| 152 | YI_QI | Pending capture / retake |
| 153 | Yak | Pending capture / retake |
| 154 | Zebra | Pending capture / retake |
| 155 | archerfish | Pending capture / retake |
| 156 | barracuda | Pending capture / retake |
| 157 | cowfish | Pending capture / retake |
| 158 | hawkfish | Pending capture / retake |
| 159 | pufferfish | Pending capture / retake |
| 160 | sailfish | Pending capture / retake |
| 161 | stingray | Pending capture / retake |
| 162 | trumpet | Pending capture / retake |
| 163 | tuna | Pending capture / retake |
| 164 | wobbegong | Pending capture / retake |

Context consulted: AI Instructions; latest entries in Home, Master Index, Development Log, Fight a Pet Project Overview, Current Development State, Pet Riding and Combat, Known Issues and Bugs and Development Roadmap; prior riding audit and current mount/geometry/animation/model/test/build sources. Computer Use SKILL.md and guidance were consulted for native observation. Raw Sources and dated history remain unchanged.
