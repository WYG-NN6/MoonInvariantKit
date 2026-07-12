# MoonInvariantKit

MoonInvariantKit is a MoonBit foundation library for contract-style runtime checks, data invariants, state machine validation, and structured validation reports.

## Problem

Library authors often need lightweight guarantees such as "this value is inside range", "this list is unique", "this state machine has no duplicate transition", or "this public API input is safe to accept". Ad hoc checks scatter these rules across code. MoonInvariantKit provides reusable typed primitives and report export helpers.

## Not A Duplicate

MoonInvariantKit is not a schema parser, not a testing framework, and not a policy engine. It focuses on small composable invariant checks and reports that can be embedded inside other MoonBit libraries.

## Core API

- `Severity`
- `CheckResult`
- `ContractReport`
- scalar checks: `int_between`, `int_at_least`, `non_empty_string`, `string_max_length`
- collection checks: `non_empty_array`, `unique_strings`, `monotonic_non_decreasing`
- `InvariantSuite`
- state machine validation: `StateMachineSpec`, `Transition`, `validate_machine`
- report export: `to_json`, `to_markdown`

## Example

```moonbit nocheck
let report = @inv.order_contract("order-1001", 2480, ["paid", "new"])
println(report.summary())
println(report.to_json())
```

## Run

```bash
moon check --target all
moon test --target wasm
moon test --target wasm-gc
moon run cmd/main
```

## Scenarios

- Validate public API inputs in MoonBit libraries.
- Check generated configuration before applying it.
- Validate state machines for workflow, order, payment, or lifecycle code.
- Emit structured validation reports for CLI, CI, and documentation.

## Boundaries

MoonInvariantKit does not parse external schemas, execute property-based testing, or provide a general policy language. It provides small deterministic checks and report objects that other tools can compose.
