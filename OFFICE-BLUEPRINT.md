# AI Development Office · Phase 3 blueprint

Option B runs on one Windows PC. A shortcut starts a hidden Node process serving local HTML, CSS and JavaScript over loopback. The default browser is the only visible app. No npm, build server, hosted database or model provider is required. Phases 4–5 authorize the simulator and local operations only. All worker execution, Studio access and vault writes remain disabled.

## User journeys and screens

- Command Center shows workforce and queue counts, the reporting tree, recent events and the review queue. Status changes are manual demonstrations. Every agent, assignment and review is simulated. Real project names come from a read-only catalog.
- Agents lists profiles, department, supervisor, model label, current assignment, permitted tools, history and statistics. Register a simulated teammate against an existing supervisor. One Head Chef oversees Sous Chefs, who supervise Line Cooks. Prep Cooks can report to Line or Sous. Project assignment is task-specific.
- Projects shows five known projects, document presence, knowledge links and operational history. No folder discovery grants execution rights. Project Template is excluded. Knowledge search filters approved reference titles and project names.
- Tasks supports project, priority, deadline, assignee, prerequisites, handoffs, execution simulation and submission. Reviews records acceptance or sends work back. Activity records ordered transitions. Reports measures demo results separately from future connected runs.
- Lifecycle is queued → running → review → completed. Rejection returns to queued. Failure or escalation requires explicit requeue. Reassignment releases unfinished work to the queue. Only completed dependencies unblock a task. One running assignment per agent. A submission is a text description of simulated work. No artifact or game file is generated.

## Data and API contract

SQLite in the current user's local application data. Primary keys identify agents, tasks and events. Agent fields include name, role, department, supervisor ID, specialty and simulated model. Tasks reference a project key, agent and optional earlier prerequisite, plus title, brief, priority, due date, state, submission, revision and timestamps. Events record sequence, UTC time, type, actor, task, project, agent and outcome. A transaction commits a state change and its event together. No event edit route. A restored snapshot must preserve foreign keys. Exclude browser sessions from backups.

HTTP under /api with owner session, same-origin writes and JSON only. GET /state gives agents, tasks, catalog and events. GET /events streams invalidations, clients reload authoritative state on reconnect. POST /agents registers a simulated identity. POST /tasks creates a task. POST /tasks/:id performs start, submit, approve, reject, fail, escalate, retry or assign with expected revision. POST /shutdown stops the local service. Reject invalid fields (400), unauthorized access (403), missing records (404) and stale or conflicting updates (409). Browser never supplies filesystem paths. No third-party assets, telemetry or LLM calls.

| Actor | Read | Change | Forbidden |
|---|---|---|---|
| Local owner | Demo state and curated references | Demo roster, assignments, reviews, shutdown | Vault or game writes through app |
| Simulated roles | Display only | None independently | Tools, credentials, filesystem and publishing |
| Catalog reader | Allowlisted project metadata | In-memory view | Symlink escapes, raw evidence and arbitrary file reads |
| Future workers | Assigned context only | Separately authorized staging | Approval of own work or expanded access |

## Knowledge contract and deferred changes

Stable keys map to existing folders. Blade Strikers remains ANIME SOCCER. Nightfall points to its overview for the external Word GDD. No external source directory is presumed writable. After separate approval each Project Manifest.md would declare id, name, aliases, vault-relative overview, GDD authority and revision, state, roadmap, decisions, required instructions, game identity, source, inputs, outputs, protected roots, tools, acceptance criteria and last validation. Missing critical fields block real work. Runtime permission grants remain separate.

Keep Phase 1's 37 additions deferred. Package A adds four office entry and policy notes, four roles and five departments in 06 - AI Development Office. B adds six templates in 05 - Shared Templates and five project manifests. C adds seven workflows and five policies. D adds the Blade Strikers session index. Link fixes, global policy changes and historical backfills require separate review. Existing Raw Sources stays immutable.

Future connectivity requires authenticated workers, separate live storage, run attempts, structured usage and evidence, scoped access and isolated workspace validation. No simulated history migrates into real analytics. For release verify restart persistence, stale updates, review rejection, blocked dependencies, offline monitoring, isolation, reconnects and unchanged vault contents.
