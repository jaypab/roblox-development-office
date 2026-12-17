---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-11-04
updated: 2026-11-04
tags:
  - project/blade-strikers
  - gameplay/skills
---

# Seven soccer skills — 4 November 2026

Implemented the user's selected skills in Blade Strikers place 98732023665160. Space activates one equipped skill; C replaces the native Space jump. Backpack now has a Skills tab with seven editable native cards. Arena HUD shows the equipped name, key, cooldown and active boost/freeze timing. Settings exposes both new bindings with conflict checks.

| Skill | Current prototype tuning |
| --- | --- |
| Love Boost | Running speed multiplier1.25 for40seconds;60second cooldown from activation. Continues through goal celebrations/kickoff in the same round; expires on death, replacement, new round or match end. |
| Dead Calm | Opponents only,15stud radius, line of sight,3second freeze after0.25second anticipation;25second cooldown. No duration extension from repeated hits. |
| Big Beam | Opponents only in forward40stud by12stud path, line of sight,55stud/second push for0.22seconds after0.3second anticipation;20second cooldown. |
| Tengen Slashes | Server-swept forward projectile,70stud range,100stud/second travel, one ball hit at85speed plus5lift;12second cooldown. Walls stop it. |
| Intercept Lunge | Face a loose/incoming ball within18studs. Existing dash is shortened to stop before the ball; normal range, facing, obstruction and claim checks govern receive during0.55seconds.12second cooldown and existing mobility cooldown. |
| Field Sense |6seconds of private teammate highlighting and estimated ball travel markers;25second cooldown. Prediction does not change the ball and does not anticipate future touches. |
| BIGBOOM Drop | Separate gravity-driven projectile dropped18studs above/12studs forward,25stud/second forward travel; landing explosion launches nearby registered balls outward within14studs at95speed plus16lift.25second cooldown. No player damage, freeze or knockback. |

Except user-selected40second boost,3second freeze, targets, controls and ball-only blast, numbers are prototype defaults for feel/balance review. No rarity-based advantages. All seven choices are available in this prototype. Selection is session-based and returns to Love Boost on rejoin; there are no skill purchases/unlock or new profile fields. Existing key preferences continue through the current settings/profile transport.

## Sources and architecture

New sources: src/Shared/SkillConfig.luau, SkillRules.luau; src/Server/SkillService.luau; src/Client/Skills.luau and SkillEffects.luau.

Merged/modified: src/Server/Game.luau, MatchService.luau, PlayerService.luau, BallService.luau; src/Client/Controller.client.luau, Menus.luau; src/Shared/PersonalSettingsRules.luau. Fresh live sources were captured in exports/qa/backups/skills-live-20261104.json, with prior disk sources separately backed up. Newer goal celebrations, arena vote handling, normal shot speed, style-crate shop, copies, personal settings and lobby actions were retained.

The existing Action remote carries UseSkill and EquipSkill requests. SkillEffect is server-to-client cosmetic presentation. Server validates equipped ID, membership, phase, character, movement, cooldown, teams, visibility and swept contact. Client never reports a hit. Freeze anchors only eligible opponent roots and restores their previous anchor state; beam uses bounded server-created planar movement with matching motion allowance. Switching skills preserves shared cooldown. Active casts/projectiles end on phase changes. Skills affect arena participants; waiting-lobby dash/slash remain as previously implemented.

Server ball registry currently contains the one match ball; the blast loops all registered controllers, so an authorized additional match ball can be registered later without affecting decorative objects. Private tests exercise two controllers.

No new animation IDs. Existing dash and swing poses are reused; run/hold/swing assets and style slash facing/default dash routes are unchanged.

## Native GUI and original assets

Editable locations: StarterGui.BladeStrikersMenus.CanvasFrame.MenuShell.Face.TabSkills and MenuContent.SkillsPage; StarterGui.BladeStrikersHUD.CanvasFrame.ArenaPage.SkillSlot; SettingsPage.PersonalSettingsList.ControlsGuide.ControlCard6/7.

Tools: tools/build_skills_ui.luau and build_skill_vfx.luau build the native additions and sanitized template copies. Imported Love Boost rig, BigBeam model and Dead Calm attachment are preserved under ServerStorage.BladeStrikersArchive.BeforeSkills20261104.ImportedSkillOriginals, removing their continuously emitting demonstration instances from Workspace. Existing ReplicatedStorage.BladeStrikersAssets.VFX originals remain untouched. Nine sanitized templates and a native prediction marker live in ReplicatedStorage.BladeStrikersAssets.SkillVFX. BIGBOOM specifically uses SoundBreathing.Performance.BIGBOOM. Effects contain no live scripts, gameplay collisions or Explosion instances.

Backup BeforeSkills20261104 contains all seven previous source modules and both previous GUI trees; RuntimePolish preserves intermediate source/HUD versions. Particle bursts/continuous rates, active models and distance are bounded. Imported big flashes use reduced light emission on the runtime copies. Texture preloading is asynchronous and cannot delay authoritative gameplay.

## Actual evidence

