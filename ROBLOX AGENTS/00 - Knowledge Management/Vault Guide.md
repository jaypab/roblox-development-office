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

# Vault Guide

## What lives here
This vault compiles curated evidence into a persistent Roblox development wiki. You curate sources and decisions; the assistant maintains synthesis and navigation. [[Home]] is the dashboard; [[Master Index]] is the content catalog. [[00 - Knowledge Management/Development Log]] is chronological history.

| Location | Purpose |
| --- | --- |
| 00 - Knowledge Management | Policies, logs, audits, and intake workflow |
| 01 - Game Projects | Real game documentation plus the explicitly marked reusable Project Template |
| 02 - Roblox Development Knowledge | Verified, reusable engineering knowledge |
| 03 - Game Design Knowledge | Design principles with applicability and evidence |
| 04 - Research and References | Source analyses and provisional syntheses |
| 05 - Shared Templates | Reusable note templates |
| Raw Sources | Original immutable documents, exports, media, and research |

Fight a Pet is registered in [[01 - Game Projects/Projects Index]]. Its evidence baseline is [[01 - Game Projects/Fight a Pet/Project Overview]]. The Project Template is a blueprint, not an active game. Empty category folders are filing destinations, not evidence of completed research.

## Naming and links
Use descriptive titles and vault-relative links without .md; give repeated project names full paths, such as a project's Current State. Keep unique identifiers for decisions and bugs (for example YYYY-MM-DD - short description). Inspect links before any rename. Do not move old notes merely to make the tree tidy.

## Metadata
Generated notes use type, scope, status, created, updated, and tags. Dates are YYYY-MM-DD in Asia/Manila. scope is shared or project; project notes additionally use project with the real project name. type describes the artifact (system, feature, bug, decision, source-analysis, session, test, guide, index, log, or template). Document status is independent of implementation status.

Use document statuses draft, active, needs-review, archived, or template. Use implementation states proposed, planned, in-progress, implemented, verified, blocked, or not-assessed, with evidence and dates. Decisions use proposed, accepted, superseded, or rejected in their decision status section. Sources can use confidence and last_verified when meaningful; unknown is an honest value. Do not invent a source count.

## Use the vault
Start with [[00 - Knowledge Management/Knowledge Maintenance Workflow]]. To create a game, follow [[05 - Shared Templates/Project Template]]; copy only applicable sections. To add a note, use [[05 - Shared Templates/Templates Index]]. The core Templates plugin points to 05 - Shared Templates; use the command palette's Templates: Insert template command in a new note, then fill fields and remove irrelevant sections. Replace inserted template metadata with the actual type, project, dates, and status.

Calendar and Daily Notes are retained. Templater files exist but it is not enabled in the community plugin list; this setup does not enable it or depend on it. Graph and backlinks work through native links. No Dataview, embeddings, or external service is required. [[Welcome]] remains the original starter note.

## Scope of automation
AI Instructions and AGENTS.md provide persistent operating rules. They do not run on their own. Ask the assistant to ingest, query, audit, or document a session. Raw sources remain untouched; durable answers and source analyses belong in the compiled wiki.
