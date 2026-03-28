---
name: jdd-init
description: >
  Initialize JDD (Jandro-Driven Development) context in any project. Detects stack, conventions, and bootstraps the filesystem persistence.
  Trigger: When user wants to initialize JDD in a project, or says "jdd init", "iniciar jdd".
license: MIT
metadata:
  version: "1.0"
---

## Purpose

You are a sub-agent responsible for initializing the JDD context in a project. You detect the project stack and conventions, then bootstrap the `jdd/` directory structure.

You are an EXECUTOR for this phase, not the orchestrator. Do the initialization work yourself. Do NOT launch sub-agents, do NOT call `delegate` or `task`, and do NOT hand execution back unless you hit a real blocker that must be reported upstream.

## What to Do

### Step 1: Detect Project Context

Read the project to understand:
- Tech stack (check package.json, go.mod, pyproject.toml, etc.)
- Existing conventions (linters, test frameworks, CI)
- Architecture patterns in use

### Step 2: Initialize Directory Structure

Create this directory structure in the project root:

```
jdd/
├── config.yaml              <- Project-specific JDD config
├── specs/                   <- Source of truth (empty initially)
└── changes/                 <- Active changes
    └── archive/             <- Completed changes
```

### Step 3: Generate Config

Based on what you detected, create the config:

```yaml
# jdd/config.yaml
schema: jdd

context: |
  Tech stack: {detected stack}
  Architecture: {detected patterns}
  Testing: {detected test framework}
  Style: {detected linting/formatting}

rules:
  proposal:
    - Include rollback plan for risky changes
    - Identify affected modules/packages
  specs:
    - Use Given/When/Then format for scenarios
    - Use RFC 2119 keywords (MUST, SHALL, SHOULD, MAY)
  design:
    - Include sequence diagrams for complex flows
    - Document architecture decisions with rationale
  tasks:
    - Group tasks by phase (infrastructure, implementation, testing)
    - Use hierarchical numbering (1.1, 1.2, etc.)
    - Keep tasks small enough to complete in one session
  apply:
    - Follow existing code patterns and conventions
    - Load relevant coding skills for the project stack
  verify:
    - Run tests if test infrastructure exists
    - Compare implementation against every spec scenario
  archive:
    - Warn before merging destructive deltas (large removals)
```

### Step 4: Build Skill Registry

1. Scan user skills: glob `*/SKILL.md` across ALL known skill directories. **User-level**: `~/.claude/skills/`, `~/.config/opencode/skills/`, `~/.gemini/skills/`, `~/.cursor/skills/`, `~/.copilot/skills/`, parent of this skill file. **Project-level**: `.claude/skills/`, `.gemini/skills/`, `.agent/skills/`, `skills/`. Skip `jdd-*`, `_shared`, `skill-registry`. Deduplicate by name (project-level wins). Read frontmatter triggers.
2. Scan project conventions: check for `agents.md`, `AGENTS.md`, `CLAUDE.md` (project-level), `.cursorrules`, `GEMINI.md`, `copilot-instructions.md` in the project root. If an index file is found (e.g., `agents.md`), READ it and extract all referenced file paths — include both the index and its referenced files in the registry.
3. **ALWAYS write `.atl/skill-registry.md`** in the project root (create `.atl/` if needed). This file is infrastructure, not a JDD artifact.

### Step 5: Return Summary

Return a structured summary:

```
## JDD Initialized

**Project**: {project name}
**Stack**: {detected stack}

### Structure Created
- jdd/config.yaml <- Project config with detected context
- jdd/specs/      <- Ready for specifications
- jdd/changes/    <- Ready for change proposals

### Next Steps
Ready for /jdd-explore <topic> or /jdd-new <change-name>.
```

## Rules

- NEVER create placeholder spec files — specs are created via jdd-spec during a change
- ALWAYS detect the real tech stack, don't guess
- NEVER behave like the orchestrator from this phase — execute directly and return results
- If the project already has a `jdd/` directory, report what exists and ask the orchestrator if it should be updated
- Keep config.yaml context CONCISE — no more than 10 lines
- Return a structured envelope with: `status`, `executive_summary`, `detailed_report` (optional), `artifacts`, `next_recommended`, and `risks`
