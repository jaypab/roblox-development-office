# VFX visibility inspection — 5 November 2026

User asked why swing, skill, dash, sword and other VFX sometimes do not show. Inspection-only session using the Roblox VFX skill. Active place 98732023665160; one existing Studio client. No permanent source, asset, preference, inventory or gameplay change was made.

## Confirmed primary cause

The player's server-published and client BSPersonalSettings both have ReducedEffects=true. The live BladeStrikersPersonalSettings source makes every Workspace ParticleEmitter, Beam and Trail fully transparent with NumberSequence.new(1), including newly cloned instances via DescendantAdded. This covers swing particles, dash particles/trails, skill particles/beams and equipped/preview sword effects. Meshes, neon accent parts, icons and some highlights use different render paths, which explains why parts of an effect can remain visible.

The equipped Voidbane Sword had ten enabled effect layers. All ten had fully transparent sequences. A temporary client-only settings comparison produced: original ON, 10/10 hidden; local OFF, 0/10 hidden; restored ON, 10/10 hidden. The original attribute string was restored; no Setting remote or profile write was issued. Final server-published ReducedEffects remained true. The test establishes actual transparency restoration, not artistic approval of every effect.

To restore the full effects, use Settings → Reduced Effects → OFF. Defaults already use false; this was the player's loaded preference, not a new default introduced by the menu theme. This inspection deliberately does not change that saved preference.

## Assets and routing

All fifteen current styles resolved their Strike, DashStart, Dash, Jump and JumpTrails template routes. Existing default dash/jump fallbacks are present. The skill template library contains the expected thirteen model components. No missing selected template was found. Corrected hierarchy inspection found zero invalid emitter parents in SkillVFX/SwordModels and zero missing beam/trail endpoints across those two libraries. Nested Attachments with a BasePart ancestor are valid; initial direct-parent-only flags were excluded after inspecting their hierarchy.

Actual ParticleEmitter/Beam/Trail instance preloads, deduplicated by texture within each library:

| Library | Effect layers | Unique texture requests | Success | Failure |
| --- | ---: | ---: | ---: | ---: |
| VFX source pack | 3,114 | 495 | 493 | 2 |
| SkillVFX | 397 | 183 | 183 | 0 |
| SwordModels | 504 | 135 | 135 | 0 |

Two original source-pack texture failures were measured:

- 17515545038: MistDash smoke. The existing StyleCatalog Mist.TextureOverrides already maps this to 14945509165 during Effects rendering. A separate actual emitter-instance preload with that effective texture succeeded. Imported originals remain unchanged.
- 11891898695: water layers in VFX.Finishers.Giyu1. This source finisher is outside the inspected current swing/dash and seven-skill routes; it does not explain the equipped Lightning/Tengen/void sword case. No arbitrary replacement was introduced.

Texture success proves fetch availability, not correct orientation, timing or appearance. Existing distance/object/particle caps can suppress or simplify effects under load: Effects uses a 240-stud camera distance and a 65-child gate; SkillEffects uses its configured 260-stud distance and 40-model cap. No saturation of those gates was observed in the idle inspection. No changes were made to rates, lifetimes, scale, per-style yaw, dash fallbacks or textures.

## Evidence and limits

exports/qa/vfx-visibility-audit-20261105.json contains initial live state, actual preload outcomes, failing source references, temporary OFF/restore measurements and final server state. All three temporary client audit scripts were removed; final helper count zero. The original VFX library still has 3,839 descendants. No Play/Stop, extra client, bot spawn, ball/skill activation, purchase, spin or currency write was issued by the inspection. Concurrent user activity and current equipment were preserved.

No all-style artistic visual approval or claim that every effect is repaired. Full particle presentation remains intentionally hidden while the saved Reduced Effects setting stays ON. A follow-up with that setting OFF can review any remaining specific effect timing/placement complaints. Existing imported unapproved image 85675345100990 and ConfigService fallback warnings appeared in accumulated logs; neither was established as the cause of this global particle hiding. No publication or cloud place-save claim.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
