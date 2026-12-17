---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-31
updated: 2026-10-31
tags:
  - roblox
  - project/blade-strikers
---

# Replacement run and swing IDs â€” 31 October 2026

User supplied run **101098393425688** and swing **76720034641773** were applied to
existing Blade Strikers place **98732023665160**. Prior IDs 120898143155843 and
99983066858791 remain recorded in the asset manifest and source backup.

The replacement run has 17 keys, loops at 0.533333361 seconds and uses Movement
priority. The replacement swing has three keys, lasts 0.300000012 seconds and uses
Action priority. Its Contact marker is at 0.166666672 seconds and Recover marker
at 0.300000012 seconds. Both assets were actually read through Roblox's sequence
provider and loaded through the production clip loader on the live R15 character.

AnimationConfig now references the supplied IDs and the swing's 0.3-second duration
and 5/30-second contact time. PrototypeSettings.StrikeContactSeconds follows that
marker. ActionAnimation uses the registry's duration rather than a hardcoded 0.6
seconds, preventing stale action state after the faster clip ends. The hold ID
**106147365412395** and its authored FK sampler remain unchanged. Existing dash,
slash-facing corrections, contact window, speed, shot power and physics remain
unchanged. Client markers do not determine authoritative hits.

## Verification

- **21 live one-client checks passed**: both ID resolutions and loads, lengths,
  existing hold, new timing, normal movement-driven run, three observed loop
  crossings, charge hold, real release into the supplied swing, actual Contact
  marker, finite completion and return to running. Grip error was about 9.54e-7
  studs. The local marker was observed about 0.177 seconds after request; this is
  a one-client sample, not a latency guarantee.
- **25 server fixture checks passed**: 17 strike-timing checks and eight running
  contact/carrier checks. The existing 55/125 tap/full-charge speeds, ground drag,
  cancellation, single-hit consumption and short contact window remain covered.
- **Three changed sources compiled and exactly matched disk** after testing.
  Original counts remain 48 archived sword models and 3,839 VFX descendants.
- Runtime probes removed and Play stopped. No extra clients or public publishing.

Evidence: exports/qa/replacement-animation-ids-2026-10-31.json and
replacement-ids-source-manifest-2026-10-31.json. Backup:
ServerStorage.BladeStrikersArchive.BeforeNewRunSwing20261031 and
exports/qa/backups/pre-new-run-swing-2026-10-31.json. Updated registry:
assets/animations/ReferenceSet/animation_ids.json. Runtime-only verifier:
tools/qa/ReplacementClipsClient.client.luau.

No place save/reopen was dispatched or independently verified in this pass.
Other-player visibility, actual multi-client latency and human assessment of the
new clips remain open. The earlier authored GIFs represent previous clips, not
these replacements. Next: user review of the newly applied run and faster swing.

Vault context read: AI Instructions, Home, Master Index, recent Development Log, project CURRENT STATE, README, PROTOTYPE IMPLEMENTATION and SYSTEMS INDEX. Local GDD, latest chase/dash evidence, active sources and Roblox assets inspected before guarded edits.
