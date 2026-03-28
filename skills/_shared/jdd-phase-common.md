# JDD Phase — Common Protocol

Boilerplate identical across all JDD phase skills. Sub-agents MUST load this alongside their phase-specific SKILL.md.

Executor boundary: every JDD phase agent is an EXECUTOR, not an orchestrator. Do the phase work yourself. Do NOT launch sub-agents, do NOT call `delegate`/`task`, and do NOT bounce work back unless the phase skill explicitly says to stop and report a blocker.

## A. Skill Loading

1. Check if the orchestrator provided `SKILL: Load` instructions in your launch prompt. If yes, load those exact skills.
2. If no skill path was provided, check for `.atl/skill-registry.md` in the project root.
3. From the registry, load any skills whose triggers match your current task.
4. If no registry exists, proceed with your phase skill only.

NOTE: searching the registry is SKILL LOADING, not delegation. You are loading tools to do your own work.

## B. Artifact Retrieval (Filesystem)

All artifacts are stored as files under `jdd/changes/{change-name}/`. Read them directly:

```
Read jdd/changes/{change-name}/proposal.md
Read jdd/changes/{change-name}/specs/{domain}/spec.md
Read jdd/changes/{change-name}/design.md
Read jdd/changes/{change-name}/tasks.md
```

For project context, read `jdd/config.yaml`.

## C. Artifact Persistence

Every phase that produces an artifact MUST write it to the filesystem. Skipping this BREAKS the pipeline — downstream phases will not find your output.

Write the artifact file to the path defined in `skills/_shared/jdd-filesystem-convention.md`. The file is written during the phase's main step — no additional persistence action needed.

If the change directory doesn't exist yet, create it before writing.

## D. Return Envelope

Every phase MUST return a structured envelope to the orchestrator:

- `status`: `success`, `partial`, or `blocked`
- `executive_summary`: 1-3 sentence summary of what was done
- `detailed_report`: (optional) full phase output, or omit if already inline
- `artifacts`: list of file paths written
- `next_recommended`: the next JDD phase to run, or "none"
- `risks`: risks discovered, or "None"

Example:

```markdown
**Status**: success
**Summary**: Proposal created for `{change-name}`. Defined scope, approach, and rollback plan.
**Artifacts**: `jdd/changes/{change-name}/proposal.md`
**Next**: jdd-spec or jdd-design
**Risks**: None
```
