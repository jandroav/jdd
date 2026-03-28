<p align="center">
  <img src="https://img.shields.io/badge/Claude_Code-Plugin-7C3AED?style=for-the-badge&logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0id2hpdGUiPjxwYXRoIGQ9Ik0xMiAyQzYuNDggMiAyIDYuNDggMiAxMnM0LjQ4IDEwIDEwIDEwIDEwLTQuNDggMTAtMTBTMTcuNTIgMiAxMiAyem0tMiAxNWwtNS01IDEuNDEtMS40MUwxMCAxNC4xN2w3LjU5LTcuNTlMMTkgOGwtOSA5eiIvPjwvc3ZnPg==&logoColor=white" alt="Claude Code Plugin" />
  <img src="https://img.shields.io/badge/version-1.0.0-blue?style=for-the-badge" alt="Version" />
  <img src="https://img.shields.io/badge/license-MIT-green?style=for-the-badge" alt="License" />
  <img src="https://img.shields.io/badge/dependencies-zero-brightgreen?style=for-the-badge" alt="Zero Dependencies" />
</p>

<h1 align="center">JDD - Jandro-Driven Development</h1>

<p align="center">
  <strong>A spec-driven development workflow plugin for Claude Code.</strong><br/>
  Plan, spec, design, implement, verify, and archive changes with structured phases.<br/>
  Zero third-party dependencies. Filesystem-only persistence. Works globally across all projects.
</p>

---

## :bookmark_tabs: Table of Contents