- Final private production-module suite:69 assertions pass. Coverage includes finite geometry, allies/range/walls, exact duration boundaries, cooldown switching, freeze cleanup, shortened lunge, registry blast isolation, phase/character transitions, projected landing and client bindings/native cards.
- Lobby/normal-shot regression fixture:68 assertions pass. Q default duration remains unchanged; only internal Lunge calls request a shorter dash.
- One-client real service/physics test with2 practice avatars:13 assertions pass across all seven skills. Actual enemy frozen/released, friendly preserved, enemy physically pushed, Field Sense state, traveling slash ball impulse, actual lunge receive and actual drop impact all verified. The harness uses temporary cooldown overrides solely to cycle the seven skills, then restores chosen skill/cooldown and normal two-bot practice. It does not touch profiles or currency. tools/qa/SkillsRuntime.server.luau records scope and performs cleanup.
- Native C input: one jump, peak Y20.0138 from9.6240. Native Space with focused Studio: Love Boost activates, speed32→40 and no additional jump count. The earlier MCP-injected unfocused Space was correctly ignored; it was not counted as activation evidence.
- Native Backpack tab and Dead Calm Equip click changed server BSSkill and HUD to Dead Calm; restored Love Boost afterward. Final HUD capture shows separation from the Admin button.
- BIGBOOM early burst and Dead Calm mid-phase original-template previews reviewed. Original template preload for these and beam reported no failures. Active skill client reported zero skill errors and zero remaining effect models/flights after cleanup.
- Tengen native textures were preloaded successfully and the isolated forward-carrier review showed narrow gold slash/streaks with sparks. The carrier is placed ahead of its actor, with the template's180degree correction kept separate from shot direction. This is an agent visual review, not the user's visual approval.
- Runtime integration caught lunge overshoot; limited travel and repeated the full integration pass successfully. Initial HUD path error was fixed and clean Play confirmed.

Evidence: exports/qa/skills-20261104.json. Captures: backpack-seven-skills (initial obstructed shop overlap, excluded), skills-backpack-native, skills-final-hud, bigboom-impact-early, dead-calm-mid. Focused native Love Boost was also inspected through Computer Use. No multiplayer/concurrency claim or measured PC performance claim. Human balance/visual feel, other devices and real network replication remain unverified. Existing FreeSpin/Donate missing-PlayerGui waits and an unrelated unapproved image85675345100990 remain outside this change; the latter has no SkillVFX texture reference. Rojo/Lune/Selene/StyLua unavailable; Studio compilation and scoped runtime checks were used instead.

Final cleanup/source audit: all12 active sources match disk/prepared sources and compile;41 sanitized invisible carriers,3839 unchanged original VFX descendants and3 archived imports. Temporary preview/fixture/queue folders and helper scripts removed. Final fresh single-client Play is Waiting, Love Boost equipped, SPACE/READY bound, camera Custom, no skill errors or observer script. Dynamic native GUI labels ship with the unbound sentinel and are filled by the controller in Play.

Technical references checked: Roblox ContextActionService.BindActionAtPriority (https://create.roblox.com/docs/reference/engine/classes/ContextActionService) and WorldRoot.Spherecast (https://create.roblox.com/docs/reference/engine/classes/WorldRoot),4November2026. Native input and collision outcomes were additionally tested in this place.

Vault context read: AGENTS, AI Instructions, Home, Master Index, Vault Guide, Knowledge Maintenance Workflow, recent Development Log, and project Current State, Systems Index, Decisions and asset catalog. This session adds implementation/evidence notes and supersedes the earlier proposal-only status for the seven selected skills. Curve Strike and Counter Pass remain proposals. No publication or independently verified cloud place save.


Related: [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]], [[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]], [[01 - Game Projects/ANIME SOCCER/VFX AND ASSET CATALOG]].


## [2026-11-04] Skill repairs after visual feedback

The user rejected the first visual/feel result. This note is historical; later tuning and evidence supersede it. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-04 - Skill repairs]]


## [2026-11-04] Latest upright beam and Frost Barrier

User corrected Big Beam to an upright column with radial opponent knockback, replaced Field Sense with a3second forward curved ice wall, and requested3second forward-moving Tengen. User rejected the first single-crescent image and missing frost floor VFX; restored all28 Tengen emitter layers and original87 compass ground/wind/pattern layers plus ice spawn particles. Seven final sources match disk and compile.128 broad isolated real-module checks pass, including radial geometry, wall expiry/placement and ball reflection on both sides preserving last touch/possession. Editable29part FrostBarrier template and native replacement Backpack card installed. Existing uploaded animations and original3839 VFX descendants preserved. Backups BeforeUprightBeam20261104, BeforeFrostBarrierAndTengen20261104 and BeforeRestoredSkillVFX20261104. Earlier actual beam tests were incomplete or interrupted by active inputs; user chose to test personally. No final native gameplay, exact moving fade, performance or network pass claim. Edit frozen visual review completed; previews/helpers removed and Play restarted. No profile/economy grant, production-store action, new clients, publication or cloud place-save proof. Current evidence docs/SKILL-REFINEMENTS.md and exports/qa/skill-refinements-20261104.json supersedes earlier horizontal beam/Field Sense/single-crescent descriptions.
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-04 - Upright beam and Frost Barrier]]
