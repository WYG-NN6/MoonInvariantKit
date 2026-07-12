///|
test "severity names and ranks are stable" {
  assert_eq(Severity::Info.name(), "info")
  assert_true(Severity::Error.rank() > Severity::Warn.rank())
}

///|
test "integer range check passes and fails" {
  assert_true(int_between("age", 18, 0, 120, Severity::Error).passed)
  assert_false(int_between("age", -1, 0, 120, Severity::Error).passed)
}

///|
test "string checks detect empty and long values" {
  assert_false(non_empty_string("name", "", Severity::Error).passed)
  assert_false(string_max_length("name", "abcdef", 3, Severity::Warn).passed)
}

///|
test "array checks detect empty size" {
  assert_false(non_empty_array("items", 0, Severity::Error).passed)
  assert_true(non_empty_array("items", 2, Severity::Error).passed)
}

///|
test "unique string check catches duplicates" {
  assert_false(unique_strings("ids", ["a", "b", "a"], Severity::Error).passed)
  assert_true(unique_strings("ids", ["a", "b", "c"], Severity::Error).passed)
}

///|
test "monotonic check catches regressions" {
  assert_true(
    monotonic_non_decreasing("seq", [1, 1, 3], Severity::Error).passed,
  )
  assert_false(
    monotonic_non_decreasing("seq", [1, 3, 2], Severity::Error).passed,
  )
}

///|
test "suite appends checks immutably" {
  let suite = InvariantSuite::new("user").add(
    non_empty_string("name", "a", Severity::Error),
  )
  assert_eq(suite.checks.length(), 1)
}

///|
test "report summary counts failures" {
  let report = ContractReport::new("sample", [
    pass("a", "ok"),
    fail("b", Severity::Error, "bad", "x"),
  ])
  assert_false(report.passed())
  assert_eq(report.failed_count(), 1)
  assert_true(report.summary().contains("failed=1"))
}

///|
test "merge reports combines checks" {
  let merged = merge_reports("all", [
    ContractReport::new("a", [pass("a", "ok")]),
    ContractReport::new("b", [fail("b", Severity::Warn, "Severity::Warn", "x")]),
  ])
  assert_eq(merged.checks.length(), 2)
  assert_true(merged.passed())
}

///|
test "state machine validates known payment flow" {
  let report = validate_machine(payment_machine())
  assert_true(report.passed())
}

///|
test "state machine catches unknown state" {
  let report = validate_machine(
    StateMachineSpec::new("bad", ["a"], "a", [
      Transition::new("a", "missing", "go"),
    ]),
  )
  assert_false(report.passed())
}

///|
test "state machine catches duplicate event from same state" {
  let report = validate_machine(
    StateMachineSpec::new("bad", ["a", "b", "c"], "a", [
      Transition::new("a", "b", "go"),
      Transition::new("a", "c", "go"),
    ]),
  )
  assert_false(report.passed())
}

///|
test "order contract reports duplicate tag warning without failing hard" {
  let report = order_contract("o1", 100, ["vip", "vip"])
  assert_true(report.passed())
  assert_eq(report.failed_count(), 1)
}

///|
test "json and markdown exports include check details" {
  let report = order_contract("", 0, ["a"])
  assert_true(report.to_json().contains("\"failed_count\""))
  assert_true(report.to_markdown().contains("order_id"))
}
