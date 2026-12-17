# Approved skill display names — 5 November 2026

The user approved the proposed names. Installed in existing place 98732023665160:

| Stable internal ID | Approved display name |
| --- | --- |
| LoveBoost | Heart Surge |
| DeadCalm | Stillwater Domain |
| BigBeam | Heavenfall Pulse |
| TengenSlashes | Resonant Slash |
| InterceptLunge | Flash Intercept |
| FrostBarrier | Frost Barrier |
| BigBoomDrop | Meteor Burst |

Changed Name fields only in src/Shared/SkillConfig.luau and the seven native skill-card Name labels in StarterGui.BladeStrikersMenus. Runtime HUD and equipment feedback already read this registry. The former hardcoded BIGBOOM result prefix in src/Server/SkillService.luau now reads the registry display name, producing METEOR BURST.

Fresh live Config/Service matched disk after newline normalization. A deep comparison of the old/new Config, allowing only the seven display-name fields, passed; IDs, order, templates, tuning and mechanics are identical. Both sources compile in Studio and all seven native label strings were checked. Studio was already Edit and remains Edit; no Play/Stop or gameplay action was issued. Runtime HUD and gameplay were not retested for this text-only change. No cooldown grant, profile, animation, VFX or input changes. No publication or cloud-save claim.

Backup: ServerStorage.BladeStrikersArchive.BeforeApprovedSkillNames20261105 (Config, Service, native SkillList). Disk baseline: exports/qa/backups/skill-names-live-20261105.json. Evidence: exports/qa/skill-names-20261105.json. Older documentation may use previous display names; the stable IDs above retain the same functions.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
