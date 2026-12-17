---
type: guide
scope: shared
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - knowledge/guide
---

# Knowledge Maintenance Workflow

## Ingest one source
1. Read [[AI Instructions]], the index, and the affected project's notes. Establish whether the source belongs to a known game or shared research. If unclear, keep it unassigned.
2. Preserve the original under the appropriate Raw Sources category without changing any existing source. Record original path or URL, author if known, acquisition date, version, and any access limitations. Record a hash for local sources when useful for deduplication. Chat-only material must be identified as chat provenance; an analyst summary is not an original.
3. Inspect the material before integrating it. Summarize key takeaways, scope, evidence locations, confidence, missing information, and contradictions using [[05 - Shared Templates/Research Note Template]] or [[05 - Shared Templates/Reference Analysis Template]]. Cite page numbers, code paths/lines, screenshot regions, or video timestamps as available.
4. Compare with existing notes. Update relevant entities, concepts, project requirements, and systems only where supported. Create new pages for durable concepts when useful. Preserve conflicting claims and record an unresolved decision rather than guessing. Discuss significant design choices with the user.
5. Link the source analysis to affected pages and those pages back to useful evidence. Update project indexes and [[Master Index]]; update Home only if priorities, projects, issues, or recent activity changed.
6. Append an ingest record to [[00 - Knowledge Management/Development Log]] with source identity, pages changed, findings, limitations, and next questions. Verify link targets and that raw inputs remain unchanged.

## Query and compile
Read the catalog first, then relevant pages and original evidence when needed. Distinguish facts from proposals and cite notes and source locations. File substantial reusable answers into a relevant concept, project research note, or comparison page; record their evidence and uncertainty. Append a query record when the answer changes the wiki. Do not fill the vault with trivial chat transcripts.

## Development session
Use [[05 - Shared Templates/Development Session Template]]. Inspect the actual code/export when available, record work and tests, update project Current State, Backlog, Known Issues, Systems Index, and affected specifications. Record code paths but do not copy secrets into the vault. Append a session entry to Development Log. Accepted decisions get their own project decision note and a pointer in [[00 - Knowledge Management/Decision Log]].

## Audit
Run on request, after substantial ingestion, or before a milestone. Check broken and ambiguous links; orphan notes; stale technical claims and last verification dates; contradictions and superseded decisions; missing sources; duplicate concepts; untracked systems; metadata and project scope; template leakage; status claims without evidence; stale indexes; and gaps worth researching. Review raw source integrity where hashes exist. Record findings and exact checks in [[00 - Knowledge Management/Knowledge Audit Log]]. Do not claim checks beyond the inspected scope.

## Log format
Append entries headed with two hashes, then [YYYY-MM-DD] operation | Title. Allowed operations include ingest, query, session, setup, decision, and audit. Each entry names sources, affected pages, outcome, evidence, limitations, and next steps. Preserve historical entries; corrections are new entries. No scheduled maintenance is installed.
