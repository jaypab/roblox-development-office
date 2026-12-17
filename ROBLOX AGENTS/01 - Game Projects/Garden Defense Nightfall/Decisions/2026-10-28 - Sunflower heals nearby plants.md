---
type: decision
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, decision]
---
# Sunflower heals nearby plants

Decision status: accepted.
Provenance: the user explicitly selected "Heal nearby damaged plants slowly between enemy hits (Recommended)" in this chat on2026-10-28.

Sunflower's MVP role is defensive support: slowly heal nearby damaged plants between enemy hits. It does not replace the separate harvest/sale income-crop loop. It does not introduce a separate Sun currency in this decision.

Specific healing range/rate, recent-hit delay, price/growth and level scaling remain configurable prototype tuning; no exact values were approved. Server ownership, valid living targets, bounds/caps and useful-participation XP must be verified. Implemented with scoped verification; see the dated evidence below.

This resolves the GDD's open Sunflower-role decision. Full GDD stays at C:/roblox stuff/game/GARDEN DEFENSE night fall/Garden_Defense_Nightfall_GDD.docx and is not duplicated. [[01 - Game Projects/Garden Defense Nightfall/Defensive plant roles and schema2 2026-10-28]] records the scoped implementation and remaining release verification.


## [2026-10-28] Implementation evidence
Healing role implemented/tested with own living damaged targets,3s quiet period and shared2s receiver cooldown; no self/core/foreign/wall healing, usefulXP only. Numeric tuning remains provisional. [[01 - Game Projects/Garden Defense Nightfall/Defensive plant roles and schema2 2026-10-28]].
