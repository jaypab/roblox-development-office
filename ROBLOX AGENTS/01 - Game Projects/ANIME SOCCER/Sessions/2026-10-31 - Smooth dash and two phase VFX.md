---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-31
updated: 2026-10-31
---

# Smooth dash and two-phase VFX â€” 31 October 2026

The user reported choppy dash movement and requested both DashStart and Dash, independently falling back to default assets when a style lacks either phase.

PlayerService now creates a server-authored planar LinearVelocity for the existing validated 78-stud/s, 0.2-second burst. Human characters retain normal automatic physics ownership instead of transferring to the server for every dash. Practice bots remain server-owned. Initial velocity applies immediately; the server retains direction, cooldown, wall raycasts, duration, cancellation and movement-bound validation. Stop removes the constraint and attachment, caps remaining horizontal momentum to ordinary movement speed, and lets the Humanoid resume input or brake. Frozen/invalid phases still stop movement. Pose entry/exit weights now use smoothstep. No shot/possession rules or approved run/swing/hold data changed. This does not claim new anti-cheat guarantees or real-network verification.

Effects now renders DashStart at takeoff and Dash through the movement. Water uses its original DashStart and Dash. Fire uses owned MoveParticles for Dash and DefaultDashStart for its absent startup; Beast uses owned DodgeEmit and DefaultDashStart. Each phase resolves independently. DefaultDashStart is a copy of the owned Water DashStart; existing DefaultDash is retained. Original imported assets remain intact. New effects use bounded particles and no generic 12-part accent burst for either phase. The moving carrier is massless and welded locally to the actor's physics assembly, avoiding per-frame anchored repositioning lag. Emitters stop at dash expiry and Debris removes the models. Cosmetic rendering is isolated from animation errors by pcall.

Changed sources: src/Client/Effects.luau, src/Client/ActionAnimation.luau and src/Server/PlayerService.luau. Live sources were inspected, backed up to ServerStorage.BladeStrikersArchive.BeforeSmoothDash20261031 and exports/qa/backups/pre-smooth-dash-2026-10-31.json, compiled and matched against local payloads. Final source payload: exports/qa/smooth-dash-final-sources-2026-10-31.json. Physics/visual numbers remain prototype tuning.

One-client VFX test passed **42 checks**: own/default routing for both phases, missing Water fixtures, real Fire/Water/Beast dash requests, stationary takeoff, moving carrier follow error around 0.0316 studs, emission stop and recovery. Actor regressions plus planar mover checks passed; see exports/qa/smooth-dash-2026-10-31.json for final count. An earlier test omitted practice, and another found anchored-follow lag; those failures prompted corrections and are not counted as passes. Temporary QA scripts and previews were removed.

The Studio bridge denied ParticleEmitter.FastForward capability. Instead six cloned previews were emitted, allowed 0.12 seconds to evolve, then frozen with TimeScale=0. Screenshot TwoPhaseDashFrozen was inspected: blue/white Water startup defaults appear on all three styles; their movement effects remain distinct. This checks templates visibly render, not moving smoothness approval. Final feel and real-network concurrency remain for later review. No multiple clients or multiplayer launch. Studio left in single-client Play/practice for user review. No publishing or cloud-save claim.
