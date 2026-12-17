---
type: fix
project: "Fight a Pet"
status: verified-local
date: 2026-10-18
---

# Podium retrieval fix — 2026-10-18

User reported that pressing E does nothing when retrieving a podium pet.

Root cause: ThroneManager.Ensure reused existing PodiumVersion3 models and continued before connecting PodiumPrompt.Triggered. The saved physical models retain their prompts, but their runtime event connections do not survive saving/cloning into a new session. New podiums had a handler; reused podiums did not.

ThroneManager.BindPrompt now connects both reused and new podiums. One tracked connection per prompt makes repeated garden refreshes idempotent. Destroying a prompt disconnects and removes its tracked connection. Owner checks and current state/pet-ID reads remain in the handler. No remote, save schema or pet data changes.

Reproduced before the fix using the normal production server/client with a synthetic four-pet profile: actual E registered one ProximityPromptService event, zero ThroneManager interactions, zero saves, and left the occupied podium unchanged. After the fix, the same E flow invoked exactly one interaction and the existing retrieval RemoteFunction, cleared Garden/ThroneID, removed the display, restored Place Pet and recalculated PPS.

tests/podium-retrieve-results.json: 17 passing checks covering actual E retrieval for Normal/Gold/Diamond, retry after failed save, stale/wrong pet, busy/dungeon/distance/foreign-owner guards, inventory preservation, display/PPS cleanup, five repeated refreshes, a destroyed/rebuilt podium, E opening its picker, production picker placement and subsequent E retrieval. Exactly96 prompt bindings remain after replacement; no duplicate handlers. Bootstrap fixture tests/podium_retrieve_bootstrap.server.luau temporarily substitutes memory-only load/save and leaderboard submission; actual player stores are not used for these tests.

tests/podium-retrieve-parity-results.json: 75 passing checks; all73 production scripts match Studio/package, exact test fixture removed, normal ServerMain/ClientMain enabled. Separate build/fightApet-current.rbxl refreshed:16,022 instances/73 matching sources. All packaged sources independently checked against that build. Studio Edit; no publishing or root-place overwrite. Existing account pets and assignments were not edited for testing.

Changed production source: src/ThroneManager.luau only. Added bootstrap test and result artifacts. Prior throne tests/report are historical; they covered initially created pedestals, not reused saved podium prompt wiring.

Vault context read this task: Fight a Pet Current Development State; previously consulted vault AI Instructions/Home/Master Index/project overview/decisions and current roster implementation remain session context. Local materials read: ThroneManager, ThroneController, ThroneConfig, GardenService, ServerMain, RanchManager, historical throne server/client/persistence/control tests and THRONE_IMPLEMENTATION_STATUS.

No remaining blocker. User can press E at their occupied podium after starting Play with the updated source. Published experience is unchanged.
