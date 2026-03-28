# Persistence Contract (shared across all JDD skills)

## Single Mode: Filesystem

JDD uses filesystem-only persistence. All artifacts live under `jdd/` in the project root. There are no alternative modes — every phase reads and writes files directly.

## State Persistence (Orchestrator)

The orchestrator persists DAG state after each phase transition to enable JDD recovery after compaction.

Write `jdd/changes/{change-name}/state.yaml`:

```yaml
change: {change-name}
phase: {last-completed-phase}
artifacts:
  proposal: true
  specs: true
  design: false
  tasks: false
tasks_progress:
  completed: []
  pending: []
last_updated: {ISO date}
```

Recovery: read `jdd/changes/{change-name}/state.yaml` → parse YAML → restore state.

## Common Rules

- Write files ONLY to paths defined in `jdd-filesystem-convention.md`
- Always create the change directory before writing artifacts
- If a file already exists, READ it first and UPDATE it (don't overwrite blindly)

## Sub-Agent Context Rules

Sub-agents launch with a fresh context and NO access to the orchestrator's instructions.

Who reads, who writes:
- Non-JDD (general task): orchestrator passes relevant context summary in the sub-agent prompt. Sub-agent does its work and returns results.
- JDD (phase with dependencies): sub-agent reads artifact files directly from `jdd/changes/{change-name}/`. Orchestrator passes file paths, NOT content.
- JDD (phase without dependencies, e.g. explore): nobody reads; sub-agent writes its artifact file.

Why this split:
- Orchestrator passes paths for JDD: artifacts are large; inlining them would consume the entire context window
- Sub-agents read files directly: they need full content for their phase work
- Sub-agents always write: they have the complete detail; nuance is lost by the time results flow back

## Orchestrator Prompt Instructions for Sub-Agents

Non-JDD:
```
{Relevant context summary from orchestrator}
```

JDD (with dependencies):
```
Read these artifacts before starting:
  jdd/changes/{change-name}/proposal.md
  jdd/changes/{change-name}/specs/{domain}/spec.md
  jdd/changes/{change-name}/design.md

After completing your work, write your artifact to:
  jdd/changes/{change-name}/{artifact-file}

If you return without writing the file, the next phase CANNOT find your artifact and the pipeline BREAKS.
```

JDD (no dependencies):
```
After completing your work, write your artifact to:
  jdd/changes/{change-name}/{artifact-file}

If you return without writing the file, the next phase CANNOT find your artifact and the pipeline BREAKS.
```

## Skill Registry

The orchestrator reads `.atl/skill-registry.md` directly from the project root. Sub-agents do NOT search for the skill registry — the orchestrator pre-resolves skill paths and passes them in the launch prompt.

## Detail Level

The orchestrator may pass `detail_level`: `concise | standard | deep`. This controls output verbosity but does NOT affect what gets written — always write the full artifact.
