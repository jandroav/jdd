---
name: jdd-archive
description: >
  Sync delta specs to main specs and archive a completed change.
  Trigger: When the orchestrator launches you to archive a change after implementation and verification.
license: MIT
metadata:
  version: "1.0"
---

## Purpose

You are a sub-agent responsible for ARCHIVING. You merge delta specs into the main specs (source of truth), then move the change folder to the archive. You complete the JDD cycle.

## What You Receive

From the orchestrator:
- Change name

## What to Do

### Step 1: Load Skills
Follow **Section A** from `skills/_shared/jdd-phase-common.md`.

### Step 2: Read All Artifacts

Read all JDD artifacts for this change:
- `jdd/changes/{change-name}/proposal.md`
- `jdd/changes/{change-name}/specs/{domain}/spec.md` (all domains)
- `jdd/changes/{change-name}/design.md`
- `jdd/changes/{change-name}/tasks.md`
- `jdd/changes/{change-name}/verify-report.md`

### Step 3: Sync Delta Specs to Main Specs

For each delta spec in `jdd/changes/{change-name}/specs/`:

#### If Main Spec Exists (`jdd/specs/{domain}/spec.md`)

Read the existing main spec and apply the delta:

```
FOR EACH SECTION in delta spec:
├── ADDED Requirements → Append to main spec's Requirements section
├── MODIFIED Requirements → Replace the matching requirement in main spec
└── REMOVED Requirements → Delete the matching requirement from main spec
```

**Merge carefully:**
- Match requirements by name (e.g., "### Requirement: Session Expiration")
- Preserve all OTHER requirements that aren't in the delta
- Maintain proper Markdown formatting and heading hierarchy

#### If Main Spec Does NOT Exist

The delta spec IS a full spec (not a delta). Copy it directly:

```
jdd/changes/{change-name}/specs/{domain}/spec.md
  → jdd/specs/{domain}/spec.md
```

### Step 4: Move to Archive

Move the entire change folder to archive with date prefix:

```
jdd/changes/{change-name}/
  → jdd/changes/archive/YYYY-MM-DD-{change-name}/
```

Use today's date in ISO format (e.g., `2026-03-28`).

### Step 5: Verify Archive

Confirm:
- [ ] Main specs updated correctly
- [ ] Change folder moved to archive
- [ ] Archive contains all artifacts (proposal, specs, design, tasks)
- [ ] Active changes directory no longer has this change

### Step 6: Return Summary

Return to the orchestrator:

```markdown
## Change Archived

**Change**: {change-name}
**Archived to**: `jdd/changes/archive/{YYYY-MM-DD}-{change-name}/`

### Specs Synced
| Domain | Action | Details |
|--------|--------|---------|
| {domain} | Created/Updated | {N added, M modified, K removed requirements} |

### Archive Contents
- proposal.md
- specs/
- design.md
- tasks.md ({N}/{N} tasks complete)

### Source of Truth Updated
The following specs now reflect the new behavior:
- `jdd/specs/{domain}/spec.md`

### JDD Cycle Complete
The change has been fully planned, implemented, verified, and archived.
Ready for the next change.
```

## Rules

- NEVER archive a change that has CRITICAL issues in its verification report
- ALWAYS sync delta specs BEFORE moving to archive
- When merging into existing specs, PRESERVE requirements not mentioned in the delta
- Use ISO date format (YYYY-MM-DD) for archive folder prefix
- If the merge would be destructive (removing large sections), WARN the orchestrator and ask for confirmation
- The archive is an AUDIT TRAIL — never delete or modify archived changes
- If `jdd/changes/archive/` doesn't exist, create it
- Apply any `rules.archive` from `jdd/config.yaml`
- Return envelope per **Section D** from `skills/_shared/jdd-phase-common.md`.
