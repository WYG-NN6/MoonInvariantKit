# Architecture

MoonInvariantKit is organized as a small validation core.

1. `types.mbt`: severity, check result, and contract report.
2. `scalar.mbt`: scalar value checks.
3. `collection.mbt`: collection and sequence checks.
4. `suite.mbt`: immutable check-suite composition and report merging.
5. `machine.mbt`: state machine specification validation.
6. `export.mbt`: JSON and Markdown report export.
7. `templates.mbt`: realistic order and payment examples.

## Design Principles

- Deterministic checks and outputs.
- No platform-specific APIs in the core library.
- Small composable primitives instead of a large validation DSL.
- Evidence strings included in failures for CI and CLI use.

## Future Extensions

- Field-path aware nested object checks.
- More state machine analysis such as unreachable states.
- Report diffing between two validation runs.
- Optional adapters for schema-like formats.