- [:sparkles: Overview](#sparkles-overview)
- [:building_construction: How It Works](#building_construction-how-it-works)
- [:package: Installation](#package-installation)
  - [From GitHub (Recommended)](#from-github-recommended)
  - [Local Development](#local-development)
- [:rocket: Quick Start](#rocket-quick-start)
- [:gear: Workflow Phases](#gear-workflow-phases)
  - [Phase Dependency Graph](#phase-dependency-graph)
  - [Phase Details](#phase-details)
- [:file_folder: Project Structure](#file_folder-project-structure)
  - [Plugin Structure](#plugin-structure)
  - [Project Artifacts](#project-artifacts)
- [:keyboard: Commands Reference](#keyboard-commands-reference)
  - [Skills (Autocomplete)](#skills-autocomplete)
  - [Meta-Commands](#meta-commands)
- [:brain: Orchestrator Model](#brain-orchestrator-model)
  - [Delegation Rules](#delegation-rules)
  - [Model Assignments](#model-assignments)
- [:test_tube: TDD Support](#test_tube-tdd-support)
- [:shield: Verification & Compliance](#shield-verification--compliance)
- [:open_file_folder: Artifact Lifecycle](#open_file_folder-artifact-lifecycle)
- [:arrows_counterclockwise: Recovery After Compaction](#arrows_counterclockwise-recovery-after-compaction)
- [:busts_in_silhouette: Contributing](#busts_in_silhouette-contributing)
- [:page_facing_up: License](#page_facing_up-license)

---

## :sparkles: Overview

JDD brings **structured, spec-driven development** to Claude Code. Instead of jumping straight into code, JDD guides you through a proven workflow:

1. **Explore** the problem space
2. **Propose** a change with scope and rollback plan
3. **Specify** requirements with Given/When/Then scenarios
4. **Design** the technical approach with architecture decisions
5. **Break down** into actionable tasks
6. **Implement** following the specs and design
7. **Verify** with real test execution and compliance matrix
8. **Archive** for audit trail

### :star2: Key Features

| Feature | Description |
|---------|-------------|
| **Zero Dependencies** | No MCP servers, no external services, no third-party plugins |
| **Filesystem Persistence** | All artifacts stored as readable files under `jdd/` in your project |
| **Global Installation** | Install once, available across all projects |
| **Compaction Recovery** | Automatically detects and recovers state after context compaction |
| **TDD Support** | Optional RED-GREEN-REFACTOR workflow in the apply phase |
| **Spec Compliance Matrix** | Verification maps every spec scenario to actual test results |
| **Delta Specs** | Track what's ADDED, MODIFIED, or REMOVED from system behavior |
| **Audit Trail** | Archived changes with ISO-dated folders — never deleted |

---

## :building_construction: How It Works

JDD works as a **coordinator + sub-agent** model:

```
You (the developer)
  |
  v
Orchestrator (coordinates phases, tracks state)
  |
  ├── jdd-explore (investigates codebase)
  ├── jdd-propose (creates change proposal)
  ├── jdd-spec (writes requirements & scenarios)
  ├── jdd-design (technical design document)
  ├── jdd-tasks (actionable task breakdown)
  ├── jdd-apply (implements code)
  ├── jdd-verify (quality gate with real tests)
  └── jdd-archive (merges specs, archives change)
```

Each phase is executed by a dedicated sub-agent with the right model for the job. The orchestrator never touches code directly — it only coordinates.

---

## :package: Installation

### From GitHub (Recommended)

**Step 1:** Add the JDD marketplace to Claude Code:

```
/plugin marketplace add jandroav/jdd
```

**Step 2:** Install the plugin globally:

```
/plugin install jdd@jdd
```

This installs JDD to user scope, making it available in **all projects**.

### Local Development

Test the plugin from a local directory:

```bash
claude --plugin-dir /path/to/jdd
```

Or if you're in the plugin directory:

```bash
claude --plugin-dir .
```

Use `/reload-plugins` to pick up changes without restarting.

### Manual Installation

Clone the repo and point Claude Code to it:

```bash
git clone https://github.com/jandroav/jdd.git ~/.claude/plugins/jdd
```

Then add to `~/.claude/settings.json`:

```json
{
  "enabledPlugins": {
    "jdd@jdd": true
  },
  "extraKnownMarketplaces": {
    "jdd": {
      "source": {
        "repo": "jandroav/jdd",
        "source": "github"
      }
    }
  }
}
```

### Verify Installation

After installation, start a new Claude Code session. You should see:

```
Loading JDD...
```

And the JDD skills will appear in autocomplete when you type `/jdd:`.

---

## :rocket: Quick Start

### 1. Initialize JDD in your project

```
/jdd:jdd-init
```

This detects your tech stack and creates the `jdd/` directory with a config file.

### 2. Start a new change

```
/jdd-new add-user-auth
```

This kicks off exploration and proposal phases automatically.

### 3. Fast-forward through planning

```
/jdd-ff add-user-auth
```

Runs proposal → specs → design → tasks in sequence.

### 4. Implement

```
/jdd:jdd-apply add-user-auth
```

### 5. Verify

```
/jdd:jdd-verify add-user-auth
```

### 6. Archive when done

```
/jdd:jdd-archive add-user-auth
```

---

## :gear: Workflow Phases

### Phase Dependency Graph

```
proposal ──→ specs ──→ tasks ──→ apply ──→ verify ──→ archive
               ^
               |
             design
```

- **specs** and **design** can run in parallel (both depend on proposal)
- **tasks** requires both specs and design
- Everything else is sequential

### Phase Details

| # | Phase | Skill | What It Does | Size Budget |
|---|-------|-------|-------------|-------------|
| 0 | **Init** | `jdd-init` | Detects stack, creates `jdd/` directory, builds skill registry | — |
| 1 | **Explore** | `jdd-explore` | Investigates codebase, compares approaches, identifies risks | — |
| 2 | **Propose** | `jdd-propose` | Creates proposal with intent, scope, risks, and rollback plan | 400 words |
| 3 | **Spec** | `jdd-spec` | Writes delta specs with Given/When/Then scenarios (RFC 2119) | 650 words |
| 4 | **Design** | `jdd-design` | Technical design with architecture decisions and rationale | 800 words |
| 5 | **Tasks** | `jdd-tasks` | Breaks down into phased, actionable checklist | 530 words |
| 6 | **Apply** | `jdd-apply` | Implements tasks following specs and design (optional TDD) | — |
| 7 | **Verify** | `jdd-verify` | Quality gate: runs tests, builds, creates compliance matrix | — |
| 8 | **Archive** | `jdd-archive` | Merges delta specs into main specs, moves to audit trail | — |

---

## :file_folder: Project Structure

### Plugin Structure

```
jdd/                              # Plugin root
├── .claude-plugin/
│   └── plugin.json               # Plugin manifest
├── protocol/
│   └── orchestrator.md           # Orchestrator protocol (injected via hook)
├── skills/
│   ├── _shared/
│   │   ├── jdd-filesystem-convention.md
│   │   ├── jdd-phase-common.md
│   │   └── jdd-persistence-contract.md
│   ├── jdd-init/SKILL.md
│   ├── jdd-explore/SKILL.md
│   ├── jdd-propose/SKILL.md
│   ├── jdd-spec/SKILL.md
│   ├── jdd-design/SKILL.md
│   ├── jdd-tasks/SKILL.md
│   ├── jdd-apply/SKILL.md
│   ├── jdd-verify/SKILL.md
│   └── jdd-archive/SKILL.md
├── hooks/
│   └── hooks.json                # SessionStart + PostCompaction hooks
├── scripts/
│   ├── session-start.sh          # Injects orchestrator protocol
│   └── post-compaction.sh        # Recovers state after compaction
├── README.md
├── LICENSE
└── CHANGELOG.md
```

### Project Artifacts (created by JDD in your project)

```
your-project/
└── jdd/
    ├── config.yaml                # Project config (stack, rules)
    ├── specs/                     # Main specs (source of truth)
    │   └── {domain}/
    │       └── spec.md
    └── changes/
        ├── archive/               # Completed changes (YYYY-MM-DD-{name}/)
        └── {change-name}/         # Active change
            ├── state.yaml         # Phase tracking (for recovery)
            ├── exploration.md     # from jdd-explore
            ├── proposal.md        # from jdd-propose
            ├── specs/             # from jdd-spec
            │   └── {domain}/
            │       └── spec.md    # Delta spec
            ├── design.md          # from jdd-design
            ├── tasks.md           # from jdd-tasks / jdd-apply
            └── verify-report.md   # from jdd-verify
```

---

## :keyboard: Commands Reference

### Skills (Autocomplete)

These appear when you type `/jdd:` in Claude Code:

| Command | Description |
|---------|-------------|
| `/jdd:jdd-init` | Initialize JDD in the current project |
| `/jdd:jdd-explore <topic>` | Investigate an idea or feature |
| `/jdd:jdd-apply [change]` | Implement tasks from a change |
| `/jdd:jdd-verify [change]` | Validate implementation against specs |
| `/jdd:jdd-archive [change]` | Close a change and archive it |

### Meta-Commands

Type these directly — the orchestrator handles them:

| Command | Description |
|---------|-------------|
| `/jdd-new <change>` | Start a new change (explore + propose) |
| `/jdd-continue [change]` | Run the next dependency-ready phase |
| `/jdd-ff <name>` | Fast-forward: proposal → specs → design → tasks |

---

## :brain: Orchestrator Model

### Delegation Rules

The orchestrator is a **coordinator**, not an executor:

- :white_check_mark: Coordinate phases, show summaries, ask decisions, track state
- :x: Read/write source code, analyze codebases, run tests
- :x: Write specs, proposals, designs, or task breakdowns inline

**Hard Stop Rule:** If you're about to use Read, Edit, Write, or Grep on a source file — delegate to a sub-agent instead.

### Model Assignments

Each phase uses the optimal model:

| Phase | Model | Why |
|-------|-------|-----|
| Orchestrator | `opus` | Coordinates, makes decisions |
| Explore | `sonnet` | Reads code, structural analysis |
| Propose | `opus` | Architectural decisions |
| Spec | `sonnet` | Structured writing |
| Design | `opus` | Architecture decisions |
| Tasks | `sonnet` | Mechanical breakdown |
| Apply | `sonnet` | Implementation |
| Verify | `opus` | Validation against spec |
| Archive | `haiku` | Copy and close |

---

## :test_tube: TDD Support

JDD detects TDD mode from (in priority order):

1. `jdd/config.yaml` → `rules.apply.tdd: true`
2. Installed TDD skills (e.g., `tdd/SKILL.md`)
3. Existing test patterns in the codebase

When TDD is active, every task follows **RED → GREEN → REFACTOR**:

```
1. RED     — Write a failing test first
2. GREEN   — Write minimum code to pass
3. REFACTOR — Clean up without changing behavior
```

Enable it in your config:

```yaml
# jdd/config.yaml
rules:
  apply:
    tdd: true
    test_command: "npm test"
```

---

## :shield: Verification & Compliance

The `jdd-verify` phase is the quality gate. It doesn't just check — it **executes**:

### Validation Layers

| Layer | What | How |
|-------|------|-----|
| **Completeness** | All tasks done? | Counts `[x]` vs `[ ]` in tasks.md |
| **Correctness** | Code matches specs? | Searches codebase for implementation evidence |
| **Coherence** | Design followed? | Verifies decisions against design.md |
| **Testing** | Tests pass? | **Runs actual test suite** |
| **Build** | Code compiles? | **Runs actual build/type-check** |
| **Coverage** | Meets threshold? | Runs coverage if configured |
| **Compliance** | Specs proven? | Maps every scenario to test results |

### Spec Compliance Matrix

The most important output — proves behavioral compliance:

| Requirement | Scenario | Test | Result |
|-------------|----------|------|--------|
| User Auth | Login with valid credentials | `auth.test.ts > login` | :white_check_mark: COMPLIANT |
| User Auth | Login with wrong password | `auth.test.ts > invalid` | :white_check_mark: COMPLIANT |
| Session | Expire after 30min | (none found) | :x: UNTESTED |

A scenario is only **COMPLIANT** when a test that covers it has **PASSED**. Code existing is NOT sufficient evidence.

---

## :open_file_folder: Artifact Lifecycle

```
1. ACTIVE    jdd/changes/{change-name}/     ← work in progress
2. VERIFIED  jdd/changes/{change-name}/     ← verify-report.md written
3. ARCHIVED  jdd/changes/archive/YYYY-MM-DD-{change-name}/  ← audit trail
4. MERGED    jdd/specs/{domain}/spec.md     ← delta specs merged into main
```

**Archive is an audit trail** — never delete or modify archived changes.

**Main specs are the source of truth** — updated when changes are archived.

---

## :arrows_counterclockwise: Recovery After Compaction

When Claude Code compacts context, JDD automatically:

1. **Detects active changes** from `jdd/changes/*/state.yaml`
2. **Re-injects the orchestrator protocol** via the post-compaction hook
3. **Shows recovery instructions** with the current state of each change

Use `/jdd-continue` to resume where you left off.

### State File Format

```yaml
# jdd/changes/{change-name}/state.yaml
change: add-user-auth
phase: design
artifacts:
  proposal: true
  specs: true
  design: false
  tasks: false
tasks_progress:
  completed: []
  pending: []
last_updated: 2026-03-28
```

---

## :busts_in_silhouette: Contributing

Contributions are welcome! Here's how:

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/my-improvement`
3. Make your changes
4. Test with: `claude --plugin-dir .`
5. Submit a pull request

### Development

```bash
# Clone
git clone https://github.com/jandroav/jdd.git
cd jdd

# Test locally
claude --plugin-dir .

# In Claude Code, verify skills load
/jdd:jdd-init

# Reload after changes
/reload-plugins
```

---

## :page_facing_up: License

[MIT](LICENSE) - Use it, fork it, make it yours.
