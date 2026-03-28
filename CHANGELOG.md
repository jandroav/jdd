# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-03-28

### Added
- Initial release of JDD (Jandro-Driven Development) plugin
- 9 phase skills: init, explore, propose, spec, design, tasks, apply, verify, archive
- 3 shared conventions: filesystem convention, phase common protocol, persistence contract
- Orchestrator protocol with delegation model and model assignments
- SessionStart hook for automatic protocol injection
- Post-compaction recovery hook with state detection
- Filesystem-only persistence (zero third-party dependencies)
- TDD support in apply phase (RED-GREEN-REFACTOR)
- Spec compliance matrix in verify phase
- Delta spec merging in archive phase
