---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# Sword charge hold refinement

30 October 2026. Blade Strikers place **98732023665160**, on the existing 0.1.8
baseline. GDD 0.1 remains authoritative. This change improves presentation while
holding left mouse to charge the soccer swing.

The old charge branch multiplied shoulder/elbow offsets over the current movement
pose, which could compound the running arm rotation. R15 now blends toward eight
authored upper-body FK targets: waist, neck, both shoulders, elbows and wrists.
The torso coils, the off-hand balances, the blade points up and outward away from
the head, and a restrained 0.8-second breathing loop maintains the ready stance.
Entry takes 0.18 seconds and recovery 0.14 seconds, adjustable prototype values.
The outgoing hold fades into the start of the existing authored swing. Control
and dash retain priority. The layer does not key hips, legs or the root, so normal
locomotion continues. R6 practice bots retain their earlier lightweight branch.

No input, shot power, possession, competitive range, physics or server source was
changed in this pass. No sword damage or separate combat action was added.

## Assets and installation

- `src/Client/SwingHold.luau`: generated FK sampler from the pose specification.
- `src/Client/ActionAnimation.luau`: absolute upper-body blending, wrist/neck
  discovery, entry/recovery and release integration.
- `assets/animations/SwingHold/hold.json`: authored pose data and visual intent.
- `ReplicatedStorage.BladeStrikersAssets.ChargeAnimations.BladeStriker_SwingHold`:
  exportable Action-priority KeyframeSequence, three keys, looping, 0.8 seconds.
- Tools: `author_swing_hold.py`, `render_swing_hold.py`, `encode_swing_hold.py`,
  and runtime-only `tools/qa/SwingHoldClient.client.luau`.

The runtime sampler works without an uploaded animation asset. **No persistent ID
has been assigned to this hold.** `animation_ids.json` records null explicitly;
temporary registration hashes are not persistent asset IDs. The earlier swing ID
86455789582797 belongs to the first swing and was not reassigned. Saving IDs for
the earlier reference run/swing remains a separate pending item.

Prior action source is preserved in
`ServerStorage.BladeStrikersArchive.BeforeSwingHold20261030` and
`exports/qa/backups/pre-hold-edit-source.json`. Guarded installation compared the
live source before writing. Original library counts remain **48 sword models**
and **3,839 VFX descendants**. No originals or sword grip profiles were changed.

## Actual verification

- **22 one-client practice checks passed**, using real BeginCharge, CancelCharge
  and Strike requests: entry, eight posed joints, absolute shoulder agreement,
  sword attachment, smooth cancellation, zero residual offsets, running legs,
  no compounded running shoulder, held release, swing recovery and cancel-to-dash.
  Sampled grip-position error was zero. Evidence: `exports/qa/swing-hold-live.json`.
- **24 exported poses** matched the runtime sampler across the three keys.
  The sequence loaded at **0.800000011920929 seconds**, loop true, no weighted
  lower-body poses. The temporary verification rig was removed.
- Blender 5.2 baked real Actions and rendered **172 frames**: standing/running,
  43 frames each, two angles. Joint anchors were asserted within 0.00001 studs;
  the layer left both foot positions equal to the underlying locomotion sample.
  The first pass showed the blade leaning inward; the final hand roll turns it
  outward. Final pose and decoded delivery GIFs were visually inspected.
- Both changed/new production sources compiled in Studio and **exactly matched**
  local text. Evidence: `swing-hold-final-sources.json` and
  `swing-hold-source-manifest.json` under `exports/qa`.
- Temporary live probe removed, charge false, Play ended. Test dropdown was not
  changed from the existing Test configuration. No additional clients launched.

This checks presentation and recovery in one client. Native mouse/focus behavior,
human visual approval, other-client visibility, real 3v3/5v5 concurrency and
long-session profiling remain unverified. The broader unfinished tests from the
previous reference-animation pass are not counted as completed here. The available
headless Rojo/Lune/Selene/StyLua gates remain unconfigured on this machine; Studio
compilation and the stated live checks are the evidence used here.

No publishing or place save was dispatched in this pass; cloud persistence is not
claimed. Next: human review of the new hold in practice and, if desired, export
the hold sequence for an uploaded asset ID.

Primary references inspected 30 October 2026:
[BKA sword handling reference](https://www.britishkendoassociation.com/iaido/),
[Motor6D Transform API](https://create.roblox.com/docs/reference/engine/classes/Motor6D).
The pose is an anime soccer adaptation of the user's existing visual direction.

Vault sources read: AI Instructions, Home, Master Index, recent Development Log, Knowledge Maintenance Workflow, Development Session Template, project README, CURRENT STATE, PROTOTYPE IMPLEMENTATION, SYSTEMS INDEX, GAMEPLAY MECHANICS, KNOWN ISSUES and PROTOTYPE BACKLOG. Related local evidence: GDD 0.1, PROTOTYPE-0.1.8, live source backups and the new hold QA/render records.
