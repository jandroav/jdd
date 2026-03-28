# JDD File Convention (shared across all JDD skills)

## Directory Structure

```
jdd/
├── config.yaml              <- Project-specific JDD config
├── specs/                   <- Source of truth (main specs)
│   └── {domain}/
│       └── spec.md
└── changes/                 <- Active changes
    ├── archive/             <- Completed changes (YYYY-MM-DD-{change-name}/)
    └── {change-name}/       <- Active change folder
        ├── state.yaml       <- DAG state (survives compaction)
        ├── exploration.md   <- (optional) from jdd-explore
        ├── proposal.md      <- from jdd-propose
        ├── specs/           <- from jdd-spec
        │   └── {domain}/
        │       └── spec.md  <- Delta spec
        ├── design.md        <- from jdd-design
        ├── tasks.md         <- from jdd-tasks (updated by jdd-apply)
        └── verify-report.md <- from jdd-verify
```

## Artifact File Paths

| Skill | Creates / Reads | Path |
|-------|----------------|------|
| orchestrator | Creates/Updates | `jdd/changes/{change-name}/state.yaml` |
| jdd-init | Creates | `jdd/config.yaml`, `jdd/specs/`, `jdd/changes/`, `jdd/changes/archive/` |
| jdd-explore | Creates (optional) | `jdd/changes/{change-name}/exploration.md` |
| jdd-propose | Creates | `jdd/changes/{change-name}/proposal.md` |
| jdd-spec | Creates | `jdd/changes/{change-name}/specs/{domain}/spec.md` |
| jdd-design | Creates | `jdd/changes/{change-name}/design.md` |
| jdd-tasks | Creates | `jdd/changes/{change-name}/tasks.md` |
| jdd-apply | Updates | `jdd/changes/{change-name}/tasks.md` (marks `[x]`) |
| jdd-verify | Creates | `jdd/changes/{change-name}/verify-report.md` |
| jdd-archive | Moves | `jdd/changes/{change-name}/` → `jdd/changes/archive/YYYY-MM-DD-{change-name}/` |
| jdd-archive | Updates | `jdd/specs/{domain}/spec.md` (merges deltas into main specs) |

## Reading Artifacts

```
Proposal:   jdd/changes/{change-name}/proposal.md
Specs:      jdd/changes/{change-name}/specs/  (all domain subdirectories)
Design:     jdd/changes/{change-name}/design.md
Tasks:      jdd/changes/{change-name}/tasks.md
Verify:     jdd/changes/{change-name}/verify-report.md
Config:     jdd/config.yaml
Main specs: jdd/specs/{domain}/spec.md
```

## Writing Rules

- Always create the change directory before writing artifacts
- If a file already exists, READ it first and UPDATE it (don't overwrite blindly)
- If the change directory already exists with artifacts, the change is being CONTINUED
- Use `jdd/config.yaml` `rules` section for project-specific constraints per phase

## Config File Reference

```yaml
# jdd/config.yaml
schema: jdd

context: |
  Tech stack: {detected}
  Architecture: {detected}
  Testing: {detected}
  Style: {detected}

rules:
  proposal:
    - Include rollback plan for risky changes
  specs:
    - Use Given/When/Then for scenarios
    - Use RFC 2119 keywords (MUST, SHALL, SHOULD, MAY)
  design:
    - Include sequence diagrams for complex flows
    - Document architecture decisions with rationale
  tasks:
    - Group by phase, use hierarchical numbering
    - Keep tasks completable in one session
  apply:
    - Follow existing code patterns
    tdd: false           # Set to true to enable RED-GREEN-REFACTOR
    test_command: ""
  verify:
    test_command: ""
    build_command: ""
    coverage_threshold: 0
  archive:
    - Warn before merging destructive deltas
```

## Archive Structure

When archiving, the change folder moves to:
```
jdd/changes/archive/YYYY-MM-DD-{change-name}/
```

Use today's date in ISO format. The archive is an AUDIT TRAIL — never delete or modify archived changes.
