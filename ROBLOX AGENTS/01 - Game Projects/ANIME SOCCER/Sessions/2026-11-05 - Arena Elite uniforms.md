# Arena Elite uniforms — 5 November 2026

User selected generated concept 3, Arena Elite, and authorized development.
Original authored garment artwork reproduces the red/royal-blue team colors,
gold V-neck and cuffs, crossed-blade/football crest, BLADE STRIKERS chest text,
dark shorts, team socks and dark cleats. Back number 10 is a fixed design detail,
not a claim of unique per-player shirt numbers. The concept render is a reference;
it was not cropped onto the avatar. `tools/build_arena_elite.py` builds four
585x559 RGBA classic clothing templates and an actual-panel proof sheet.
Official template references were downloaded from Roblox creator-docs.

## Installed implementation

- `src/Shared/ArenaUniformConfig.luau`: red/blue shirt and pants image slots.
  All four contain completed, approved Image asset IDs. Empty slots still restore
  original clothes rather than applying invisible/invalid clothing.
- `src/Server/ArenaUniform.luau`: temporary match shirt/pants selected from the
  server roster, hides covering classic/layered clothes, keeps exact original
  instances, restores in lobby, handles late appearance loading and destruction.
  Leaves skin colors, hair and non-clothing accessories intact.
- `PlayerService.RefreshCollision` routes real players and practice bots through
  the same roster-derived uniform update. Respawn/placement uses that path too.
- `PracticeBots.SetTeam` calls the same uniform module. Removes obsolete body
  tinting, preserves avatar skin and removes cloned source pants alongside shirts
  so a source player's active arena kit cannot duplicate the bot's clothes.

All four modules are installed and matched to disk. Newest live baselines were
compared before guarded writes; originals are under
ServerStorage.BladeStrikersArchive.ArenaEliteUniforms20261105 and
exports/qa/arena-elite/*-before.luau. No changes to MatchService, rewards, profile
storage, HUD or saved equipment.

## Actual verification and limits

All four candidate Luau sources compile through Studio loadstring. The exact
candidate uniform implementation passed 20 checks with private Instance fixtures
and a private config using placeholder image IDs: spectator preservation, red/blue
selection, repeated updates without duplication, team swap, late appearance,
exact original-instance restoration, layered clothes/graphics restoration,
skin/hair preservation, disabled-config restoration, independent respawn,
destroyed-character cleanup and repeated cleanup. No real profile was touched.
`tools/verify_arena_uniform.luau` contains the checks. This is behavior verification,
not multiplayer approval. Actual four R15 mannequins subsequently rendered the
uploaded red/blue kits in front/back views (arena-elite-front-back and
arena-elite-detail captures). BLADE STRIKERS, gold trim, numbers, shorts and
team socks visually reviewed. PreloadAsync on actual eight clothing instances
returned Success for all four distinct IDs, with no failures. Temporary mannequins
were removed before starting one-client Play.

The established project is not a Rojo scaffold and has no default.project.json;
Rojo/Lune/Selene/StyLua are absent on PATH and the skill LOCAL.md is missing.
No unrelated tool installation/configuration was performed. Studio compilation
and private fixture checks were used. All 149 non-archive Lua sources compiled
without failures after installation.

The first upload attempt was correctly refused because the asset directory was
not approved. User added the folder in Studio MCP settings and explicitly replied
approved. All four subsequent Open Cloud operations completed with Approved
moderation and Active Image assets, owned by creator user 11762459807:

| Team | Shirt image | Pants image |
| --- | --- | --- |
| Red | 87929314445748 | 93888262504095 |
| Blue | 71418211126952 | 85441246362489 |

assets/arena-elite/uploaded-assets.json records these IDs. No place publication.
Classic clothing compatibility on non-classic marketplace bodies remains an
avatar review limitation.

Reference: https://create.roblox.com/docs/avatar/classic-clothing

## Native one-client verification

30 runtime assertions passed in the actual running Game context: lobby has no kit,
practice membership gives the human and both default bots exactly one matching
shirt/pants, return to lobby restores original clothing instances, Red-to-Blue
assignment swaps the kit, native LoadCharacterAsync respawn retains Blue kit,
and subsequent lobby return restores appearance. Client DataModel independently
showed correct IDs on one real player plus two bots; arena-elite-practice capture
visually confirms the actual player wearing the red kit. Disposable runtime QA
Script removed. Final state: one-client free practice, two default bots, human Red.
No reward/profile grant, equipment reset, multiple clients or place publication.

Evidence: exports/qa/arena-elite/verification.json. Reproducers:
tools/verify_arena_uniform.luau and tools/qa/ArenaEliteRuntime.server.luau.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
