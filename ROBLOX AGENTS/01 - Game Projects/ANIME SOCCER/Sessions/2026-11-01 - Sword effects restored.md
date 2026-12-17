# Sword effects restored

# Sword effects restoration — 1 November 2026

The user correctly reported that playable swords lost their authored effects.
Both the catalog builder and equipment sanitization had removed ParticleEmitter,
Beam and Trail instances. The archived originals were preserved; the user also
reimported Workspace.Swords. Its 48 model names and per-model descendant counts
match the archive (933 descendants). This is a structural comparison, not a claim
that every property of the separate reimport was compared. The reimport is untouched.

Playable copies now derive from the full archived models. All 410 emitters,
94 beams, 194 attachments, 2 PointLights and 4 Highlights remain. Beam endpoints
stay inside each copied model. Scripts, original physics joints and sounds remain
excluded; physical assembly uses the existing massless cosmetic welds. The three
SpecialMesh conversions reuse the existing mesh geometry and retain the original
part as an invisible effect carrier, preserving attachment frames and emission
shape. There are still 95 parts, 80 visible. No new uploads were required.

Model:ScaleTo scales visual properties along with equipped geometry. Native auras
are retained alongside breathing-style action effects; animation IDs and slash
orientation corrections were not edited. The inventory ViewportFrame is a mesh
preview; the world-equipped sword is the visual-effects test target.

Visual review: six original/restored pairs (Eclipsion, Candy Cane Scythe,
Soul Grasper, Glacier Scythe, Telanthric Blade, Magma Destroyer) emitted and froze
at .15, .45 and .9 seconds. Native auras, beams and fading particles were visible.
Random particles and view angles differ; no pixel-identical claim or full 48-pose
approval. Initial distant-camera captures were empty; moving the review camera
before emission resolved culling. Captures were reviewed inline, not exported PNGs.
Temporary stage removed. Lighting unchanged; the camera changed during review,
so automatic restoration was skipped to preserve the latest view.

Seven one-client runtime equips (the six above plus Wooden Sword) retained each
template's FX counts, valid internal beam attachments, noncolliding massless parts
and positive emitter TimeScale. The runner restored the profile's current sword
and removed itself. Console had no production errors. 35 sources compiled; the
separate VFX library remains 3,839 descendants. Studio test-sword access remains.
No multiplayer/performance/cloud-save/publication proof is implied.

Reproduction: tools/bake_sword_models.luau preserves native FX on future builds.
tools/restore_sword_effects.luau records this migration using already-baked meshes.
Prior templates and PlayerService are retained under
ServerStorage.BladeStrikersArchive.BeforeSwordFXRestore20261101.
Evidence: exports/qa/sword-effects-restored-2026-11-01.json.
Reference: https://create.roblox.com/docs/reference/engine/classes/Model

[[CURRENT STATE]] [[GAME DESIGN DOCUMENT]]
